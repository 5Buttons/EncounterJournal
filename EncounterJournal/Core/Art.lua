-- Core/Art.lua — the journal's chrome art: shipped texture sheets, the atlas table (retail atlas
-- nickname → sheet + texcoords), the nine-slice window borders, the window title, the RedButton
-- close button and the round portrait.
--
-- 3.3.5a has no atlas system and Texture:SetTexture cannot read a FileDataID (it draws the red
-- "missing" square), so every retail piece the journal draws is a BLP shipped under Art\ and
-- addressed through EJ.tex.SetAtlas below.

EJ = EJ or {}
EJ.tex = EJ.tex or {}

-- FileDataID → shipped BLP path. Filled by this file and by EncounterJournal\Assets.lua.
EJ.tex.localFiles = EJ.tex.localFiles or {}
function EJ.tex.RegisterLocal(fdid, path)
  EJ.tex.localFiles[fdid] = path
end

-- Atlas table: lowercase nickname → { file = FDID | path = BLP path, left, right, top, bottom,
-- width, height }.
local ATLAS = {}
local function reg(tbl)
  for name, info in pairs(tbl) do ATLAS[name:lower()] = info end
end

-- The raw entry for an atlas nickname, or nil.
function EJ.tex.AtlasEntry(name)
  return name and ATLAS[name:lower()] or nil
end

-- Apply an atlas nickname to a texture. Returns true on success. A miss leaves the texture
-- untouched (callers keep their native art). When !!!ClassicAPI is loaded, atlases registered in
-- its C_Texture table are used as a fallback (its names are case-sensitive).
function EJ.tex.SetAtlas(tex, name, useAtlasSize)
  if not (tex and name) then return false end
  local entry = ATLAS[name:lower()]
  if not entry then
    if tex.SetAtlas and C_Texture and C_Texture.GetAtlasExists and C_Texture.GetAtlasExists(name) then
      tex:SetAtlas(name, useAtlasSize)
      return true
    end
    return false
  end
  local source = entry.path or EJ.tex.localFiles[entry.file]
  if type(source) ~= "string" then return false end   -- sheet not shipped: a raw FDID renders red
  tex:SetTexture(source)
  tex:SetTexCoord(entry.left, entry.right, entry.top, entry.bottom)
  if useAtlasSize and entry.width and entry.height then
    tex:SetSize(entry.width, entry.height)
  end
  return true
end

local COMMON = "Interface\\AddOns\\EncounterJournal\\Art\\Common\\"
-- ---------------------------------------------------------------------------------------------
-- Shipped sheets (FDID → local BLP). Every atlas below points at one of these.
-- ---------------------------------------------------------------------------------------------
EJ.tex.RegisterLocal(374155,  COMMON .. "374155-uibackground-rock.blp")                      -- 1024x1024 DXT1 body fill
EJ.tex.RegisterLocal(1723831, COMMON .. "1723831-uiframe-inner.blp")                         -- inset corners (6x6)
EJ.tex.RegisterLocal(1723832, COMMON .. "1723832-uiframe-inner.blp")                         -- inset L/R tiles
EJ.tex.RegisterLocal(1723833, COMMON .. "1723833-uiframe-inner.blp")                         -- inset T/B band + streaks
EJ.tex.RegisterLocal(4698972, COMMON .. "4698972-redbutton-exit-2x.blp")                     -- RedButton close states
EJ.tex.RegisterLocal(4707839, COMMON .. "4707839-uiframe-tab.blp")                           -- DF metal panel tabs
EJ.tex.RegisterLocal(4331838, COMMON .. "4331838-minimal-scrollbar.blp")                     -- track caps + arrows
EJ.tex.RegisterLocal(4332072, COMMON .. "4332072-minimal-scrollbar-track-middle.blp")        -- !track-middle 1px tile
EJ.tex.RegisterLocal(5142784, COMMON .. "5142784-minimal-scrollbar-small-thumb-middle.blp")  -- thumb middle strip
EJ.tex.RegisterLocal(5142787, COMMON .. "5142787-minimal-scrollbar-small.blp")               -- thumb caps

-- ---------------------------------------------------------------------------------------------
-- InsetFrameTemplate inner border (the thin gold recess trim) — the retail rects, for anyone
-- applying the EJ.nineslice "InsetFrameTemplate" layout on a plain frame.
-- ---------------------------------------------------------------------------------------------
reg({
  ["ui-frame-innertopleft"]       = { file = 1723831, left = 0.757812, right = 0.804688, top = 0.554688, bottom = 0.601562, width = 6, height = 6 },
  ["ui-frame-innertopright"]      = { file = 1723831, left = 0.820312, right = 0.867188, top = 0.554688, bottom = 0.601562, width = 6, height = 6 },
  ["ui-frame-innerbotleftcorner"] = { file = 1723831, left = 0.632812, right = 0.679688, top = 0.554688, bottom = 0.601562, width = 6, height = 6 },
  ["ui-frame-innerbotright"]      = { file = 1723831, left = 0.695312, right = 0.742188, top = 0.554688, bottom = 0.601562, width = 6, height = 6 },
  ["!ui-frame-innerlefttile"]     = { file = 1723832, left = 0.484375, right = 0.531250, top = 0.000000, bottom = 1.000000, width = 3, height = 256 },
  ["!ui-frame-innerrighttile"]    = { file = 1723832, left = 0.562500, right = 0.609375, top = 0.000000, bottom = 1.000000, width = 3, height = 256 },
  ["_ui-frame-innertoptile"]      = { file = 1723833, left = 0.000000, right = 1.000000, top = 0.906250, bottom = 0.929688, width = 256, height = 3 },
  ["_ui-frame-innerbottile"]      = { file = 1723833, left = 0.000000, right = 1.000000, top = 0.867188, bottom = 0.890625, width = 256, height = 3 },
})

-- ---------------------------------------------------------------------------------------------
-- RedButton close-button family (sheet 4698972) — ModernizeCloseButton below.
-- 7-col x 3-row grid of 36x38 cells: row1 normal / row2 disabled / row3 pressed; col2 = Exit,
-- col4 = Highlight.
-- ---------------------------------------------------------------------------------------------
reg({
  ["redbutton-exit-2x"]          = { file = 4698972, left = 0.152344, right = 0.292969, top = 0.007812, bottom = 0.304688, width = 36, height = 38 },
  ["redbutton-exit-disabled-2x"] = { file = 4698972, left = 0.152344, right = 0.292969, top = 0.320312, bottom = 0.617188, width = 36, height = 38 },
  ["redbutton-exit-pressed-2x"]  = { file = 4698972, left = 0.152344, right = 0.292969, top = 0.632812, bottom = 0.929688, width = 36, height = 38 },
  ["redbutton-highlight-2x"]     = { file = 4698972, left = 0.449219, right = 0.589844, top = 0.007812, bottom = 0.304688, width = 36, height = 38 },
})

-- ---------------------------------------------------------------------------------------------
-- Dragonflight metal panel tabs (sheet 4707839) — Core/Widgets.lua tabs. "tab" = inactive (36 tall),
-- "activetab" = the selected gold tab (42 tall). The `_` centers are 1px-wide horizontal tiles.
-- ---------------------------------------------------------------------------------------------
reg({
  ["uiframe-tab-left"]          = { file = 4707839, left = 0.015625, right = 0.562500, top = 0.816406, bottom = 0.957031, width = 35, height = 36 },
  ["uiframe-tab-right"]         = { file = 4707839, left = 0.015625, right = 0.593750, top = 0.667969, bottom = 0.808594, width = 37, height = 36 },
  ["_uiframe-tab-center"]       = { file = 4707839, left = 0.000000, right = 0.015625, top = 0.175781, bottom = 0.316406, width = 1,  height = 36 },
  ["uiframe-activetab-left"]    = { file = 4707839, left = 0.015625, right = 0.562500, top = 0.496094, bottom = 0.660156, width = 35, height = 42 },
  ["uiframe-activetab-right"]   = { file = 4707839, left = 0.015625, right = 0.593750, top = 0.324219, bottom = 0.488281, width = 37, height = 42 },
  ["_uiframe-activetab-center"] = { file = 4707839, left = 0.000000, right = 0.015625, top = 0.003906, bottom = 0.167969, width = 1,  height = 42 },
})

-- ---------------------------------------------------------------------------------------------
-- MinimalScrollBar family (track/arrows 4331838, track middle 4332072, thumb caps 5142787, thumb
-- middle 5142784) — Core/Widgets.lua scrollbars. Registered by name exactly as that file asks for them.
-- ---------------------------------------------------------------------------------------------
reg({
  ["minimal-scrollbar-track-top"]    = { file = 4331838, left = 0.164062, right = 0.226562, top = 0.609375, bottom = 0.734375, width = 8, height = 8 },
  ["minimal-scrollbar-track-bottom"] = { file = 4331838, left = 0.085938, right = 0.148438, top = 0.765625, bottom = 0.890625, width = 8, height = 8 },
  ["!minimal-scrollbar-track-middle"]= { file = 4332072, left = 0.015625, right = 0.140625, top = 0.000000, bottom = 0.000977, width = 8, height = 1 },
  ["minimal-scrollbar-arrow-top"]         = { file = 4331838, left = 0.687500, right = 0.820312, top = 0.015625, bottom = 0.187500, width = 17, height = 11 },
  ["minimal-scrollbar-arrow-top-over"]    = { file = 4331838, left = 0.390625, right = 0.523438, top = 0.218750, bottom = 0.390625, width = 17, height = 11 },
  ["minimal-scrollbar-arrow-top-down"]    = { file = 4331838, left = 0.835938, right = 0.968750, top = 0.015625, bottom = 0.187500, width = 17, height = 11 },
  ["minimal-scrollbar-arrow-bottom"]      = { file = 4331838, left = 0.242188, right = 0.375000, top = 0.812500, bottom = 0.984375, width = 17, height = 11 },
  ["minimal-scrollbar-arrow-bottom-over"] = { file = 4331838, left = 0.539062, right = 0.671875, top = 0.015625, bottom = 0.187500, width = 17, height = 11 },
  ["minimal-scrollbar-arrow-bottom-down"] = { file = 4331838, left = 0.390625, right = 0.523438, top = 0.015625, bottom = 0.187500, width = 17, height = 11 },
  ["minimal-scrollbar-small-thumb-middle"]      = { file = 5142784, left = 0.484375, right = 0.609375, top = 0.000977, bottom = 0.699219, width = 8, height = 715 },
  ["minimal-scrollbar-small-thumb-middle-over"] = { file = 5142784, left = 0.328125, right = 0.453125, top = 0.000977, bottom = 0.699219, width = 8, height = 715 },
  ["minimal-scrollbar-small-thumb-middle-down"] = { file = 5142784, left = 0.171875, right = 0.296875, top = 0.000977, bottom = 0.699219, width = 8, height = 715 },
  ["minimal-scrollbar-small-thumb-top"]       = { file = 5142787, left = 0.312500, right = 0.437500, top = 0.843750, bottom = 0.968750, width = 8, height = 8 },
  ["minimal-scrollbar-small-thumb-top-over"]  = { file = 5142787, left = 0.468750, right = 0.593750, top = 0.843750, bottom = 0.968750, width = 8, height = 8 },
  ["minimal-scrollbar-small-thumb-top-down"]  = { file = 5142787, left = 0.468750, right = 0.593750, top = 0.687500, bottom = 0.812500, width = 8, height = 8 },
  ["minimal-scrollbar-small-thumb-bottom"]      = { file = 5142787, left = 0.609375, right = 0.734375, top = 0.484375, bottom = 0.609375, width = 8, height = 8 },
  ["minimal-scrollbar-small-thumb-bottom-over"] = { file = 5142787, left = 0.312500, right = 0.437500, top = 0.687500, bottom = 0.812500, width = 8, height = 8 },
  ["minimal-scrollbar-small-thumb-bottom-down"] = { file = 5142787, left = 0.765625, right = 0.890625, top = 0.484375, bottom = 0.609375, width = 8, height = 8 },
})

-- ---------------------------------------------------------------------------------------------
-- Window frame art (both skins), with direct `path` entries instead of FileDataIDs.
--
-- DRAGONFLIGHT skin: the retail metal PortraitFrameTemplate nineslice
-- CLASSIC skin: the Cata/MoP FrameGeneral UI-Frame pieces of the old PortraitFrameTemplate /
-- ---------------------------------------------------------------------------------------------
local FRAME   = "Interface\\AddOns\\EncounterJournal\\Art\\Frame\\"
local CLASSIC = FRAME .. "Classic\\"
local function px(path, w, h, L, R, T, B, sw, sh)
  return { path = path, left = L / sw, right = R / sw, top = T / sh, bottom = B / sh, width = w, height = h }
end
local function tc(path, w, h, L, R, T, B)
  return { path = path, left = L, right = R, top = T, bottom = B, width = w, height = h }
end
reg({
  ["UI-Frame-PortraitMetal-CornerTopLeft"] = px(FRAME .. "uiframemetal2x.blp", 75, 75,   1, 151, 153, 303, 512, 512),
  ["UI-Frame-Metal-CornerTopLeft"]         = px(FRAME .. "uiframemetal2x.blp", 75, 75,   1, 151,   1, 151, 512, 512),
  ["UI-Frame-Metal-CornerTopRight"]        = px(FRAME .. "uiframemetal2x.blp", 75, 75, 153, 303,   1, 151, 512, 512),
  ["UI-Frame-Metal-CornerBottomLeft"]      = px(FRAME .. "uiframemetal2x.blp", 32, 32, 153, 217, 153, 217, 512, 512),
  ["UI-Frame-Metal-CornerBottomRight"]     = px(FRAME .. "uiframemetal2x.blp", 32, 32, 219, 283, 153, 217, 512, 512),
  ["_UI-Frame-Metal-EdgeTop"]    = px(FRAME .. "uiframemetalhorizontal2x.blp", 32, 75, 0, 64,   1, 151, 64, 256),
  ["_UI-Frame-Metal-EdgeBottom"] = px(FRAME .. "uiframemetalhorizontal2x.blp", 16, 32, 0, 32, 153, 217, 64, 256),
  ["!UI-Frame-Metal-EdgeLeft"]   = px(FRAME .. "uiframemetalvertical2x.blp", 75, 16,   1, 151, 0, 32, 512, 32),
  ["!UI-Frame-Metal-EdgeRight"]  = px(FRAME .. "uiframemetalvertical2x.blp", 75, 16, 153, 303, 0, 32, 512, 32),
  ["_UI-Frame-TopTileStreaks"]   = px(FRAME .. "uiframehorizontal.blp", 256, 43, 0, 256, 1, 44, 256, 128),

  ["classic-UI-Frame-Portrait"]        = tc(CLASSIC .. "UI-Frame",  78,  78, 0.0078125, 0.6171875, 0.0078125, 0.6171875),
  ["classic-UI-Frame-TopCornerRight"]  = tc(CLASSIC .. "UI-Frame",  33,  33, 0.6328125, 0.890625,  0.0078125, 0.265625),
  ["classic-UI-Frame-BotCornerLeft"]   = tc(CLASSIC .. "UI-Frame",  14,  14, 0.0078125, 0.1171875, 0.6328125, 0.7421875),
  ["classic-UI-Frame-BotCornerRight"]  = tc(CLASSIC .. "UI-Frame",  11,  11, 0.1328125, 0.21875,   0.8984375, 0.984375),
  ["classic-_UI-Frame-TitleTileBg"]    = tc(CLASSIC .. "_UI-Frame", 256, 17, 0, 1, 0.2890625, 0.421875),
  ["classic-_UI-Frame-TitleTile"]      = tc(CLASSIC .. "_UI-Frame", 256, 28, 0, 1, 0.4375,    0.65625),
  ["classic-_UI-Frame-TopTileStreaks"] = tc(CLASSIC .. "_UI-Frame", 256, 37, 0, 1, 0.671875,  0.9609375),
  ["classic-_UI-Frame-Bot"]            = tc(CLASSIC .. "_UI-Frame", 256,  9, 0, 1, 0.203125,  0.2734375),
  ["classic-!UI-Frame-LeftTile"]       = tc(CLASSIC .. "!UI-Frame", 16, 256, 0.359375, 0.609375, 0, 1),
  ["classic-!UI-Frame-RightTile"]      = tc(CLASSIC .. "!UI-Frame", 10, 256, 0.171875, 0.328125, 0, 1),
})
EJ.tex.CLASSIC_ROCK = CLASSIC .. "UI-Background-Rock"

-- ---------------------------------------------------------------------------------------------
-- Nine-slice borders — retail's NineSliceUtil.ApplyLayout walker, resolving each piece through
-- EJ.tex.SetAtlas. Layout data transcribed from retail NineSliceLayouts.lua; `w`/`h` override a
-- piece's size where the shipped sheet is a -2x variant.
-- ---------------------------------------------------------------------------------------------
EJ.nineslice = {}
local LAYOUTS = {
  -- InsetFrameTemplate: the thin gold inner border around an inset's content area.
  InsetFrameTemplate = {
    TopLeftCorner     = { layer = "BORDER", subLevel = -5, atlas = "UI-Frame-InnerTopLeft",        w = 6, h = 6 },
    TopRightCorner    = { layer = "BORDER", subLevel = -5, atlas = "UI-Frame-InnerTopRight",       w = 6, h = 6 },
    BottomLeftCorner  = { layer = "BORDER", subLevel = -5, atlas = "UI-Frame-InnerBotLeftCorner",  w = 6, h = 6, x = 0, y = -1 },
    BottomRightCorner = { layer = "BORDER", subLevel = -5, atlas = "UI-Frame-InnerBotRight",       w = 6, h = 6, x = 0, y = -1 },
    TopEdge    = { layer = "BORDER", subLevel = -5, atlas = "_UI-Frame-InnerTopTile",   h = 3 },
    BottomEdge = { layer = "BORDER", subLevel = -5, atlas = "_UI-Frame-InnerBotTile",   h = 3 },
    LeftEdge   = { layer = "BORDER", subLevel = -5, atlas = "!UI-Frame-InnerLeftTile",  w = 3 },
    RightEdge  = { layer = "BORDER", subLevel = -5, atlas = "!UI-Frame-InnerRightTile", w = 3 },
  },
  -- PortraitFrameTemplate: the metal window border; the top-left corner has the round cutout
  -- for the 62x62 portrait.
  PortraitFrameTemplate = {
    TopLeftCorner     = { layer = "OVERLAY", atlas = "UI-Frame-PortraitMetal-CornerTopLeft", w = 75, h = 75, x = -13, y = 16 },
    TopRightCorner    = { layer = "OVERLAY", atlas = "UI-Frame-Metal-CornerTopRight",        w = 75, h = 75, x =   4, y = 16 },
    BottomLeftCorner  = { layer = "OVERLAY", atlas = "UI-Frame-Metal-CornerBottomLeft",      w = 32, h = 32, x = -13, y = -3 },
    BottomRightCorner = { layer = "OVERLAY", atlas = "UI-Frame-Metal-CornerBottomRight",     w = 32, h = 32, x =   4, y = -3 },
    TopEdge    = { layer = "OVERLAY", atlas = "_UI-Frame-Metal-EdgeTop",    h = 75 },
    BottomEdge = { layer = "OVERLAY", atlas = "_UI-Frame-Metal-EdgeBottom", h = 32 },
    LeftEdge   = { layer = "OVERLAY", atlas = "!UI-Frame-Metal-EdgeLeft",   w = 75 },
    RightEdge  = { layer = "OVERLAY", atlas = "!UI-Frame-Metal-EdgeRight",  w = 75 },
  },
}

local function getPiece(container, pieceName)
  local p = container[pieceName]
  if p then return p, true end
  p = container:CreateTexture()
  container[pieceName] = p
  return p, false
end

local function setupCorner(container, piece, setup, pl)
  piece:ClearAllPoints()
  piece:SetPoint(setup.point, container, setup.point, pl.x or 0, pl.y or 0)
end

local function setupEdge(container, piece, setup, pl)
  piece:ClearAllPoints()
  local p1 = getPiece(container, setup.relativePieces[1])
  local p2 = getPiece(container, setup.relativePieces[2])
  piece:SetPoint(setup.point, p1, setup.relativePoint, pl.x or 0, pl.y or 0)
  piece:SetPoint(setup.relativePoint, p2, setup.point, pl.x1 or 0, pl.y1 or 0)
end

-- Corners first so the edges can anchor to them (retail nineSliceSetup order).
local SETUP = {
  { pieceName = "TopLeftCorner",     point = "TOPLEFT",     fn = setupCorner },
  { pieceName = "TopRightCorner",    point = "TOPRIGHT",    fn = setupCorner },
  { pieceName = "BottomLeftCorner",  point = "BOTTOMLEFT",  fn = setupCorner },
  { pieceName = "BottomRightCorner", point = "BOTTOMRIGHT", fn = setupCorner },
  { pieceName = "TopEdge",    point = "TOPLEFT",    relativePoint = "TOPRIGHT",
    relativePieces = { "TopLeftCorner",    "TopRightCorner"    }, fn = setupEdge },
  { pieceName = "BottomEdge", point = "BOTTOMLEFT", relativePoint = "BOTTOMRIGHT",
    relativePieces = { "BottomLeftCorner", "BottomRightCorner" }, fn = setupEdge },
  { pieceName = "LeftEdge",   point = "TOPLEFT",    relativePoint = "BOTTOMLEFT",
    relativePieces = { "TopLeftCorner",    "BottomLeftCorner"  }, fn = setupEdge },
  { pieceName = "RightEdge",  point = "TOPRIGHT",   relativePoint = "BOTTOMRIGHT",
    relativePieces = { "TopRightCorner",   "BottomRightCorner" }, fn = setupEdge },
}

-- Tiling follows the atlas naming convention: `_name` tiles horizontally, `!name` vertically.
function EJ.nineslice.ApplyLayout(container, layoutName)
  local layout = LAYOUTS[layoutName]
  if not layout then return false end
  for _, setup in ipairs(SETUP) do
    local pl = layout[setup.pieceName]
    if pl then
      local piece, existed = getPiece(container, setup.pieceName)
      if not existed then piece:SetDrawLayer(pl.layer or "BORDER", pl.subLevel) end
      setup.fn(container, piece, setup, pl)
      EJ.tex.SetAtlas(piece, pl.atlas, false)
      local prefix = pl.atlas:sub(1, 1)
      piece:SetHorizTile(prefix == "_")
      piece:SetVertTile(prefix == "!")
      if pl.w then piece:SetWidth(pl.w) end
      if pl.h then piece:SetHeight(pl.h) end
      piece:Show()
    end
  end
  return true
end

-- ---------------------------------------------------------------------------------------------
-- Window chrome helpers (Dragonflight skin).
-- ---------------------------------------------------------------------------------------------
EJ.panelchrome = {}

-- Retail PortraitFrameTemplate title text: GameFontNormal, one line, centred at TOP(0,-5) of the
-- frame's TitleContainer.
function EJ.panelchrome.SetTitle(frame, text)
  local tc = frame.TitleContainer
  local fs = (tc and tc.TitleText) or frame.Title
  if not fs then return end
  fs:SetFontObject(GameFontNormal)
  if fs.SetWordWrap then fs:SetWordWrap(false) end
  fs:SetJustifyH("CENTER")
  local anchor = tc or frame
  fs:ClearAllPoints()
  fs:SetPoint("TOP",   anchor, "TOP", 0, -5)
  fs:SetPoint("LEFT",  anchor, "LEFT")
  fs:SetPoint("RIGHT", anchor, "RIGHT")
  if text ~= nil then fs:SetText(text) end
end

-- Retail RedButton-Exit close button, 24x24 at TOPRIGHT(1,0). On 3.3.5a Button:SetXTexture takes
-- a file path and the atlas rect goes onto the texture it hands back. If the art isn't shipped the
-- button keeps the native 3.3.5 X.
function EJ.panelchrome.ModernizeCloseButton(cb)
  if not cb or cb._ejCloseModernized then return end
  cb:SetSize(24, 24)
  cb:ClearAllPoints()
  cb:SetPoint("TOPRIGHT", cb:GetParent(), "TOPRIGHT", 1, 0)
  local function applyState(setter, getter, atlas, blend)
    local entry = EJ.tex.AtlasEntry(atlas)
    local path  = entry and (entry.path or EJ.tex.localFiles[entry.file])
    if type(path) ~= "string" then return false end
    cb[setter](cb, path)
    local t = cb[getter](cb)
    if t then
      t:SetTexCoord(entry.left, entry.right, entry.top, entry.bottom)
      if blend then t:SetBlendMode(blend) end
    end
    return true
  end
  local okN = applyState("SetNormalTexture", "GetNormalTexture", "redbutton-exit-2x")
  applyState("SetPushedTexture",    "GetPushedTexture",    "redbutton-exit-pressed-2x")
  applyState("SetHighlightTexture", "GetHighlightTexture", "redbutton-highlight-2x", "ADD")
  applyState("SetDisabledTexture",  "GetDisabledTexture",  "redbutton-exit-disabled-2x")
  if okN then cb._ejCloseModernized = true end
end

-- Portrait in the metal border's round cutout. 3.3.5a has no mask textures, so the round shape
-- is baked into the portrait art's alpha. ARTWORK sits between the BORDER streaks and the
-- OVERLAY metal corner.
function EJ.panelchrome.PlacePortrait(tex, parent, size, x, y)
  tex:ClearAllPoints()
  tex:SetPoint("TOPLEFT", parent, "TOPLEFT", x, y)
  tex:SetSize(size, size)
  tex:SetDrawLayer("ARTWORK")
end
