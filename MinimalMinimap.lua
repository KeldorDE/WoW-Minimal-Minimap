-- Position on the map edge in degrees: 0 = right, 90 = top, 180 = left, 270 = bottom
local ANGLE = {
  tracking = 140, -- magnifying glass
  mail     = 165,
  dayNight = 58,  -- moon/sun dial
  calendar = 15,  -- the addon counter is attached to the calendar and moves with it
}
local EDGE_GAP = 6 -- distance outwards from the map edge

local DEFAULT_OFFSET = 20 -- how far the map moves up; change in game with /mmm <number>

local pending = false

-- Only make it transparent instead of using Hide(): otherwise the game resizes the minimap frame.
local function MakeInvisible(frame)
  if not frame then return end
  frame:SetAlpha(0)
  frame:EnableMouse(false)
end

local function PlaceOnEdge(frame, angle)
  if not frame then return end
  local rad = math.rad(angle)
  local radius = Minimap:GetWidth() / 2 + EDGE_GAP
  local k = Minimap:GetEffectiveScale() / frame:GetEffectiveScale()
  frame:SetIgnoreParentAlpha(true)
  frame:ClearAllPoints()
  frame:SetPoint("CENTER", Minimap, "CENTER", math.cos(rad) * radius * k, math.sin(rad) * radius * k)
  frame:SetFrameLevel(Minimap:GetFrameLevel() + 10)
end

-- The game places the map 30 units below the top of the frame (room for the header).
local function RaiseMap(container)
  if not container then return end
  local offset = MinimalMinimapDB and MinimalMinimapDB.offset or DEFAULT_OFFSET
  container:ClearAllPoints()
  container:SetPoint("TOP", MinimapCluster, "TOP", 10, offset - 30)
end

local function Apply()
  if InCombatLockdown() then
    pending = true
    return
  end
  pending = false
  local c = MinimapCluster
  MakeInvisible(c.ZoneTextButton)
  MakeInvisible(TimeManagerClockButton)
  RaiseMap(c.MinimapContainer)
  PlaceOnEdge(c.DielFrame, ANGLE.dayNight)
  PlaceOnEdge(c.Tracking, ANGLE.tracking)
  PlaceOnEdge(c.IndicatorFrame, ANGLE.mail)
  PlaceOnEdge(GameTimeFrame, ANGLE.calendar)
end

local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_LOGIN")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:RegisterEvent("PLAYER_REGEN_ENABLED")
f:RegisterEvent("UI_SCALE_CHANGED")
f:RegisterEvent("DISPLAY_SIZE_CHANGED")
f:SetScript("OnEvent", function(_, event)
  if event == "PLAYER_REGEN_ENABLED" then
    if pending then Apply() end
    return
  end
  if event == "PLAYER_LOGIN" then
    -- The game resets these parts when something changes in Edit Mode.
    for _, name in ipairs({ "SetHeaderUnderneath", "UpdateMinimapConfig", "Layout" }) do
      if type(MinimapCluster[name]) == "function" then
        hooksecurefunc(MinimapCluster, name, Apply)
      end
    end
  end
  Apply()
end)

SLASH_MINIMALMINIMAP1 = "/mmm"
SlashCmdList.MINIMALMINIMAP = function(text)
  local value = tonumber(text)
  if value and value >= -100 and value <= 100 then
    MinimalMinimapDB = MinimalMinimapDB or {}
    MinimalMinimapDB.offset = value
    Apply()
  end
  local current = MinimalMinimapDB and MinimalMinimapDB.offset or DEFAULT_OFFSET
  print("MinimalMinimap: map moved up by " .. current .. ". Change with /mmm <number>, larger = higher.")
end
