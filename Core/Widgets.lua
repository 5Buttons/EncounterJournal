-- Core/Widgets.lua — the journal's controls on 3.3.5a: the classic UIDropDownMenu behind a small
-- modern-style API, the Dragonflight metal bottom tabs, the minimal scrollbar reskin, and the UI
-- skin setting (/ej skin + the Interface Options panel).
--
-- Needs Core/Art.lua (EJ.tex.SetAtlas / AtlasEntry).

EJ = EJ or {}

-- =============================================================================================
-- Dropdowns
--   local dd = EJ.dropdown.New(parent, "GlobalName"|nil, { width = 160 })
--   dd:SetupMenu(function(dropdown, root)
--     root:CreateRadio(label, function() return isSelected end, function() ...select... end)
--   end)
--   dd:GenerateMenu()                -- refresh the collapsed label after a state change
--   EJ.dropdown.OpenMenu(anchor, { { text=, func=, disabled= }, ... })   -- context menu
-- =============================================================================================
EJ.dropdown = EJ.dropdown or {}

-- Pick ONE family and stay consistent — a C_-template frame driven by native Initialize (or
-- vice-versa) mismatches, since each Initialize sets attributes its own template's scripts
-- read. !!!ClassicAPI (optional) ships the C_ family and is used when loaded; otherwise the
-- native 3.3.5a UIDropDownMenu family.
local hasC       = C_UIDropDownMenu_Initialize ~= nil
local TEMPLATE   = hasC and "C_UIDropDownMenuTemplate" or "UIDropDownMenuTemplate"
local Init       = hasC and C_UIDropDownMenu_Initialize or UIDropDownMenu_Initialize
local CreateInfo = hasC and C_UIDropDownMenu_CreateInfo or UIDropDownMenu_CreateInfo
local AddButton  = hasC and C_UIDropDownMenu_AddButton  or UIDropDownMenu_AddButton
local SetText    = hasC and C_UIDropDownMenu_SetText    or UIDropDownMenu_SetText
local SetWidth   = hasC and C_UIDropDownMenu_SetWidth   or UIDropDownMenu_SetWidth
local CloseAll   = hasC and C_CloseDropDownMenus        or CloseDropDownMenus

-- Resolve the collapsed (button) label by replaying the generator in scan-only mode: the radio
-- whose isChecked() returns true wins, else the explicit default text. Cheap — the generators
-- here are pure reads of addon state, so running them an extra time has no side effects.
local function resolveText(dd)
  local checked
  local root = {}
  function root.CreateRadio(_, label, isChecked)
    if isChecked and isChecked() then checked = label end
  end
  if dd._gen then dd._gen(dd, root) end
  return checked or dd._defaultText or ""
end

local methods = {}

-- generator(dropdown, root): call root:CreateRadio(label, isCheckedFn, onClickFn) per option.
function methods:SetupMenu(generator)
  self._gen = generator
  Init(self, function(_, level)
    level = level or 1
    local root = {}
    function root.CreateRadio(_, label, isChecked, onClick)
      local info = CreateInfo()
      info.text    = label
      info.checked = isChecked and isChecked() or false
      info.func    = function()
        if onClick then onClick() end
        SetText(self, resolveText(self))   -- refresh collapsed label after the selection
        if CloseAll then CloseAll() end
      end
      AddButton(info, level)
    end
    generator(self, root)
  end)
  SetText(self, resolveText(self))
end

-- Refresh the collapsed label from the currently-checked radio (no menu rebuild). Mirrors the
-- retail DropdownButton:GenerateMenu() the call sites invoke after a category/state change.
function methods:GenerateMenu()
  SetText(self, resolveText(self))
end

-- Set the fallback collapsed label (shown when no radio is checked); also the direct
-- "show this text now" call some sites make right after a selection.
function methods:SetDefaultText(text)
  self._defaultText = text
  SetText(self, resolveText(self))
end

-- Pop a TRANSIENT context menu (a list of { text=, func=, disabled= }) anchored to `anchor`
-- (a frame, or "cursor"). Used by the navbar breadcrumb's boss-jump arrow. Built on EasyMenu —
-- native 3.3.5a preferred (battle-tested; ClassicAPI's C_EasyMenu mixes C_/native init), with
-- C_EasyMenu as the fallback. A single reusable menu frame is created lazily on first use.
local EZ          = EasyMenu or C_EasyMenu
local EZ_TEMPLATE = EasyMenu and "UIDropDownMenuTemplate" or "C_UIDropDownMenuTemplate"
local easyFrame
function EJ.dropdown.OpenMenu(anchor, entries, opts)
  if not (EZ and entries and #entries > 0) then return end
  easyFrame = easyFrame or CreateFrame("Frame", "EJ_DropdownContextMenu", UIParent, EZ_TEMPLATE)
  local list = {}
  for _, e in ipairs(entries) do
    list[#list + 1] = { text = e.text, notCheckable = true, func = e.func, disabled = e.disabled }
  end
  opts = opts or {}
  EZ(list, easyFrame, anchor or "cursor", opts.x or 0, opts.y or 0, "MENU")
end

-- parent, name (optional global name), opts { width }.
--
-- A GLOBAL NAME IS MANDATORY even though callers may pass nil: the classic dropdown's helpers
-- (SetText/SetWidth/…) resolve the template's pieces by string —  _G[frame:GetName().."Text"],
-- ..."Middle", ..."Button" — and the "$parent*" template children only get global names when
-- the frame itself is named. An unnamed frame → GetName() is nil → "concatenate nil" the moment
-- we set the width or text. So auto-assign a unique name when one isn't supplied.
local autoIndex = 0
function EJ.dropdown.New(parent, name, opts)
  opts = opts or {}
  if not name then
    autoIndex = autoIndex + 1
    name = "EJ_Dropdown" .. autoIndex
  end
  local dd = CreateFrame("Frame", name, parent, TEMPLATE)
  for k, v in pairs(methods) do dd[k] = v end
  if opts.width and SetWidth then SetWidth(dd, opts.width) end
  return dd
end

-- =============================================================================================
-- Tabs — the Dragonflight metal reskin for classic CharacterFrameTabButtonTemplate tabs (the
-- Dungeons / Raids bottom tabs). A texture swap of the template's 6 pieces onto the uiframe-tab /
-- uiframe-activetab atlases; the caller shows the *Disabled set on the selected tab
-- (EJ.tabs.SetActive) instead of PanelTemplates_SelectTab, which fights the custom sizing.
-- =============================================================================================
EJ.tabs = EJ.tabs or {}

local ATLAS_BY_SUFFIX = {
  Left           = "uiframe-tab-left",
  Right          = "uiframe-tab-right",
  Middle         = "_uiframe-tab-center",
  LeftDisabled   = "uiframe-activetab-left",
  RightDisabled  = "uiframe-activetab-right",
  MiddleDisabled = "_uiframe-activetab-center",
}

local SIZE_BY_SUFFIX = {
  Left           = { w = 35, h = 36 },
  Right          = { w = 37, h = 36 },
  Middle         = { h = 36 },
  LeftDisabled   = { w = 35, h = 42 },
  RightDisabled  = { w = 37, h = 42 },
  MiddleDisabled = { h = 42 },
}

EJ.tabs.H_INACTIVE, EJ.tabs.H_ACTIVE = 36, 42

local function setAtlas(tex, atlas)
  return tex and EJ.tex and EJ.tex.SetAtlas and EJ.tex.SetAtlas(tex, atlas, false)
end

-- The classic template's HIGHLIGHT is the wooden glow; replace it with a dim additive copy of the
-- inactive metal art so hovering an inactive tab lights it, and the active tab (alpha 0) stays put.
local function buildCustomHighlight(tab)
  if tab._ejCustomHL then return end
  local existing = tab.GetHighlightTexture and tab:GetHighlightTexture()
  if existing then existing:SetTexture(nil); existing:Hide() end

  local n = tab:GetName()
  local left, right = _G[n .. "Left"], _G[n .. "Right"]
  if not (left and right) then return end

  local hlLeft = tab:CreateTexture(nil, "HIGHLIGHT")
  if not setAtlas(hlLeft, "uiframe-tab-left") then hlLeft:Hide(); return end
  hlLeft:SetSize(35, 36)
  hlLeft:SetPoint("TOPLEFT", left, "TOPLEFT", 0, 0)
  hlLeft:SetBlendMode("ADD"); hlLeft:SetAlpha(0.4)

  local hlRight = tab:CreateTexture(nil, "HIGHLIGHT")
  setAtlas(hlRight, "uiframe-tab-right")
  hlRight:SetSize(37, 36)
  hlRight:SetPoint("TOPRIGHT", right, "TOPRIGHT", 0, 0)
  hlRight:SetBlendMode("ADD"); hlRight:SetAlpha(0.4)

  local hlMiddle = tab:CreateTexture(nil, "HIGHLIGHT")
  setAtlas(hlMiddle, "_uiframe-tab-center")
  hlMiddle:SetHorizTile(true)
  hlMiddle:SetHeight(36)
  hlMiddle:SetPoint("TOPLEFT",  hlLeft,  "TOPRIGHT", 0, 0)
  hlMiddle:SetPoint("TOPRIGHT", hlRight, "TOPLEFT",  0, 0)
  hlMiddle:SetBlendMode("ADD"); hlMiddle:SetAlpha(0.4)

  tab._ejCustomHL = { left = hlLeft, middle = hlMiddle, right = hlRight }
end

-- Reskin one tab in place. Returns true on success (false = the art isn't registered, so the tab
-- keeps its classic look and the caller's art toggling degrades to PanelTemplates' own).
function EJ.tabs.ReskinClassicTab(tabName)
  local tab = _G[tabName]
  if not tab or tab._ejTabReskinned then return tab and tab._ejTabReskinned or false end
  if not (EJ.tex and EJ.tex.AtlasEntry and EJ.tex.AtlasEntry("uiframe-tab-left")) then return false end

  for suffix, atlas in pairs(ATLAS_BY_SUFFIX) do
    local tex = _G[tabName .. suffix]
    if tex then
      setAtlas(tex, atlas)
      local sz = SIZE_BY_SUFFIX[suffix]
      if sz then
        if sz.w then tex:SetWidth(sz.w)  end
        if sz.h then tex:SetHeight(sz.h) end
      end
    end
  end

  local left, right, middle = _G[tabName .. "Left"], _G[tabName .. "Right"], _G[tabName .. "Middle"]
  local leftD, rightD, middleD = _G[tabName .. "LeftDisabled"], _G[tabName .. "RightDisabled"], _G[tabName .. "MiddleDisabled"]

  -- The caps overshoot the tab's own rect (retail's art has the rounded shoulders outside it).
  if left   then left:ClearAllPoints();   left:SetPoint("TOPLEFT",  tab, "TOPLEFT",  -3, 0) end
  if right  then right:ClearAllPoints();  right:SetPoint("TOPRIGHT", tab, "TOPRIGHT",  7, 0) end
  if leftD  then leftD:ClearAllPoints();  leftD:SetPoint("TOPLEFT",  tab, "TOPLEFT",  -1, 0) end
  if rightD then rightD:ClearAllPoints(); rightD:SetPoint("TOPRIGHT", tab, "TOPRIGHT",  8, 0) end
  if middle and left and right then
    middle:ClearAllPoints()
    middle:SetPoint("TOPLEFT",  left,  "TOPRIGHT", 0, 0)
    middle:SetPoint("TOPRIGHT", right, "TOPLEFT",  0, 0)
    middle:SetHorizTile(true)
  end
  if middleD and leftD and rightD then
    middleD:ClearAllPoints()
    middleD:SetPoint("TOPLEFT",  leftD,  "TOPRIGHT", 0, 0)
    middleD:SetPoint("TOPRIGHT", rightD, "TOPLEFT",  0, 0)
    middleD:SetHorizTile(true)
  end

  buildCustomHighlight(tab)
  tab._ejTabReskinned = true
  return true
end

-- Width from the label (text + 24, never under 70). Text measurement is unreliable while the
-- frame is hidden — callers re-run this from an OnShow hook.
function EJ.tabs.SizeToText(tab, minWidth, pad)
  if not tab then return end
  local text = _G[tab:GetName() .. "Text"]
  local w = minWidth or 70
  if text then text:SetWidth(0); w = math.max(w, math.floor((text:GetWidth() or 0) + (pad or 24))) end
  tab:SetWidth(w)
end

-- Selected → the gold "activetab" set (taller, raised); unselected → the plain metal set. Also
-- moves the label (active text sits 3px lower, like retail) and mutes the hover glow on the
-- active tab.
function EJ.tabs.SetActive(tab, selected)
  if not tab then return end
  local n = tab:GetName()
  local function show(suffix, on)
    local t = _G[n .. suffix]
    if t then if on then t:Show() else t:Hide() end end
  end
  show("Left",  not selected); show("Middle",  not selected); show("Right",  not selected)
  show("LeftDisabled", selected); show("MiddleDisabled", selected); show("RightDisabled", selected)
  tab:SetHeight(selected and EJ.tabs.H_ACTIVE or EJ.tabs.H_INACTIVE)
  local hl = tab._ejCustomHL
  if hl then
    local a = selected and 0 or 0.4
    hl.left:SetAlpha(a); hl.middle:SetAlpha(a); hl.right:SetAlpha(a)
  end
  local txt = _G[n .. "Text"]
  if txt then txt:ClearAllPoints(); txt:SetPoint("CENTER", tab, "CENTER", 0, selected and -3 or 0) end
end

-- =============================================================================================
-- Scrollbars — EJ.scrollbar.Reskin(scrollFrame, { x = 7, hideIfUnscrollable = false,
-- strataHigh = true, classic = <skin is classic> }): retail's MinimalScrollBar look on a
-- UIPanelScrollFrameTemplate bar (8px track + 3-piece thumb + minimal arrows). The arrows stay
-- OUTSIDE the slider, because a 3.3.5a Slider's thumb uses the slider's full height.
-- =============================================================================================
EJ.scrollbar = EJ.scrollbar or {}

local SLIDER_WIDTH = 8     -- retail MinimalScrollBar.xml:16
local THUMB_WIDTH  = 8     -- retail Thumb XML:51
local THUMB_HEIGHT = 60    -- "quite large" per user feedback
local ARROW_W      = 17    -- retail XML:112
local ARROW_H      = 11    -- retail XML:112
-- Vertical math. The thumb's caps sit OUTSIDE the thumb's drag range
-- (above thumb.TOP / below thumb.BOTTOM) — this is what gives the handle
-- its rounded corners. Anchoring caps INSIDE the thumb visually loses
-- the round corners (the middle texture is plain rectangular fill).
--
-- So with caps OUTSIDE, at value=min the cap.TOP extends CAP_H px above
-- slider.TOP. To make the cap visually stop short of the arrow, the
-- arrow must sit at least CAP_H + visible-gap px ABOVE slider.TOP.
--
-- ARROW_GAP defines how far above slider.TOP the arrow.BOTTOM sits.
-- We want VISIBLE_GAP px between the cap.TOP and the arrow.BOTTOM, so:
--   ARROW_GAP = CAP_H + VISIBLE_GAP = 8 + 6 = 14
--
-- SLIDER_Y_INSET puts the slider's TOP at scroll.TOP - SLIDER_Y_INSET, so
-- arrow.TOP = slider.TOP + ARROW_GAP + ARROW_H lands at scroll.TOP exactly
-- when SLIDER_Y_INSET = ARROW_GAP + ARROW_H = 14 + 11 = 25.
-- Classic-skin metrics: the native 3.3.5 UIPanelScrollBar is 16 wide with 16-tall arrows sitting
-- outside the slider (UIPanelScrollFrameTemplate's own TOPRIGHT(6,-16)/BOTTOMRIGHT(6,16) anchors).
local CLASSIC_WIDTH   = 16
local CLASSIC_Y_INSET = 16

local CAP_H          = 8                       -- minimal-scrollbar-small-thumb-top atlas size
local VISIBLE_GAP    = 6                       -- visible buffer between thumb cap and arrow
local ARROW_GAP      = CAP_H + VISIBLE_GAP     -- 14
local SLIDER_Y_INSET = ARROW_H + ARROW_GAP     -- 25

-- Internal helpers.
local function setAtlas(tex, name, useAtlasSize)
  if tex and EJ.tex and EJ.tex.SetAtlas then
    EJ.tex.SetAtlas(tex, name, useAtlasSize)
  end
end

local function reskinArrowButton(button, normalAtlas, overAtlas, downAtlas, anchor)
  if not button then return end

  -- Re-anchor with ARROW_GAP offset from slider.TOP/BOTTOM. Arrows still
  -- live OUTSIDE the slider (so the thumb's drag range — which is the
  -- slider's full extent — can't overlap them), but with an 8 px buffer
  -- so the thumb visually stops short of the arrows. Matches retail's
  -- track inset 19 - arrow height 11 = 8 px gap (MinimalScrollBar.xml:26).
  button:ClearAllPoints()
  local sb = button:GetParent()
  if anchor == "TOP" then
    button:SetPoint("BOTTOM", sb, "TOP", 0, ARROW_GAP)
  else
    button:SetPoint("TOP",    sb, "BOTTOM", 0, -ARROW_GAP)
  end

  -- Modify the existing Normal/Pushed/Disabled/Highlight textures in
  -- place via SetAtlas (sets both texture AND the atlas's specific
  -- texcoord sub-rect). Don't replace via SetNormalTexture(newTex) —
  -- that loses the template's anchor setup.
  local n = button:GetNormalTexture()
  local p = button:GetPushedTexture()
  local d = button:GetDisabledTexture()
  local h = button:GetHighlightTexture()
  if n then setAtlas(n, normalAtlas, false) end
  if p then setAtlas(p, downAtlas,   false) end
  if d then setAtlas(d, normalAtlas, false); d:SetDesaturated(true) end
  if h then
    -- Highlight rendered ADD over the normal during hover — the "-over"
    -- atlas is a slightly brighter variant designed for this overlay.
    setAtlas(h, overAtlas, false)
    h:SetBlendMode("ADD")
  end
  button:SetSize(ARROW_W, ARROW_H)
end

local function buildTrack(sb)
  if sb._ejTrackBegin then return end  -- idempotent

  -- Track texture pieces on BACKGROUND layer of the slider. Anchored
  -- to slider's full extent (no inset — arrows live OUTSIDE the slider).
  local begin = sb:CreateTexture(nil, "BACKGROUND")
  setAtlas(begin, "minimal-scrollbar-track-top", true)
  begin:SetPoint("TOP", sb, "TOP", 0, 0)

  local endTex = sb:CreateTexture(nil, "BACKGROUND")
  setAtlas(endTex, "minimal-scrollbar-track-bottom", true)
  endTex:SetPoint("BOTTOM", sb, "BOTTOM", 0, 0)

  local middle = sb:CreateTexture(nil, "BACKGROUND")
  setAtlas(middle, "!minimal-scrollbar-track-middle", false)
  middle:SetPoint("TOPLEFT",     begin,  "BOTTOMLEFT")
  middle:SetPoint("BOTTOMRIGHT", endTex, "TOPRIGHT")

  sb._ejTrackBegin, sb._ejTrackEnd, sb._ejTrackMiddle = begin, endTex, middle
end

-- 3-piece thumb (top cap + middle + bottom cap). Hover/press state swap
-- via OnEnter/OnLeave/OnMouseDown/OnMouseUp on the slider — retail's
-- MinimalScrollBarThumbScriptsMixin handles state swap on the Thumb Button
-- itself, but Slider's ThumbTexture isn't a Button, so we attach handlers
-- to the slider instead (mouse over slider with thumb under cursor =
-- hover).
local function buildThumb(sb)
  if not sb.SetThumbTexture then return end
  local thumb = sb:GetThumbTexture()
  if not thumb then return end

  setAtlas(thumb, "minimal-scrollbar-small-thumb-middle", false)
  thumb:SetSize(THUMB_WIDTH, THUMB_HEIGHT)

  -- Cap textures host. Caps live on a CHILD FRAME at higher frame level than
  -- the slider so they render ABOVE the Slider widget's ThumbTexture. Caps
  -- anchored as siblings on the slider (ARTWORK+1 / OVERLAY+7) get covered by
  -- the slider's internal thumb render — confirmed in QuestFrame port
  -- ("scrollbar handle should have round corners, parts of the handle
  -- missing"). Mirrors MinimalScrollBar's structure (era MinimalScrollBar.xml:
  -- 50-86) where Begin/Middle/End live on the Thumb EventButton (a frame
  -- child), not directly on the slider.
  if not sb._ejThumbCapHost then
    local host = CreateFrame("Frame", nil, sb)
    host:SetFrameLevel((sb:GetFrameLevel() or 1) + 5)
    -- Anchor host TO THE THUMB so caps follow the thumb as it scrolls.
    host:SetPoint("TOPLEFT",     thumb, "TOPLEFT",     0, 0)
    host:SetPoint("BOTTOMRIGHT", thumb, "BOTTOMRIGHT", 0, 0)
    sb._ejThumbCapHost = host
  end
  if not sb._ejThumbCapTop then
    local capTop = sb._ejThumbCapHost:CreateTexture(nil, "OVERLAY")
    setAtlas(capTop, "minimal-scrollbar-small-thumb-top", true)
    capTop:SetPoint("TOP", sb._ejThumbCapHost, "TOP", 0, 0)
    sb._ejThumbCapTop = capTop
  end
  if not sb._ejThumbCapBot then
    local capBot = sb._ejThumbCapHost:CreateTexture(nil, "OVERLAY")
    setAtlas(capBot, "minimal-scrollbar-small-thumb-bottom", true)
    capBot:SetPoint("BOTTOM", sb._ejThumbCapHost, "BOTTOM", 0, 0)
    sb._ejThumbCapBot = capBot
  end

  -- Hover / press state swap. The 3 thumb textures cycle through:
  --   up   → minimal-scrollbar-small-thumb-{top,middle,bottom}        (idle)
  --   over → minimal-scrollbar-small-thumb-{top,middle,bottom}-over   (hover)
  --   down → minimal-scrollbar-small-thumb-{top,middle,bottom}-down   (drag)
  if not sb._ejThumbHoverHooked then
    sb._ejThumbHoverHooked = true
    local function applyState(suffix)
      setAtlas(thumb,             "minimal-scrollbar-small-thumb-middle" .. suffix, false)
      setAtlas(sb._ejThumbCapTop, "minimal-scrollbar-small-thumb-top"    .. suffix, true)
      setAtlas(sb._ejThumbCapBot, "minimal-scrollbar-small-thumb-bottom" .. suffix, true)
    end
    sb:HookScript("OnEnter",     function() applyState("-over") end)
    sb:HookScript("OnLeave",     function() applyState("")      end)
    sb:HookScript("OnMouseDown", function() applyState("-down") end)
    sb:HookScript("OnMouseUp",   function() applyState("-over") end)
  end
end

-- Public entry.
function EJ.scrollbar.Reskin(scroll, opts)
  if not scroll then return end
  -- UIPanelScrollFrameTemplate exposes scroll.ScrollBar; HybridScrollFrame
  -- exposes scroll.scrollBar (lowercase). Accept either.
  local sb = scroll.ScrollBar or scroll.scrollBar
  if not sb then return end
  -- Some scrollbar templates (Hybrid, Faux) name their arrows globally as
  -- $parentScrollBarScrollUpButton but don't set sb.ScrollUpButton. Resolve by
  -- name so the arrow reskin/strata/visibility below find them. Additive — only
  -- fills the field when absent, so UIPanelScrollBar callers are unaffected.
  if not sb.ScrollUpButton then
    local sbName = sb.GetName and sb:GetName()
    if sbName then
      sb.ScrollUpButton   = _G[sbName .. "ScrollUpButton"]
      sb.ScrollDownButton = _G[sbName .. "ScrollDownButton"]
    end
  end

  opts = opts or {}
  local xOffset            = opts.x                  or 7
  local strataHigh         = opts.strataHigh         ~= false
  local hideIfUnscrollable = opts.hideIfUnscrollable == true
  local classic            = opts.classic
  if classic == nil then classic = EJ.skin and EJ.skin.Is and EJ.skin.Is(EJ.skin.CLASSIC) or false end

  -- Hide the classic track art baked into the underlying Slider template so it can't
  -- bleed under our modern minimal track. UIPanelStretchableArtScrollBarTemplate
  -- (ChannelList) bakes Top/Bottom/Middle (UI-Character-ScrollBar) + a black Background
  -- straight onto the slider; the Trim/Trine variants bake trackBG/Track. We draw our own
  -- 3-piece track over the top, so these are pure leftover art — kill them everywhere
  -- (additive: callers that hand-hide named track regions, e.g. ItemTextFrame, are
  -- unaffected). Re-hide on Show in case the template's OnShow re-reveals them.
  local CLASSIC_TRACK = { "Top", "Bottom", "Middle", "Background", "trackBG", "Track" }
  local function hideClassicTrack()
    for _, key in ipairs(CLASSIC_TRACK) do
      local r = sb[key]
      if r and r ~= sb._ejTrackBegin and r ~= sb._ejTrackEnd and r ~= sb._ejTrackMiddle
         and r.Hide then r:Hide() end
    end
  end
  if not classic then hideClassicTrack() end
  if not classic and not sb._ejTrackHideHooked then
    sb._ejTrackHideHooked = true
    sb:HookScript("OnShow", hideClassicTrack)
  end

  -- Enable mouse wheel on the ScrollFrame. UIPanelScrollFrameTemplate's
  -- XML doesn't set enableMouseWheel="true" and UIPanelScrollFrame_OnLoad
  -- doesn't call self:EnableMouseWheel(true) — without explicit enablement,
  -- wheel events never fire ScrollFrameTemplate_OnMouseWheel and content
  -- can't be scrolled via the wheel. Slider drag still works independently
  -- (Slider widget has its own mouse handling).
  scroll:EnableMouseWheel(true)

  -- Position + size. Visual is retail's 8 wide; hit rect insets give a
  -- 12-wide click target for drag tolerance. SLIDER_Y_INSET leaves room
  -- for arrows OUTSIDE the slider's TOP/BOTTOM (see design note above).
  -- Classic: the native bar is twice as wide, so shift it left by half the difference to keep it
  -- centred on the same gutter line the minimal bar uses.
  sb:ClearAllPoints()
  if classic then
    local cx = xOffset - (CLASSIC_WIDTH - SLIDER_WIDTH) / 2
    sb:SetPoint("TOPLEFT",    scroll, "TOPRIGHT",    cx, -CLASSIC_Y_INSET)
    sb:SetPoint("BOTTOMLEFT", scroll, "BOTTOMRIGHT", cx,  CLASSIC_Y_INSET)
    sb:SetWidth(CLASSIC_WIDTH)
  else
    sb:SetPoint("TOPLEFT",    scroll, "TOPRIGHT",    xOffset, -SLIDER_Y_INSET)
    sb:SetPoint("BOTTOMLEFT", scroll, "BOTTOMRIGHT", xOffset,  SLIDER_Y_INSET)
    sb:SetWidth(SLIDER_WIDTH)
    sb:SetHitRectInsets(-2, -2, 0, 0)  -- 2 px beyond each side for usability
  end

  -- Strata promotion. The scrollbar otherwise gets intercepted by layered
  -- frames below (Era's parent ReputationFrame etc. with enableMouse=true).
  if strataHigh then
    sb:SetFrameStrata("HIGH")
    if sb.ScrollUpButton   then sb.ScrollUpButton:SetFrameStrata("HIGH")   end
    if sb.ScrollDownButton then sb.ScrollDownButton:SetFrameStrata("HIGH") end
  end
  sb:EnableMouse(true)

  if sb.ScrollUpButton   then sb.ScrollUpButton:EnableMouse(true)   end
  if sb.ScrollDownButton then sb.ScrollDownButton:EnableMouse(true) end

  -- Classic skin: the template's own arrows/knob are the look — skip the minimal art (and its
  -- thumb hide, which only exists to avoid a caps-only minimal thumb).
  if not classic then
    -- Arrows: anchored OUTSIDE slider TOP/BOTTOM with an 8 px gap so the
    -- thumb's drag range stops visually short of the arrows.
    reskinArrowButton(sb.ScrollUpButton,
      "minimal-scrollbar-arrow-top",
      "minimal-scrollbar-arrow-top-over",
      "minimal-scrollbar-arrow-top-down",
      "TOP")
    reskinArrowButton(sb.ScrollDownButton,
      "minimal-scrollbar-arrow-bottom",
      "minimal-scrollbar-arrow-bottom-over",
      "minimal-scrollbar-arrow-bottom-down",
      "BOTTOM")

    -- Track + thumb.
    buildTrack(sb)
    buildThumb(sb)

    -- Thumb hides when content fits the viewport (retail ScrollBarMixin:Update,
    -- ScrollBar.lua:236-239 — showThumb = hasScrollableExtent). The arrows and
    -- track stay (retail keeps the steppers visible, just disabled at the ends).
    -- Without this an unscrollable list shows a degenerate caps-only thumb with no
    -- middle ("handlebar middle isn't rendering"). Independent of the
    -- hideIfUnscrollable (whole-bar) behavior below.
    local function refreshThumb()
      local yr = (scroll.GetVerticalScrollRange and scroll:GetVerticalScrollRange()) or 0
      local show = yr and yr > 1
      local thumb = sb.GetThumbTexture and sb:GetThumbTexture()
      if thumb then EJ.SetShown(thumb, show) end
      if sb._ejThumbCapHost then EJ.SetShown(sb._ejThumbCapHost, show) end
    end
    scroll:HookScript("OnScrollRangeChanged", refreshThumb)
    if EJ.After then EJ.After(0, refreshThumb) end
  end

  -- Visibility behavior.
  if hideIfUnscrollable then
    -- Auto-hide when content fits viewport. Matches retail MinimalScrollBar.xml:312
    -- hideIfUnscrollable=true (the description-popup behavior). Hook
    -- OnScrollRangeChanged to refresh visibility whenever content height
    -- changes.
    scroll.scrollBarHideable = true
    local function applyVisibility()
      local yrange = scroll.GetVerticalScrollRange and scroll:GetVerticalScrollRange() or 0
      local visible = yrange > 0
      if sb.ScrollUpButton   then EJ.SetShown(sb.ScrollUpButton, visible)   end
      if sb.ScrollDownButton then EJ.SetShown(sb.ScrollDownButton, visible) end
      EJ.SetShown(sb, visible)
    end
    scroll:HookScript("OnScrollRangeChanged", applyVisibility)
    -- Apply initial state after a tick (yrange isn't computed until after
    -- the next frame's layout pass).
    if EJ.After then EJ.After(0, applyVisibility) end
  else
    -- Force arrows + bar always visible. Era's ScrollFrame_OnScrollRange
    -- Changed (era SecureScrollTemplates.lua:82-87) hides everything when
    -- yrange is 0 IF scrollBarHideable is set. Disable that flag, then
    -- explicit Show + hook OnScrollRangeChanged to re-Show.
    scroll.scrollBarHideable = nil
    if sb.ScrollUpButton   then sb.ScrollUpButton:Show()   end
    if sb.ScrollDownButton then sb.ScrollDownButton:Show() end
    sb:Show()
    scroll:HookScript("OnScrollRangeChanged", function()
      if sb.ScrollUpButton   then sb.ScrollUpButton:Show()   end
      if sb.ScrollDownButton then sb.ScrollDownButton:Show() end
      sb:Show()
    end)
  end
end

-- =============================================================================================
-- UI skin: "dragonflight" (default; retail metal border, round portrait, RedButton close, metal
-- tabs, minimal scrollbars) or "classic" (the Cata/MoP FrameGeneral border, red tabs, native
-- scrollbars). The journal's own UI-EJ-* art is the same in both. A change applies after a reload.
-- =============================================================================================
EJ.skin = EJ.skin or {}

EJ.skin.CLASSIC      = "classic"
EJ.skin.DRAGONFLIGHT = "dragonflight"

-- Known skins. label = user-facing name (options dropdown / chat).
EJ.skin.LIST = {
  { key = EJ.skin.DRAGONFLIGHT, label = "Dragonflight" },
  { key = EJ.skin.CLASSIC,      label = "Classic" },
}

local function isValid(key)
  for _, s in ipairs(EJ.skin.LIST) do if s.key == key then return true end end
  return false
end

-- Active skin key. Reads the saved setting (EJ.db is set in Core.lua at ADDON_LOADED);
-- coalesces to dragonflight before the DB exists or if a stored value is unknown.
function EJ.skin.Get()
  local k = EJ.db and EJ.db.skin
  if k and isValid(k) then return k end
  return EJ.skin.DRAGONFLIGHT
end

function EJ.skin.Is(key) return EJ.skin.Get() == key end

-- Human-readable label for a key (falls back to the key itself).
function EJ.skin.Label(key)
  for _, s in ipairs(EJ.skin.LIST) do if s.key == key then return s.label end end
  return key
end

-- StaticPopup offering the reload that actually applies a newly-chosen skin.
StaticPopupDialogs = StaticPopupDialogs or {}
StaticPopupDialogs["EJ_SKIN_RELOAD"] = {
  text = "Encounter Journal: switch to the %s skin? This reloads your UI.",
  button1 = OKAY or "Okay",
  button2 = CANCEL or "Cancel",
  OnAccept = function() ReloadUI() end,
  timeout = 0, whileDead = 1, hideOnEscape = 1, preferredIndex = 3,
}

-- Persist a skin choice. Returns true if it changed. When `prompt` is not false and the value
-- changed, shows the reload popup (the only way the live frame picks up the new skin).
function EJ.skin.Set(key, prompt)
  if not isValid(key) then
    if DEFAULT_CHAT_FRAME then
      DEFAULT_CHAT_FRAME:AddMessage("|cffffd200EncounterJournal|r: unknown skin '" .. tostring(key) .. "'.")
    end
    return false
  end
  EJ.db = EJ.db or {}
  if EJ.db.skin == key then return false end
  EJ.db.skin = key
  if prompt ~= false then
    StaticPopup_Show("EJ_SKIN_RELOAD", EJ.skin.Label(key))
  end
  return true
end


-- Interface → AddOns → Encounter Journal: a skin dropdown.
local function buildOptionsPanel()
  local panel = CreateFrame("Frame", "EJ_OptionsPanel", UIParent)
  panel.name = "Encounter Journal"

  local title = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
  title:SetPoint("TOPLEFT", 16, -16)
  title:SetText("Encounter Journal")

  local sub = panel:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
  sub:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -8)
  sub:SetPoint("RIGHT", panel, "RIGHT", -32, 0)
  sub:SetJustifyH("LEFT"); sub:SetJustifyV("TOP")
  sub:SetText("Choose how the journal window looks. Switching skins reloads your UI.")

  -- Skin label + dropdown.
  local skinLabel = panel:CreateFontString(nil, "ARTWORK", "GameFontNormal")
  skinLabel:SetPoint("TOPLEFT", sub, "BOTTOMLEFT", 0, -24)
  skinLabel:SetText("UI Skin")

  do
    local dd = EJ.dropdown.New(panel, "EJ_OptionsSkinDropdown", { width = 180 })
    dd:SetPoint("TOPLEFT", skinLabel, "BOTTOMLEFT", -16, -4)
    dd:SetDefaultText(EJ.skin.Label(EJ.skin.Get()))
    dd:SetupMenu(function(_, root)
      for _, s in ipairs(EJ.skin.LIST) do
        local key = s.key
        root:CreateRadio(s.label,
          function() return EJ.skin.Is(key) end,
          function() EJ.skin.Set(key) end)
      end
    end)
    panel:SetScript("OnShow", function() dd:GenerateMenu() end)
  end

  InterfaceOptions_AddCategory(panel)
end

-- Build at load (InterfaceOptionsFrame exists by then on 3.3.5a). Guarded so a failure here can't
-- abort the addon.
pcall(buildOptionsPanel)
