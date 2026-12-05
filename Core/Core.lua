-- Core/Core.lua — the EJ namespace, saved settings, the shims for post-3.3.5a APIs, and the
-- small frame helpers every journal file uses (pixel-perfect scale, fonts, ESC close, sounds,
-- hover tooltips, item quality colours).
--
-- The addon runs on a stock 3.3.5a client. !!!ClassicAPI is an OPTIONAL dependency: when it is
-- loaded a shim hands off to it (C_Timer, C_Item, SearchBoxTemplate); otherwise the fallback here
-- does the job with native 3.3.5a calls. Everything lives on the EJ table.
--
-- Loaded FIRST in the TOC.

EJ = EJ or {}
local addonName = ...

-- True when Tsoukie's !!!ClassicAPI is loaded (it sorts first and is an OptionalDep, so by the
-- time this file runs it has fully loaded if it is installed and enabled).
EJ.HasClassicAPI = (IsAddOnLoaded and IsAddOnLoaded("!!!ClassicAPI")) and true or false

-- ---------------------------------------------------------------------------------------------
-- Timers — EJ.After(delay, fn) ≈ C_Timer.After. Fallback: one hidden OnUpdate frame that runs
-- due callbacks; idle (no OnUpdate) while nothing is queued.
-- ---------------------------------------------------------------------------------------------
if C_Timer and C_Timer.After then
  EJ.After = C_Timer.After
else
  local queue, driver = {}, nil
  local function onUpdate(self)
    local now, i = GetTime(), 1
    while i <= #queue do
      local t = queue[i]
      if t.at <= now then
        table.remove(queue, i)
        local ok, err = pcall(t.fn)
        if not ok and geterrorhandler then geterrorhandler()(err) end
      else
        i = i + 1
      end
    end
    if #queue == 0 then self:SetScript("OnUpdate", nil) end
  end
  function EJ.After(delay, fn)
    if type(fn) ~= "function" then return end
    driver = driver or CreateFrame("Frame")
    queue[#queue + 1] = { at = GetTime() + math.max(0, tonumber(delay) or 0), fn = fn }
    driver:SetScript("OnUpdate", onUpdate)
  end
end

-- Region:SetShown / Button:SetEnabled arrived in 4.x+. Plain functions instead of metatable
-- patches, so no other addon's widgets are touched.
function EJ.SetShown(obj, shown)
  if not obj then return end
  if shown then obj:Show() else obj:Hide() end
end

function EJ.SetEnabled(btn, enabled)
  if not btn then return end
  if enabled then btn:Enable() else btn:Disable() end
end

-- ---------------------------------------------------------------------------------------------
-- Items. EJ.RequestItem asks the server for an item the client hasn't cached: ClassicAPI's
-- C_Item.RequestLoadItemDataByID when present (pcall: it throws on ids this server doesn't know),
-- plus the native 3.3.5a way — a hidden tooltip SetHyperlink, which is what AtlasLoot does.
-- (GetItemInfo itself never queries the server on 3.3.5a.) EJ.SetTooltipItem fills a tooltip
-- for a CACHED item (SetItemByID is 4.x+; SetHyperlink with a cached item sends nothing).
-- ---------------------------------------------------------------------------------------------
local scanTip
function EJ.RequestItem(itemID)
  if not itemID then return end
  if C_Item and C_Item.RequestLoadItemDataByID then pcall(C_Item.RequestLoadItemDataByID, itemID) end
  scanTip = scanTip or CreateFrame("GameTooltip", "EJ_ItemScanTip", nil, "GameTooltipTemplate")
  scanTip:SetOwner(UIParent, "ANCHOR_NONE")
  pcall(scanTip.SetHyperlink, scanTip, "item:" .. itemID .. ":0:0:0:0:0:0:0")
end

function EJ.SetTooltipItem(tooltip, itemID)
  local _, link = GetItemInfo(itemID)
  if not link then return false end
  return pcall(tooltip.SetHyperlink, tooltip, link) and true or false
end

-- Item quality colours. WHITE_FRAME is the shipped rarity border (the client path
-- Interface\Common\WhiteIconFrame is 4.x+ and draws nothing on 3.3.5a); TextColor returns the
-- ITEM_QUALITY_COLORS entry ({r,g,b,hex}) for a quality, or nil.
EJ.itembtn = {
  WHITE_FRAME = [[Interface\AddOns\EncounterJournal\Art\Common\651080-whiteiconframe.blp]],
  TextColor = function(quality)
    return quality and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[quality] or nil
  end,
}

-- ---------------------------------------------------------------------------------------------
-- Saved settings (EncounterJournalDB). Keys in use: skin, ejScale, ejWindow, ej.tier, ejFaction,
-- ejModelMode, _ejTweaks, _ejGlobalMScale.
-- ---------------------------------------------------------------------------------------------
-- Tables the New Era code base used to create in this file. Nothing reads them; schema 17 drops
-- them from existing saves.
local LEGACY_KEYS = { "layouts", "frames", "actionbars", "equipmentSets", "talents", "ahFavorites",
  "recentAllies", "modules", "deps", "recipeTracker", "helpSeen", "achievements", "knownFlights",
  "bagsbar", "nameplates", "earlyDevNoticeAck", "uiScalePushed" }
local SCHEMA = 17

local function initDB()
  local db = EncounterJournalDB or {}
  EncounterJournalDB = db
  if (db.schema or 0) < SCHEMA then
    for _, k in ipairs(LEGACY_KEYS) do db[k] = nil end
    db.skin = db.skin or "dragonflight"
    db.schema = SCHEMA
  end
  EJ.db = db
end

local boot = CreateFrame("Frame")
boot:RegisterEvent("ADDON_LOADED")
boot:SetScript("OnEvent", function(self, _, name)
  if name ~= addonName then return end
  initDB()
  self:UnregisterEvent("ADDON_LOADED")
end)

-- Key binding labels for Bindings.xml (shown under "Encounter Journal" in the Key Bindings UI).
BINDING_NAME_TOGGLEENCOUNTERJOURNAL = BINDING_NAME_TOGGLEENCOUNTERJOURNAL or "Toggle Adventure Guide"
BINDING_HEADER_ENCOUNTERJOURNAL = BINDING_HEADER_ENCOUNTERJOURNAL or "Encounter Journal"

-- ---------------------------------------------------------------------------------------------
-- Fonts. Set() falls back to a font object when SetFont fails (e.g. MORPHEUS.ttf missing on a
-- non-enUS client).
-- ---------------------------------------------------------------------------------------------
EJ.font = { FRIZ = "Fonts\\FRIZQT__.TTF", MORPHEUS = "Fonts\\MORPHEUS.ttf" }
function EJ.font.Set(fs, path, size, flags, fallbackObject)
  if not fs:SetFont(path, size, flags or "") and fallbackObject then
    fs:SetFontObject(fallbackObject)
  end
end

-- ---------------------------------------------------------------------------------------------
-- Frame helpers.
-- ---------------------------------------------------------------------------------------------
EJ.FrameUtil = {}

-- Physical screen height. 3.3.5a has no GetPhysicalScreenSize; the "gxResolution" CVar holds the
-- active mode as "1920x1080". 0 if unknown.
local function physicalHeight()
  if GetPhysicalScreenSize then
    local _, h = GetPhysicalScreenSize()
    if h and h > 0 then return h end
  end
  local res = GetCVar and GetCVar("gxResolution")
  local h = res and res:match("^%d+x(%d+)")
  if not h then
    local idx = GetCurrentResolution and GetCurrentResolution()
    local list = idx and GetScreenResolutions and { GetScreenResolutions() }
    res = list and list[idx]
    h = res and res:match("^%d+x(%d+)")
  end
  return tonumber(h) or 0
end

-- Pixel-perfect scale: pins `frame` to an effective scale of (768 / physical height) × an integer
-- multiplier (2× at 4K) × `userScale`, so the journal art maps onto whole screen pixels. When the
-- player ticked Blizzard's "UI Scale" option (useUiScale), their scale rules instead and only
-- userScale applies. Pinned frames are re-pinned when the UI scale or resolution changes.
local pinnedFrames = setmetatable({}, { __mode = "k" })

function EJ.FrameUtil.PinPixelPerfect(frame, userScale)
  if not frame then return end
  userScale = userScale or 1.0
  pinnedFrames[frame] = userScale
  if GetCVarBool and GetCVarBool("useUiScale") then
    frame:SetScale(userScale)
    return
  end
  local ph = physicalHeight()
  if ph <= 0 then return end
  local m = math.max(1, math.floor(ph / 1080 + 0.5))
  local parentScale = (frame:GetParent() or UIParent):GetEffectiveScale()
  if parentScale and parentScale > 0 then
    frame:SetScale((768 / ph) * m * userScale / parentScale)
  end
end

local function repinAll()
  for frame, us in pairs(pinnedFrames) do EJ.FrameUtil.PinPixelPerfect(frame, us) end
end

-- Re-pin one frame later: at event time the CVars can still hold their pre-change values, and a
-- burst of events collapses into one pass. CVAR_UPDATE covers toggling "UI Scale" when that
-- leaves UIParent's scale unchanged (no DISPLAY_SIZE_CHANGED then).
local lastUseUi   = GetCVarBool and GetCVarBool("useUiScale")
local lastUiScale = GetCVar and GetCVar("uiScale")
local repinPending
local scaleWatcher = CreateFrame("Frame")
scaleWatcher:RegisterEvent("DISPLAY_SIZE_CHANGED")
scaleWatcher:RegisterEvent("CVAR_UPDATE")
scaleWatcher:SetScript("OnEvent", function(_, event)
  if repinPending then return end
  repinPending = true
  EJ.After(0, function()
    repinPending = nil
    local u, s = GetCVarBool and GetCVarBool("useUiScale"), GetCVar and GetCVar("uiScale")
    if event == "CVAR_UPDATE" and u == lastUseUi and s == lastUiScale then return end
    lastUseUi, lastUiScale = u, s
    repinAll()
  end)
end)

-- ESC-close: add the frame (by global name) to UISpecialFrames, once.
function EJ.FrameUtil.EscClose(name)
  for _, n in ipairs(UISpecialFrames) do
    if n == name then return end
  end
  tinsert(UISpecialFrames, name)
end

-- Open/close sounds, via an invisible child frame whose OnShow/OnHide follow the parent's
-- visibility on every open path.
function EJ.FrameUtil.WirePanelSounds(frame, openKit, closeKit)
  local w = CreateFrame("Frame", nil, frame)
  w:SetScript("OnShow", function() pcall(PlaySound, openKit) end)
  w:SetScript("OnHide", function() pcall(PlaySound, closeKit) end)
end

-- Hover tooltip: EJ.tooltip.Wire(frame, "text") or EJ.tooltip.Wire(frame, function(self, tip)
-- ... end) — the function fills `tip` itself, or returns a string used as the title.
EJ.tooltip = {}
function EJ.tooltip.Wire(frame, body)
  if not frame then return end
  frame:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    local txt = body
    if type(body) == "function" then txt = body(self, GameTooltip) end
    if type(txt) == "string" then GameTooltip:SetText(txt) end
    GameTooltip:Show()
  end)
  frame:SetScript("OnLeave", function() GameTooltip:Hide() end)
end
