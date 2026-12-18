-- Remap base Vanilla 1.12 / TBC 2.4.3 map coordinates to CoA WotLK 3.3.5a bounds.
--
-- Mounted in coa\data.xml right after init.lua and BEFORE data_01..46.lua so that:
--   1. Only base db\*.lua / db\*-tbc.lua entries (which use 1.12/2.4.3 map bounds)
--      are converted.
--   2. CoA-specific entries in coa\data_*.lua (already exported in 3.3.5a coords)
--      load afterward and are never double-transformed.
--
-- Verified against CoA client patch-ZZD.MPQ WorldMapArea.dbc & patch-M.MPQ
-- WorldMapOverlay.dbc across all 65 Vanilla/TBC zones: 63 zones have identical
-- bounds (<0.5% diff); only Eastern Plaguelands (139, expanded east for Acherus)
-- and Stormwind City (1519, expanded northwest for Stormwind Harbor) changed.

local REMAP = {
  -- Eastern Plaguelands (139):
  --   1.12/2.4.3: L=-2177.0833, R=-6047.9165 (W=3870.8333), T=3800.0, B=1218.75 (H=2581.25)
  --   CoA 3.3.5a: L=-2287.0,    R=-6318.0    (W=4031.0),    T=3704.0, B=1016.0  (H=2688.0)
  [139] = {
    sx = 3870.8333 / 4031.0,
    bx = (-2287.0 - (-2177.0833)) / 4031.0 * 100.0,
    sy = 2581.25 / 2688.0,
    by = (3704.0 - 3800.0) / 2688.0 * 100.0,
    w = 4031.0,
    h = 2688.0,
  },
  -- Stormwind City (1519):
  --   1.12/2.4.3: W=1344.2694, H=896.36 (verified against CoA static NPCs 466 & 11916)
  --   CoA 3.3.5a: L=1722.0, R=-14.0 (W=1736.0), T=-7995.0, B=-9154.0 (H=1159.0)
  [1519] = {
    sx = 1344.2694 / 1736.0,
    bx = 19.65,
    sy = 896.36 / 1159.0,
    by = 24.44,
    w = 1736.0,
    h = 1159.0,
  },
}

local function round1(v)
  if v < 0.1 then v = 0.1 elseif v > 99.9 then v = 99.9 end
  return math.floor(v * 10 + 0.5) / 10
end

local function remapCoordTable(tbl)
  if type(tbl) ~= "table" then return end
  for _, entry in pairs(tbl) do
    local coords = type(entry) == "table" and entry.coords
    if type(coords) == "table" then
      for i = 1, #coords do
        local c = coords[i]
        local r = c and REMAP[c[3]]
        if r and c[1] and c[2] then
          c[1] = round1(c[1] * r.sx + r.bx)
          c[2] = round1(c[2] * r.sy + r.by)
        end
      end
    end
  end
end

local function remapZoneTable(tbl)
  if type(tbl) ~= "table" then return end
  for _, z in pairs(tbl) do
    local r = type(z) == "table" and REMAP[z[1]]
    if r and z[2] and z[3] and z[4] and z[5] then
      z[2] = math.floor(z[2] * r.sx * 100 + 0.5) / 100
      z[3] = math.floor(z[3] * r.sy * 100 + 0.5) / 100
      z[4] = round1(z[4] * r.sx + r.bx)
      z[5] = round1(z[5] * r.sy + r.by)
    end
  end
end

if pfDB then
  local kinds = { "units", "objects", "areatrigger" }
  for k = 1, #kinds do
    local db = pfDB[kinds[k]]
    if type(db) == "table" then
      remapCoordTable(db["data"])
      remapCoordTable(db["data-tbc"])
    end
  end

  if type(pfDB["zones"]) == "table" then
    remapZoneTable(pfDB["zones"]["data"])
    remapZoneTable(pfDB["zones"]["data-tbc"])
  end

  if type(pfDB["minimap"]) == "table" then
    for zid, r in pairs(REMAP) do
      pfDB["minimap"][zid] = { r.w, r.h }
    end
  end
end
