-- Core/MicroButton.lua — ElvUI micro bar integration + Dungeon Finder bridge.

EJ = EJ or {}
local EJ = EJ

-- ===== ElvUI =====
-- ElvUI lays out its micro bar from a file-local list, so we skin our button with
-- HandleMicroButton and redo its layout (with our button after LFD) in a post-hook.
-- ElvUI may init after us, so we poll up to 5s for ElvUI_MicroBar, then fall back.

EJ.elvui = EJ.elvui or {}

local ORDER = {
  "CharacterMicroButton", "SpellbookMicroButton", "TalentMicroButton", "AchievementMicroButton",
  "QuestLogMicroButton", "SocialsMicroButton", "PVPMicroButton", "LFDMicroButton",
  "EJ_EJMicroButton", "MainMenuMicroButton", "HelpMicroButton",
}

local function engine()
  local e = _G.ElvUI
  return type(e) == "table" and e[1] or nil
end

function EJ.elvui.IsLoaded()
  return IsAddOnLoaded and IsAddOnLoaded("ElvUI") and engine() ~= nil
end

local function actionBars()
  local E = engine()
  if not (E and E.GetModule) then return nil end
  local ok, ab = pcall(E.GetModule, E, "ActionBars", true)
  return ok and ab or nil
end

-- ElvUI's UpdateMicroPositionDimensions, with ORDER instead of its local list.
local function relayout(ab)
  local E, bar = engine(), _G.ElvUI_MicroBar
  local db = ab and ab.db and ab.db.microbar
  if not (E and bar and db) or InCombatLockdown() then return end
  local buttons = {}
  for _, name in ipairs(ORDER) do
    if _G[name] then buttons[#buttons + 1] = _G[name] end
  end

  -- slider maxes at 10; treat max as "one row"
  local perRow = db.buttonsPerRow or #buttons
  if perRow >= 10 then perRow = #buttons end
  local offset = E:Scale(E.PixelMode and 1 or 3)
  local spacing = E:Scale(offset + (db.buttonSpacing or 0))
  local numRows, prev = 1, bar
  for i, button in ipairs(buttons) do
    button:Size(db.buttonSize, db.buttonSize * 1.4)
    button:ClearAllPoints()
    if prev == bar then
      button:Point("TOPLEFT", bar, "TOPLEFT", offset, -offset)
    elseif (i - 1) % perRow == 0 then
      button:Point("TOP", buttons[i - perRow], "BOTTOM", 0, -spacing)
      numRows = numRows + 1
    else
      button:Point("LEFT", prev, "RIGHT", spacing, 0)
    end
    prev = button
  end

  local ref = _G.CharacterMicroButton
  local cols = math.min(perRow, #buttons)
  ab.MicroWidth = ((ref:GetWidth() + spacing) * cols) - spacing + offset * 2
  ab.MicroHeight = ((ref:GetHeight() + spacing) * numRows) - spacing + offset * 2
  bar:Size(ab.MicroWidth, ab.MicroHeight)

  -- ElvUI_MicrobarEnhancement: symbol text instead of the icon art.
  local b = _G.EJ_EJMicroButton
  if b and b.text then
    if db.symbolic then
      b:DisableDrawLayer("BACKGROUND"); b:EnableDrawLayer("BORDER")
      local r, g, bl = 1, 1, 1
      if ref.text then r, g, bl = ref.text:GetTextColor() end
      b.text:SetTextColor(r, g, bl)
    else
      b:EnableDrawLayer("BACKGROUND"); b:DisableDrawLayer("BORDER")
    end
  end
end

-- Returns true when ElvUI owns the micro buttons (the caller must then skip its own layout).
-- fallback() runs if ElvUI is loaded but its micro bar never shows up.
function EJ.elvui.AttachMicroButton(b, fallback)
  if not EJ.elvui.IsLoaded() then return false end

  local function try()
    local ab = actionBars()
    if not (ab and ab.HandleMicroButton and ab.UpdateMicroPositionDimensions and _G.ElvUI_MicroBar) then
      return false
    end
    ab:HandleMicroButton(b)
    if b.text then b.text:SetText("EJ") end
    hooksecurefunc(ab, "UpdateMicroPositionDimensions", relayout)
    relayout(ab)
    return true
  end
  if try() then return true end

  local f, waited = CreateFrame("Frame"), 0
  f:SetScript("OnUpdate", function(self, elapsed)
    waited = waited + elapsed
    if try() then
      self:SetScript("OnUpdate", nil)
    elseif waited > 5 then
      self:SetScript("OnUpdate", nil)
      if fallback then fallback() end
    end
  end)
  return true
end

-- ===== Dungeon Finder (LFD) =====
-- "Find Group": opens LFD in Specific mode with this dungeon ticked. Instances are matched to
-- LFGDungeons ids by name at runtime. Raids aren't queueable.

EJ.lfd = EJ.lfd or {}
local M = EJ.lfd

local MAX_SCAN = 350   -- LFGDungeons ids top out well below this on 3.3.5

local byName   -- lazily-built: normalized dungeon name → { dungeonID, ... }

local function norm(s)
  s = (s or ""):lower():gsub("^the ", "")
  return (s:gsub("%s+", " "))
end

local function buildMap()
  byName = {}
  if not GetLFGDungeonInfo then return end
  for id = 1, MAX_SCAN do
    -- pcall: some builds error on holes in the id range instead of returning nil
    local ok, name = pcall(GetLFGDungeonInfo, id)
    if ok and name and name ~= "" then
      local k = norm(name)
      byName[k] = byName[k] or {}
      byName[k][#byName[k] + 1] = id
    end
  end
end

-- Can this journal instance be queued? (dungeon + present in the LFD list + LFD UI loaded)
function M.Available(inst)
  if not inst or inst.isRaid then return false end
  if not (GetLFGDungeonInfo and _G.LFDParentFrame) then return false end
  if not byName then buildMap() end
  local ids = byName[norm(inst.name)]
  return (ids and #ids > 0) and true or false
end

-- Open the Dungeon Finder in Specific-Dungeon mode with ONLY this dungeon ticked.
function M.FindGroup(inst)
  if InCombatLockdown and InCombatLockdown() then return end
  if not M.Available(inst) then return end
  local ids = byName[norm(inst.name)]
  pcall(function()
    if ShowUIPanel and _G.LFDParentFrame then ShowUIPanel(_G.LFDParentFrame) end
    if LFDQueueFrame_SetType then LFDQueueFrame_SetType("specific") end
    if type(LFGEnabledList) == "table" then
      -- untick all (copy keys first: the setter mutates the table), then tick ours
      local keys = {}
      for id in pairs(LFGEnabledList) do keys[#keys + 1] = id end
      for _, id in ipairs(keys) do
        if LFGDungeonList_SetDungeonEnabled then LFGDungeonList_SetDungeonEnabled(id, false)
        else LFGEnabledList[id] = false end
      end
      for _, id in ipairs(ids) do
        if LFGDungeonList_SetDungeonEnabled then LFGDungeonList_SetDungeonEnabled(id, true)
        else LFGEnabledList[id] = true end
      end
      if LFDQueueFrameSpecificList_Update then LFDQueueFrameSpecificList_Update() end
    end
  end)
end
