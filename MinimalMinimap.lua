-- Position am Kartenrand in Grad: 0 = rechts, 90 = oben, 180 = links, 270 = unten
local WINKEL = {
  verfolgung = 140, -- Lupe
  post       = 165,
  mond       = 58,
  kalender   = 15,  -- der Addon-Zaehler haengt am Kalender und wandert mit
}
local ABSTAND = 6 -- Abstand vom Kartenrand nach aussen

local HOCH_STANDARD = 20 -- so weit rueckt die Karte nach oben; im Spiel aendern mit /mmm <Zahl>

local pending = false

-- Nur durchsichtig statt Hide(): sonst aendert das Spiel die Groesse des Minimap-Rahmens.
local function Unsichtbar(frame)
  if not frame then return end
  frame:SetAlpha(0)
  frame:EnableMouse(false)
end

local function AnDenRand(frame, winkel)
  if not frame then return end
  local rad = math.rad(winkel)
  local radius = Minimap:GetWidth() / 2 + ABSTAND
  local k = Minimap:GetEffectiveScale() / frame:GetEffectiveScale()
  frame:SetIgnoreParentAlpha(true)
  frame:ClearAllPoints()
  frame:SetPoint("CENTER", Minimap, "CENTER", math.cos(rad) * radius * k, math.sin(rad) * radius * k)
  frame:SetFrameLevel(Minimap:GetFrameLevel() + 10)
end

-- Das Spiel setzt die Karte 30 Einheiten unter die Rahmenoberkante (Platz fuer die Leiste).
local function KarteHoch(container)
  if not container then return end
  local hoch = MinimalMinimapDB and MinimalMinimapDB.hoch or HOCH_STANDARD
  container:ClearAllPoints()
  container:SetPoint("TOP", MinimapCluster, "TOP", 10, hoch - 30)
end

local function Anwenden()
  if InCombatLockdown() then
    pending = true
    return
  end
  pending = false
  local c = MinimapCluster
  Unsichtbar(c.ZoneTextButton)
  Unsichtbar(TimeManagerClockButton)
  KarteHoch(c.MinimapContainer)
  AnDenRand(c.DielFrame, WINKEL.mond)
  AnDenRand(c.Tracking, WINKEL.verfolgung)
  AnDenRand(c.IndicatorFrame, WINKEL.post)
  AnDenRand(GameTimeFrame, WINKEL.kalender)
end

local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_LOGIN")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:RegisterEvent("PLAYER_REGEN_ENABLED")
f:RegisterEvent("UI_SCALE_CHANGED")
f:RegisterEvent("DISPLAY_SIZE_CHANGED")
f:SetScript("OnEvent", function(_, event)
  if event == "PLAYER_REGEN_ENABLED" then
    if pending then Anwenden() end
    return
  end
  if event == "PLAYER_LOGIN" then
    -- Das Spiel setzt die Teile bei Aenderungen im Bearbeitungsmodus zurueck.
    for _, name in ipairs({ "SetHeaderUnderneath", "UpdateMinimapConfig", "Layout" }) do
      if type(MinimapCluster[name]) == "function" then
        hooksecurefunc(MinimapCluster, name, Anwenden)
      end
    end
  end
  Anwenden()
end)

SLASH_MINIMALMINIMAP1 = "/mmm"
SlashCmdList.MINIMALMINIMAP = function(text)
  local wert = tonumber(text)
  if wert and wert >= -100 and wert <= 100 then
    MinimalMinimapDB = MinimalMinimapDB or {}
    MinimalMinimapDB.hoch = wert
    Anwenden()
  end
  local jetzt = MinimalMinimapDB and MinimalMinimapDB.hoch or HOCH_STANDARD
  print("MinimalMinimap: Karte um " .. jetzt .. " nach oben. Aendern mit /mmm <Zahl>, groesser = hoeher.")
end
