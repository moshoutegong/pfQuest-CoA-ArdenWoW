-- Verified mob/object/item objective-pin links for CoA, Pale Reach, and ArdenWoW curated quests.
-- Non-destructively appends verified entities (all with real map coordinates) into pfDB["quests"]["data"][id]["obj"]
-- so opening the World Map / Minimap highlights exact hunting/objective zones.

local function addObj(qid, units, objects, items)
  local q = pfDB and pfDB["quests"] and pfDB["quests"]["data"] and pfDB["quests"]["data"][qid]
  if not q then return end
  q["obj"] = q["obj"] or {}
  local function appendList(kind, ids)
    if not ids then return end
    q["obj"][kind] = q["obj"][kind] or {}
    local seen = {}
    for _, v in ipairs(q["obj"][kind]) do seen[v] = true end
    for _, id in ipairs(ids) do
      if not seen[id] then
        table.insert(q["obj"][kind], id)
        seen[id] = true
      end
    end
  end
  appendList("U", units)
  appendList("O", objects)
  appendList("I", items)
end

-- === 1. Hillsbrad Foothills & Alterac Mountains (ArdenWoW CoA quests -> verified existing mob spawn points) ===
addObj(1327,   {2351}, nil, nil)                   -- 灰熊精通 -> Gray Bear (75 coords)
addObj(1328,   {2350}, nil, nil)                   -- 苔藓爬行者精通 -> Forest Moss Creeper (69 coords)
addObj(1329,   {2354}, nil, nil)                   -- 灰熊精通 II -> Vicious Gray Bear (53 coords)
addObj(1330,   {2384}, nil, nil)                   -- 山地狮精通 -> Starving Mountain Lion (55 coords)
addObj(1331,   {2385}, nil, nil)                   -- 山地狮精通 II -> Feral Mountain Lion (19 coords)
addObj(1332,   {2349}, nil, nil)                   -- 苔藓爬行者精通 II -> Giant Moss Creeper (174 coords)
addObj(1333,   {2356}, nil, nil)                   -- 灰熊精通 III -> Elder Gray Bear (144 coords)
addObj(1334,   {2348}, nil, nil)                   -- 苔藓爬行者精通 III -> Elder Moss Creeper (30 coords)
addObj(1335,   {2406}, nil, nil)                   -- 山地狮精通 III -> Mountain Lion (56 coords)
addObj(1343,   {2372,2373}, nil, nil)              -- 夺回奈杉德农庄 -> Mudsnout Gnoll + Mudsnout Shaman (20 coords)
addObj(1344,   {2347,2473,2474}, nil, nil)         -- 恐怖野兽 -> Wild Gryphon + Granistad + Kurdros (5 coords)
addObj(255049, {2244,2260,2261}, nil, nil)         -- 危险的道路 -> Syndicate Shadow Mage + Rogue + Watchman (95 coords)
addObj(255123, {2248,2249,2250,2251}, nil, nil)    -- 异域风味 -> Hillsbrad Yetis (152 coords)
addObj(255124, {2351,2350,2384}, nil, nil)         -- 贪食者的暴食 -> Gray Bear + Forest Moss Creeper + Starving Mountain Lion
addObj(255125, {2356,2349,2385}, nil, nil)         -- 吞食者的盛宴 -> Elder Gray Bear + Giant Moss Creeper + Feral Mountain Lion
addObj(255128, {2255}, nil, nil)                   -- 奥特兰克食人魔法师 -> Crushridge Mage (8 coords)
addObj(255140, {2268,2270}, nil, nil)              -- 碧玉矿洞哨兵/守军 -> Hillsbrad Footman + Hillsbrad Sentry (24 coords)
addObj(255141, {2269}, nil, nil)                   -- 碧玉矿洞矿工 -> Hillsbrad Miner (37 coords)

-- Fix 2 untranslated classic Hillsbrad boss names referenced by Q1344
if pfDB and pfDB["units"] and pfDB["units"]["zhCN"] then
  pfDB["units"]["zhCN"][2473] = "格拉尼斯塔德"
  pfDB["units"]["zhCN"][2474] = "库德罗斯"
  if pfDB["units"]["zhCN-tbc"] then
    pfDB["units"]["zhCN-tbc"][2473] = nil
    pfDB["units"]["zhCN-tbc"][2474] = nil
  end
end

-- === 2. Tanaris (ArdenWoW CoA quest -> Gaping Chasm Hazzali insects, 160 coords) ===
addObj(909042, {5441,5450,5451,5452,5453,5454}, nil, nil) -- 沙丘下的污渍 -> Hazzali insects in Gaping Chasm

-- === 3. Pale Reach (Zone 10302, new CoA map -> verified Pale Reach mob/object/item pins) ===
addObj(175199, nil, nil, {560356})                 -- 铁枝矿洞中的阴影 -> Shadowed Ore (via U164029 in Pale Reach)
addObj(175113, {164341}, nil, nil)                 -- 布赖卡格高地哨塔 -> Braicag Ealdir at Braicag Heights
addObj(175126, nil, {2300695}, nil)                -- 影骨深渊 -> Grimoire of Morgwena at Shadowbone Depths
addObj(175190, {164469,164476}, nil, nil)          -- 陶尔格里姆之殇 -> Shadowburn Outrider + Recruit at Thaurgrim's Wound
