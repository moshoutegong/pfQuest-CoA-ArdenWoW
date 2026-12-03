-- CoA v1.5.1+ incremental structural patch for pfQuest (non-destructive).
-- Adds new CoA quests/NPCs/objects/items (including Pale Reach), patches CoA v1.5 quest updates,
-- registers custom CoA zone/minimap mappings, and fills missing dungeon minimap scales.
pfCoA = pfCoA or {}
pfCoA.extra = pfCoA.extra or {}
pfCoA.imported = pfCoA.imported or {}
pfCoA.friendText = pfCoA.friendText or {}
pfCoA.clientMaps = pfCoA.clientMaps or {}
pfCoA.zoneMaps = pfCoA.zoneMaps or {}
pfCoA.containers = pfCoA.containers or {}

local function mergeTable(dst, src)
  for k, v in pairs(src) do dst[k] = v end
end
local function patchQuest(id, patch)
  local base = pfDB["quests"]["data"][id]
  local tbc = pfDB["quests"]["data-tbc"] and pfDB["quests"]["data-tbc"][id]
  if not base and tbc then
    base = {}; mergeTable(base, tbc); pfDB["quests"]["data"][id] = base
  elseif not base then
    base = {}; pfDB["quests"]["data"][id] = base
  end
  mergeTable(base, patch)
  if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][id] = nil end
end
local function patchUnitCoords(id, coords)
  local base = pfDB["units"]["data"][id]
  local tbc = pfDB["units"]["data-tbc"] and pfDB["units"]["data-tbc"][id]
  if not base and tbc then
    base = {}; mergeTable(base, tbc); pfDB["units"]["data"][id] = base
  elseif not base then
    base = {}; pfDB["units"]["data"][id] = base
  end
  base["coords"] = coords
  if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][id] = nil end
end
local function patchObjCoords(id, coords)
  local base = pfDB["objects"]["data"][id]
  local tbc = pfDB["objects"]["data-tbc"] and pfDB["objects"]["data-tbc"][id]
  if not base and tbc then
    base = {}; mergeTable(base, tbc); pfDB["objects"]["data"][id] = base
  elseif not base then
    base = {}; pfDB["objects"]["data"][id] = base
  end
  base["coords"] = coords
  if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][id] = nil end
end
local function patchItemSources(id, u, o, v)
  local base = pfDB["items"]["data"][id]
  local tbc = pfDB["items"]["data-tbc"] and pfDB["items"]["data-tbc"][id]
  if not base and tbc then
    base = {}; mergeTable(base, tbc); pfDB["items"]["data"][id] = base
  elseif not base then
    base = {}; pfDB["items"]["data"][id] = base
  end
  if u then base["U"] = base["U"] or {}; for k,val in pairs(u) do if not base["U"][k] then base["U"][k] = val end end end
  if o then base["O"] = base["O"] or {}; for k,val in pairs(o) do if not base["O"][k] then base["O"][k] = val end end end
  if v then base["V"] = base["V"] or {}; for k,val in pairs(v) do if not base["V"][k] then base["V"][k] = val end end end
  if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][id] = nil end
end

-- Custom CoA zone/map/minimap registrations
pfCoA.clientMaps[2063]=10302; pfCoA.zoneMaps[10302]=2063
pfDB["zones"]["enUS"][10302]="Pale Reach"; pfDB["zones"]["zhCN"][10302]="苍白之境"
pfDB["minimap"][10302]={3631.87,2421.25}
pfCoA.clientMaps[2064]=10292; pfCoA.zoneMaps[10292]=2064
pfDB["zones"]["enUS"][10292]="Druk'Thar"; pfDB["zones"]["zhCN"][10292]="德鲁克萨尔"
pfDB["minimap"][10292]={5097.13,3398.08}
pfCoA.clientMaps[2067]=10306; pfCoA.zoneMaps[10306]=2067
pfDB["zones"]["enUS"][10306]="Dun Kazad"; pfDB["zones"]["zhCN"][10306]="丹卡扎德"
pfDB["minimap"][10306]={801.972,534.64}
-- Missing dungeon/subzone minimap sizes (fill-gaps only)
if not pfDB["minimap"][25] then pfDB["minimap"][25]={712.5,475} end
if not pfDB["minimap"][209] then pfDB["minimap"][209]={4200,2799} end
if not pfDB["minimap"][257] then pfDB["minimap"][257]={480,320} end
if not pfDB["minimap"][258] then pfDB["minimap"][258]={279.6,186.4} end
if not pfDB["minimap"][262] then pfDB["minimap"][262]={230.01,153.34} end
if not pfDB["minimap"][365] then pfDB["minimap"][365]={266,177.33} end
if not pfDB["minimap"][371] then pfDB["minimap"][371]={258,172} end
if not pfDB["minimap"][491] then pfDB["minimap"][491]={737,491} end
if not pfDB["minimap"][717] then pfDB["minimap"][717]={375,251} end
if not pfDB["minimap"][718] then pfDB["minimap"][718]={570,380} end
if not pfDB["minimap"][719] then pfDB["minimap"][719]={1084,839} end
if not pfDB["minimap"][721] then pfDB["minimap"][721]={1221,786} end
if not pfDB["minimap"][722] then pfDB["minimap"][722]={709,473} end
if not pfDB["minimap"][796] then pfDB["minimap"][796]={204.99,136.67} end
if not pfDB["minimap"][1176] then pfDB["minimap"][1176]={1384,923} end
if not pfDB["minimap"][1196] then pfDB["minimap"][1196]={6550,4366} end
if not pfDB["minimap"][1337] then pfDB["minimap"][1337]={562.5,375} end
if not pfDB["minimap"][1581] then pfDB["minimap"][1581]={499.26,332.83} end
if not pfDB["minimap"][1583] then pfDB["minimap"][1583]={887,593} end
if not pfDB["minimap"][1584] then pfDB["minimap"][1584]={1507,1241} end
if not pfDB["minimap"][1977] then pfDB["minimap"][1977]={2121,1414} end
if not pfDB["minimap"][2017] then pfDB["minimap"][2017]={3400,2267} end
if not pfDB["minimap"][2057] then pfDB["minimap"][2057]={1799,1200} end
if not pfDB["minimap"][2100] then pfDB["minimap"][2100]={600,400} end
if not pfDB["minimap"][2159] then pfDB["minimap"][2159]={483,322} end
if not pfDB["minimap"][2366] then pfDB["minimap"][2366]={1088,725} end
if not pfDB["minimap"][2367] then pfDB["minimap"][2367]={2331,1555} end
if not pfDB["minimap"][2437] then pfDB["minimap"][2437]={739,493} end
if not pfDB["minimap"][2557] then pfDB["minimap"][2557]={1975,1332} end
if not pfDB["minimap"][2677] then pfDB["minimap"][2677]={3399,2267} end
if not pfDB["minimap"][2717] then pfDB["minimap"][2717]={1265,843} end
if not pfDB["minimap"][3428] then pfDB["minimap"][3428]={939,653} end
if not pfDB["minimap"][3429] then pfDB["minimap"][3429]={2513,1675} end
if not pfDB["minimap"][3446] then pfDB["minimap"][3446]={252.5099,168.34} end
if not pfDB["minimap"][3457] then pfDB["minimap"][3457]={836,687} end
if not pfDB["minimap"][3458] then pfDB["minimap"][3458]={1857,1237} end
if not pfDB["minimap"][3562] then pfDB["minimap"][3562]={694,463} end
if not pfDB["minimap"][3569] then pfDB["minimap"][3569]={375,250} end
if not pfDB["minimap"][3606] then pfDB["minimap"][3606]={2500,1666} end
if not pfDB["minimap"][3607] then pfDB["minimap"][3607]={1576,1050} end
if not pfDB["minimap"][3713] then pfDB["minimap"][3713]={1004,669} end
if not pfDB["minimap"][3714] then pfDB["minimap"][3714]={1064,709} end
if not pfDB["minimap"][3715] then pfDB["minimap"][3715]={877,585} end
if not pfDB["minimap"][3716] then pfDB["minimap"][3716]={895,597} end
if not pfDB["minimap"][3717] then pfDB["minimap"][3717]={890,594} end
if not pfDB["minimap"][3789] then pfDB["minimap"][3789]={841,561} end
if not pfDB["minimap"][3790] then pfDB["minimap"][3790]={930,565} end
if not pfDB["minimap"][3791] then pfDB["minimap"][3791]={704,469} end
if not pfDB["minimap"][3792] then pfDB["minimap"][3792]={823,549} end
if not pfDB["minimap"][3805] then pfDB["minimap"][3805]={1269,845} end
if not pfDB["minimap"][3836] then pfDB["minimap"][3836]={557,370} end
if not pfDB["minimap"][3845] then pfDB["minimap"][3845]={1576,1050} end
if not pfDB["minimap"][3847] then pfDB["minimap"][3847]={758,505} end
if not pfDB["minimap"][3848] then pfDB["minimap"][3848]={724,650} end
if not pfDB["minimap"][3849] then pfDB["minimap"][3849]={676,514} end
if not pfDB["minimap"][3923] then pfDB["minimap"][3923]={525,351} end
if not pfDB["minimap"][3959] then pfDB["minimap"][3959]={784,522} end
if not pfDB["minimap"][4075] then pfDB["minimap"][4075]={906,604} end
if not pfDB["minimap"][4100] then pfDB["minimap"][4100]={1825,1216} end
if not pfDB["minimap"][4131] then pfDB["minimap"][4131]={530,354} end
if not pfDB["minimap"][4196] then pfDB["minimap"][4196]={627,419} end
if not pfDB["minimap"][4228] then pfDB["minimap"][4228]={2599,1734} end
if not pfDB["minimap"][4264] then pfDB["minimap"][4264]={3399,2266} end
if not pfDB["minimap"][4277] then pfDB["minimap"][4277]={1072,714} end
if not pfDB["minimap"][4416] then pfDB["minimap"][4416]={913,581} end
if not pfDB["minimap"][4494] then pfDB["minimap"][4494]={973,647} end
if not pfDB["minimap"][4926] then pfDB["minimap"][4926]={2599.99,1733.33} end
if not pfDB["minimap"][4999] then pfDB["minimap"][4999]={2078,1384} end
if not pfDB["minimap"][5004] then pfDB["minimap"][5004]={2078,1384} end
if not pfDB["minimap"][5005] then pfDB["minimap"][5005]={2078,1384} end
if not pfDB["minimap"][5006] then pfDB["minimap"][5006]={2078,1384} end
if not pfDB["minimap"][5031] then pfDB["minimap"][5031]={1214,810} end
if not pfDB["minimap"][5034] then pfDB["minimap"][5034]={6193.75,4129.13} end
if not pfDB["minimap"][6051] then pfDB["minimap"][6051]={839.583,560.41} end
if not pfDB["minimap"][7107] then pfDB["minimap"][7107]={2167,1446} end
if not pfDB["minimap"][10007] then pfDB["minimap"][10007]={4000.002,2666.67} end
if not pfDB["minimap"][10023] then pfDB["minimap"][10023]={900,600} end
if not pfDB["minimap"][10034] then pfDB["minimap"][10034]={1146,765} end
if not pfDB["minimap"][10043] then pfDB["minimap"][10043]={1756,1171} end
if not pfDB["minimap"][10078] then pfDB["minimap"][10078]={3697.956,2468.938} end
if not pfDB["minimap"][10081] then pfDB["minimap"][10081]={845.08,563.69} end
if not pfDB["minimap"][10104] then pfDB["minimap"][10104]={462.81,311.07} end
if not pfDB["minimap"][10113] then pfDB["minimap"][10113]={1107.51,738.33} end
if not pfDB["minimap"][10114] then pfDB["minimap"][10114]={255,170} end
if not pfDB["minimap"][10115] then pfDB["minimap"][10115]={760.03,506.69} end
if not pfDB["minimap"][10116] then pfDB["minimap"][10116]={560.03,373.35} end
if not pfDB["minimap"][10117] then pfDB["minimap"][10117]={475,316.67} end
if not pfDB["minimap"][10118] then pfDB["minimap"][10118]={220,146.67} end
if not pfDB["minimap"][10119] then pfDB["minimap"][10119]={374.01,249.34} end
if not pfDB["minimap"][10120] then pfDB["minimap"][10120]={330,220} end
if not pfDB["minimap"][10121] then pfDB["minimap"][10121]={505.5,337} end
if not pfDB["minimap"][10123] then pfDB["minimap"][10123]={270,180} end
if not pfDB["minimap"][10124] then pfDB["minimap"][10124]={240,160} end
if not pfDB["minimap"][10125] then pfDB["minimap"][10125]={255,170} end
if not pfDB["minimap"][10126] then pfDB["minimap"][10126]={323.25,215.5} end
if not pfDB["minimap"][10127] then pfDB["minimap"][10127]={300,200} end
if not pfDB["minimap"][10128] then pfDB["minimap"][10128]={350.01,233.33} end
if not pfDB["minimap"][10129] then pfDB["minimap"][10129]={741,494} end
if not pfDB["minimap"][10130] then pfDB["minimap"][10130]={279,186} end
if not pfDB["minimap"][10131] then pfDB["minimap"][10131]={750,500} end
if not pfDB["minimap"][10132] then pfDB["minimap"][10132]={885,590} end
if not pfDB["minimap"][10133] then pfDB["minimap"][10133]={380.01,253.34} end
if not pfDB["minimap"][10134] then pfDB["minimap"][10134]={382.5,255} end
if not pfDB["minimap"][10135] then pfDB["minimap"][10135]={450,300} end
if not pfDB["minimap"][10136] then pfDB["minimap"][10136]={262.5,175} end
if not pfDB["minimap"][10137] then pfDB["minimap"][10137]={277,184.66} end
if not pfDB["minimap"][10138] then pfDB["minimap"][10138]={968.75,645.84} end
if not pfDB["minimap"][10139] then pfDB["minimap"][10139]={964.583,643.75} end
if not pfDB["minimap"][10140] then pfDB["minimap"][10140]={1089.59,727.08} end
if not pfDB["minimap"][10141] then pfDB["minimap"][10141]={1600,1066.63} end
if not pfDB["minimap"][10142] then pfDB["minimap"][10142]={1818.7,1212.5} end
if not pfDB["minimap"][10143] then pfDB["minimap"][10143]={1450.004,966.6} end
if not pfDB["minimap"][10144] then pfDB["minimap"][10144]={1350,900} end
if not pfDB["minimap"][10145] then pfDB["minimap"][10145]={1306,870.67} end
if not pfDB["minimap"][10146] then pfDB["minimap"][10146]={1799.88,1200.04} end
if not pfDB["minimap"][11220] then pfDB["minimap"][11220]={1736,1159} end
if not pfDB["minimap"][11221] then pfDB["minimap"][11221]={1403,935} end
if not pfDB["minimap"][11430] then pfDB["minimap"][11430]={500.01,333.43} end

-- New CoA quests (structural data)
patchQuest(176,{["start"]={["O"]={68,156561}}})
pfDB["quests"]["data"][1227]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=20,["min"]=20,["start"]={["O"]={402000,402001,422000,1804480}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1227]=nil end
pfCoA.imported[1227]=true; pfCoA.friendText[1227]=true
pfCoA.extra[1227]={[24]=1}
pfDB["quests"]["data"][1228]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=60,["min"]=60,["start"]={["O"]={402000,402001,422000,1804480}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1228]=nil end
pfCoA.imported[1228]=true; pfCoA.friendText[1228]=true
pfCoA.extra[1228]={[24]=1}
pfDB["quests"]["data"][1229]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=60,["min"]=60,["start"]={["O"]={402000,402001,422000,1804480}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1229]=nil end
pfCoA.imported[1229]=true; pfCoA.friendText[1229]=true
pfCoA.extra[1229]={[24]=1}
pfDB["quests"]["data"][1230]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=60,["min"]=60,["start"]={["O"]={402000,402001,422000,1804480}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1230]=nil end
pfCoA.imported[1230]=true; pfCoA.friendText[1230]=true
pfCoA.extra[1230]={[24]=1}
pfDB["quests"]["data"][1231]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=60,["min"]=60,["start"]={["O"]={402000,402001,422000,1804480}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1231]=nil end
pfCoA.imported[1231]=true; pfCoA.friendText[1231]=true
pfCoA.extra[1231]={[24]=1}
pfDB["quests"]["data"][1232]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=60,["min"]=60,["start"]={["O"]={402000,402001,422000,1804480}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1232]=nil end
pfCoA.imported[1232]=true; pfCoA.friendText[1232]=true
pfCoA.extra[1232]={[24]=1}
pfDB["quests"]["data"][1233]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=60,["min"]=60,["start"]={["O"]={402000,402001,422000,1804480}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1233]=nil end
pfCoA.imported[1233]=true; pfCoA.friendText[1233]=true
pfCoA.extra[1233]={[24]=1}
pfDB["quests"]["data"][1234]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=60,["min"]=60,["start"]={["O"]={402000,402001,422000,1804480}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1234]=nil end
pfCoA.imported[1234]=true; pfCoA.friendText[1234]=true
pfCoA.extra[1234]={[24]=1}
patchQuest(7791,{["lvl"]=60})
patchQuest(7792,{["lvl"]=60})
patchQuest(7793,{["lvl"]=60})
patchQuest(7794,{["lvl"]=60})
patchQuest(7795,{["lvl"]=60})
patchQuest(7796,{["lvl"]=60})
patchQuest(7798,{["lvl"]=60})
patchQuest(7799,{["lvl"]=60})
patchQuest(7800,{["lvl"]=60})
patchQuest(7801,{["lvl"]=60})
patchQuest(7802,{["lvl"]=60})
patchQuest(7803,{["lvl"]=60})
patchQuest(7804,{["lvl"]=60})
patchQuest(7805,{["lvl"]=60})
patchQuest(7806,{["lvl"]=60})
patchQuest(7807,{["lvl"]=60})
patchQuest(7808,{["lvl"]=60})
patchQuest(7809,{["lvl"]=60})
patchQuest(7811,{["lvl"]=60})
patchQuest(7812,{["lvl"]=60})
patchQuest(7813,{["lvl"]=60})
patchQuest(7814,{["lvl"]=60})
patchQuest(7817,{["lvl"]=60})
patchQuest(7818,{["lvl"]=60})
patchQuest(7819,{["lvl"]=60})
patchQuest(7820,{["lvl"]=60})
patchQuest(7821,{["lvl"]=60})
patchQuest(7822,{["lvl"]=60})
patchQuest(7823,{["lvl"]=60})
patchQuest(7824,{["lvl"]=60})
patchQuest(7825,{["lvl"]=60})
patchQuest(7826,{["lvl"]=60})
patchQuest(7827,{["lvl"]=60})
patchQuest(7831,{["lvl"]=60})
patchQuest(7832,{["lvl"]=60})
patchQuest(7833,{["lvl"]=60})
patchQuest(7834,{["lvl"]=60})
patchQuest(7835,{["lvl"]=60})
patchQuest(7836,{["lvl"]=60})
patchQuest(7837,{["lvl"]=60})
patchQuest(10352,{["lvl"]=60})
patchQuest(10354,{["lvl"]=60})
patchQuest(10356,{["lvl"]=60})
patchQuest(10357,{["lvl"]=60})
patchQuest(10358,{["lvl"]=60})
patchQuest(10359,{["lvl"]=60})
patchQuest(10360,{["lvl"]=60})
patchQuest(10361,{["lvl"]=60})
patchQuest(10362,{["lvl"]=60})
patchQuest(10363,{["lvl"]=60})
pfDB["quests"]["data"][17839]={["end"]={["U"]={9916113}},["lvl"]=60,["min"]=58,["race"]=1101,["start"]={["U"]={9916113}},["obj"]={["I"]={1009302,1009303,1009304}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][17839]=nil end
pfCoA.imported[17839]=true; pfCoA.friendText[17839]=true
pfDB["quests"]["data"][17844]={["end"]={["U"]={9916114}},["lvl"]=60,["min"]=58,["race"]=690,["start"]={["U"]={9916114}},["obj"]={["I"]={1009302,1009303,1009304}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][17844]=nil end
pfCoA.imported[17844]=true; pfCoA.friendText[17844]=true
pfDB["quests"]["data"][175000]={["end"]={["U"]={164001}},["lvl"]=18,["min"]=18,["start"]={["U"]={164000,164910,164911}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175000]=nil end
pfCoA.imported[175000]=true; pfCoA.friendText[175000]=true
pfCoA.extra[175000]={[22]=175001}
pfDB["quests"]["data"][175001]={["end"]={["U"]={164001}},["lvl"]=18,["min"]=18,["race"]=1101,["start"]={["U"]={164001}},["obj"]={["U"]={164001}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175001]=nil end
pfCoA.imported[175001]=true; pfCoA.friendText[175001]=true
pfDB["quests"]["data"][175002]={["end"]={["U"]={164210}},["lvl"]=18,["min"]=18,["race"]=1101,["pre"]={175001},["start"]={["U"]={164001}},["obj"]={["I"]={559850}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175002]=nil end
pfCoA.imported[175002]=true; pfCoA.friendText[175002]=true
pfDB["quests"]["data"][175003]={["end"]={["U"]={164210}},["lvl"]=18,["min"]=18,["race"]=1101,["pre"]={175002},["start"]={["U"]={164210}},["obj"]={["I"]={559851}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175003]=nil end
pfCoA.imported[175003]=true; pfCoA.friendText[175003]=true
pfDB["quests"]["data"][175004]={["end"]={["O"]={2300631}},["lvl"]=18,["min"]=18,["race"]=1101,["pre"]={175003},["start"]={["U"]={164210}},["obj"]={["U"]={164501}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175004]=nil end
pfCoA.imported[175004]=true; pfCoA.friendText[175004]=true
pfDB["quests"]["data"][175005]={["end"]={["U"]={164002}},["lvl"]=18,["min"]=18,["pre"]={175004},["start"]={["O"]={2300631}},["obj"]={["I"]={559852},["U"]={164004}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175005]=nil end
pfCoA.imported[175005]=true; pfCoA.friendText[175005]=true
pfDB["quests"]["data"][175006]={["end"]={["U"]={164005}},["lvl"]=18,["min"]=18,["pre"]={175005},["start"]={["U"]={164002}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175006]=nil end
pfCoA.imported[175006]=true; pfCoA.friendText[175006]=true
pfDB["quests"]["data"][175007]={["end"]={["U"]={164006}},["lvl"]=18,["min"]=18,["race"]=1101,["pre"]={175006},["start"]={["U"]={164005}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175007]=nil end
pfCoA.imported[175007]=true; pfCoA.friendText[175007]=true
pfDB["quests"]["data"][175008]={["end"]={["U"]={164008}},["lvl"]=18,["min"]=18,["start"]={["U"]={164007}},["obj"]={["I"]={559853}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175008]=nil end
pfCoA.imported[175008]=true; pfCoA.friendText[175008]=true
pfDB["quests"]["data"][175009]={["end"]={["U"]={164010}},["lvl"]=18,["min"]=18,["start"]={["U"]={164006}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175009]=nil end
pfCoA.imported[175009]=true; pfCoA.friendText[175009]=true
pfDB["quests"]["data"][175010]={["end"]={["U"]={164011}},["lvl"]=20,["min"]=20,["start"]={["U"]={164006}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175010]=nil end
pfCoA.imported[175010]=true; pfCoA.friendText[175010]=true
pfDB["quests"]["data"][175011]={["end"]={["U"]={164013}},["lvl"]=19,["min"]=19,["start"]={["U"]={164006}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175011]=nil end
pfCoA.imported[175011]=true; pfCoA.friendText[175011]=true
pfCoA.extra[175011]={[22]=175042}
pfDB["quests"]["data"][175012]={["end"]={["U"]={164196}},["lvl"]=19,["min"]=19,["start"]={["U"]={164014}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175012]=nil end
pfCoA.imported[175012]=true; pfCoA.friendText[175012]=true
pfDB["quests"]["data"][175013]={["end"]={["U"]={164196}},["lvl"]=19,["min"]=19,["race"]=1101,["pre"]={175012},["start"]={["U"]={164196}},["obj"]={["U"]={164197,164198,164199,164200,164201,164202,164203,164204}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175013]=nil end
pfCoA.imported[175013]=true; pfCoA.friendText[175013]=true
pfDB["quests"]["data"][175014]={["end"]={["U"]={164205}},["lvl"]=20,["min"]=19,["race"]=1101,["pre"]={175012},["start"]={["U"]={164196}},["obj"]={["U"]={164503}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175014]=nil end
pfCoA.imported[175014]=true; pfCoA.friendText[175014]=true
pfDB["quests"]["data"][175015]={["end"]={["U"]={164196}},["lvl"]=19,["min"]=19,["race"]=1101,["pre"]={175014},["start"]={["U"]={164205}},["obj"]={["U"]={164206}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175015]=nil end
pfCoA.imported[175015]=true; pfCoA.friendText[175015]=true
pfDB["quests"]["data"][175016]={["end"]={["U"]={164208}},["lvl"]=20,["min"]=19,["start"]={["I"]={559854}},["obj"]={["I"]={559854},["O"]={2300633}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175016]=nil end
pfCoA.imported[175016]=true; pfCoA.friendText[175016]=true
pfDB["quests"]["data"][175017]={["end"]={["U"]={164196}},["lvl"]=20,["min"]=19,["race"]=1101,["pre"]={175014},["start"]={["U"]={164205}},["obj"]={["U"]={164207}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175017]=nil end
pfCoA.imported[175017]=true; pfCoA.friendText[175017]=true
pfDB["quests"]["data"][175018]={["end"]={["U"]={164015}},["lvl"]=18,["min"]=18,["race"]=1101,["start"]={["U"]={164015}},["obj"]={["I"]={559855}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175018]=nil end
pfCoA.imported[175018]=true; pfCoA.friendText[175018]=true
pfDB["quests"]["data"][175019]={["end"]={["U"]={164017}},["lvl"]=18,["min"]=18,["race"]=1101,["start"]={["U"]={164017}},["obj"]={["U"]={164020,164021}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175019]=nil end
pfCoA.imported[175019]=true; pfCoA.friendText[175019]=true
pfDB["quests"]["data"][175020]={["end"]={["U"]={164022}},["lvl"]=18,["min"]=18,["race"]=1101,["start"]={["U"]={164022}},["obj"]={["U"]={164023,164024}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175020]=nil end
pfCoA.imported[175020]=true; pfCoA.friendText[175020]=true
pfDB["quests"]["data"][175021]={["end"]={["U"]={164025}},["lvl"]=18,["min"]=18,["race"]=1101,["start"]={["U"]={164025}},["obj"]={["I"]={559856}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175021]=nil end
pfCoA.imported[175021]=true; pfCoA.friendText[175021]=true
pfDB["quests"]["data"][175022]={["end"]={["U"]={164220}},["lvl"]=18,["min"]=18,["race"]=1101,["start"]={["U"]={164026}},["obj"]={["I"]={559858},["U"]={164505}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175022]=nil end
pfCoA.imported[175022]=true; pfCoA.friendText[175022]=true
pfDB["quests"]["data"][175023]={["end"]={["U"]={164221}},["lvl"]=18,["min"]=18,["start"]={["U"]={164010}},["obj"]={["U"]={164029,164506}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175023]=nil end
pfCoA.imported[175023]=true; pfCoA.friendText[175023]=true
pfDB["quests"]["data"][175024]={["end"]={["U"]={164032}},["lvl"]=18,["min"]=18,["pre"]={175023},["start"]={["U"]={164221}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175024]=nil end
pfCoA.imported[175024]=true; pfCoA.friendText[175024]=true
pfDB["quests"]["data"][175025]={["end"]={["U"]={164032}},["lvl"]=18,["min"]=18,["pre"]={175024},["start"]={["U"]={164032}},["obj"]={["I"]={559859}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175025]=nil end
pfCoA.imported[175025]=true; pfCoA.friendText[175025]=true
pfDB["quests"]["data"][175026]={["end"]={["U"]={164032}},["lvl"]=18,["min"]=18,["pre"]={175025},["start"]={["U"]={164032}},["obj"]={["I"]={559860},["U"]={164507}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175026]=nil end
pfCoA.imported[175026]=true; pfCoA.friendText[175026]=true
pfDB["quests"]["data"][175027]={["end"]={["U"]={164278}},["lvl"]=18,["min"]=18,["pre"]={175026},["start"]={["U"]={164032}},["obj"]={["U"]={164508}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175027]=nil end
pfCoA.imported[175027]=true; pfCoA.friendText[175027]=true
pfDB["quests"]["data"][175028]={["end"]={["U"]={164035}},["lvl"]=18,["min"]=18,["race"]=1101,["start"]={["U"]={164034}},["obj"]={["I"]={559861}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175028]=nil end
pfCoA.imported[175028]=true; pfCoA.friendText[175028]=true
pfDB["quests"]["data"][175029]={["end"]={["U"]={164034}},["lvl"]=18,["min"]=18,["race"]=1101,["pre"]={175028},["start"]={["U"]={164035}},["obj"]={["I"]={559862}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175029]=nil end
pfCoA.imported[175029]=true; pfCoA.friendText[175029]=true
pfDB["quests"]["data"][175030]={["end"]={["U"]={164034}},["lvl"]=18,["min"]=18,["race"]=1101,["pre"]={175029},["start"]={["U"]={164034}},["obj"]={["I"]={559863,559864,559865}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175030]=nil end
pfCoA.imported[175030]=true; pfCoA.friendText[175030]=true
pfDB["quests"]["data"][175031]={["end"]={["U"]={164034}},["lvl"]=18,["min"]=18,["race"]=1101,["pre"]={175030},["start"]={["U"]={164034}},["obj"]={["U"]={164509}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175031]=nil end
pfCoA.imported[175031]=true; pfCoA.friendText[175031]=true
pfDB["quests"]["data"][175032]={["end"]={["U"]={164037}},["lvl"]=18,["min"]=18,["race"]=1101,["start"]={["U"]={164037}},["obj"]={["I"]={559870}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175032]=nil end
pfCoA.imported[175032]=true; pfCoA.friendText[175032]=true
pfDB["quests"]["data"][175033]={["end"]={["U"]={164224}},["lvl"]=30,["min"]=18,["race"]=1101,["pre"]={175032},["start"]={["U"]={164037}},["obj"]={["I"]={559870,559871}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175033]=nil end
pfCoA.imported[175033]=true; pfCoA.friendText[175033]=true
pfDB["quests"]["data"][175034]={["end"]={["U"]={164038}},["lvl"]=19,["min"]=18,["race"]=1101,["start"]={["U"]={164038}},["obj"]={["I"]={559872}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175034]=nil end
pfCoA.imported[175034]=true; pfCoA.friendText[175034]=true
pfDB["quests"]["data"][175035]={["end"]={["U"]={164050}},["lvl"]=19,["min"]=19,["race"]=1101,["start"]={["U"]={164044}},["obj"]={["U"]={164511}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175035]=nil end
pfCoA.imported[175035]=true; pfCoA.friendText[175035]=true
pfDB["quests"]["data"][175036]={["end"]={["U"]={164047}},["lvl"]=20,["min"]=19,["pre"]={175035},["start"]={["U"]={164050}},["obj"]={["U"]={164225,164513}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175036]=nil end
pfCoA.imported[175036]=true; pfCoA.friendText[175036]=true
pfDB["quests"]["data"][175037]={["end"]={["U"]={164047}},["lvl"]=20,["min"]=19,["race"]=1101,["pre"]={175036},["start"]={["U"]={164047}},["obj"]={["U"]={164226,164227,164228,164229,164230,164231,164232,164233}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175037]=nil end
pfCoA.imported[175037]=true; pfCoA.friendText[175037]=true
pfDB["quests"]["data"][175038]={["end"]={["U"]={164050}},["lvl"]=19,["min"]=19,["pre"]={175037},["start"]={["U"]={9920211}},["obj"]={["I"]={559873}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175038]=nil end
pfCoA.imported[175038]=true; pfCoA.friendText[175038]=true
pfDB["quests"]["data"][175039]={["end"]={["U"]={164045}},["lvl"]=20,["min"]=19,["race"]=1101,["pre"]={175035},["start"]={["U"]={164045}},["obj"]={["I"]={559874},["O"]={2300656}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175039]=nil end
pfCoA.imported[175039]=true; pfCoA.friendText[175039]=true
pfDB["quests"]["data"][175040]={["end"]={["U"]={164044}},["lvl"]=20,["min"]=19,["race"]=1101,["pre"]={175039},["start"]={["U"]={164045}},["obj"]={["I"]={559875}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175040]=nil end
pfCoA.imported[175040]=true; pfCoA.friendText[175040]=true
pfDB["quests"]["data"][175041]={["end"]={["U"]={164044}},["lvl"]=19,["min"]=19,["race"]=1101,["pre"]={175040},["start"]={["U"]={164044}},["obj"]={["O"]={2300657}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175041]=nil end
pfCoA.imported[175041]=true; pfCoA.friendText[175041]=true
pfDB["quests"]["data"][175042]={["end"]={["U"]={164013}},["lvl"]=19,["min"]=19,["race"]=1101,["start"]={["U"]={164013}},["obj"]={["U"]={164051,164052}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175042]=nil end
pfCoA.imported[175042]=true; pfCoA.friendText[175042]=true
pfDB["quests"]["data"][175043]={["end"]={["U"]={164374}},["lvl"]=19,["min"]=19,["start"]={["O"]={2300689}},["obj"]={["O"]={2300659}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175043]=nil end
pfCoA.imported[175043]=true; pfCoA.friendText[175043]=true
pfDB["quests"]["data"][175044]={["end"]={["U"]={164593}},["lvl"]=19,["min"]=19,["pre"]={175043},["start"]={["U"]={164374}},["obj"]={["U"]={164593}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175044]=nil end
pfCoA.imported[175044]=true; pfCoA.friendText[175044]=true
pfDB["quests"]["data"][175045]={["end"]={["U"]={164597}},["lvl"]=19,["min"]=19,["pre"]={175044},["start"]={["U"]={164593}},["obj"]={["U"]={164032,164593,164594}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175045]=nil end
pfCoA.imported[175045]=true; pfCoA.friendText[175045]=true
pfDB["quests"]["data"][175046]={["end"]={["U"]={164040}},["lvl"]=18,["min"]=18,["race"]=1101,["start"]={["U"]={164040}},["obj"]={["I"]={559877}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175046]=nil end
pfCoA.imported[175046]=true; pfCoA.friendText[175046]=true
pfDB["quests"]["data"][175047]={["end"]={["U"]={164042}},["lvl"]=18,["min"]=18,["start"]={["U"]={164042}},["obj"]={["U"]={164043}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175047]=nil end
pfCoA.imported[175047]=true; pfCoA.friendText[175047]=true
pfDB["quests"]["data"][175048]={["end"]={["U"]={164372}},["lvl"]=21,["min"]=19,["start"]={["U"]={164372}},["obj"]={["O"]={2300660},["U"]={164373}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175048]=nil end
pfCoA.imported[175048]=true; pfCoA.friendText[175048]=true
pfDB["quests"]["data"][175049]={["end"]={["U"]={164054}},["lvl"]=19,["min"]=19,["start"]={["U"]={164054}},["obj"]={["I"]={559878},["U"]={164055}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175049]=nil end
pfCoA.imported[175049]=true; pfCoA.friendText[175049]=true
pfDB["quests"]["data"][175050]={["end"]={["U"]={164057}},["lvl"]=20,["min"]=19,["race"]=1101,["start"]={["U"]={164057}},["obj"]={["I"]={559879}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175050]=nil end
pfCoA.imported[175050]=true; pfCoA.friendText[175050]=true
pfDB["quests"]["data"][175051]={["end"]={["U"]={164060}},["lvl"]=20,["min"]=19,["pre"]={175010},["start"]={["U"]={164011}},["obj"]={["U"]={164061}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175051]=nil end
pfCoA.imported[175051]=true; pfCoA.friendText[175051]=true
pfDB["quests"]["data"][175052]={["end"]={["U"]={164060}},["lvl"]=19,["min"]=19,["race"]=1101,["pre"]={175051},["start"]={["U"]={164060}},["obj"]={["U"]={164062,164063}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175052]=nil end
pfCoA.imported[175052]=true; pfCoA.friendText[175052]=true
pfDB["quests"]["data"][175053]={["end"]={["U"]={164060}},["lvl"]=19,["min"]=19,["race"]=1101,["pre"]={175051},["start"]={["U"]={164060}},["obj"]={["I"]={559880},["U"]={164064}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175053]=nil end
pfCoA.imported[175053]=true; pfCoA.friendText[175053]=true
pfDB["quests"]["data"][175054]={["end"]={["U"]={164060}},["lvl"]=19,["min"]=19,["race"]=1101,["start"]={["U"]={164065}},["obj"]={["I"]={559881}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175054]=nil end
pfCoA.imported[175054]=true; pfCoA.friendText[175054]=true
pfDB["quests"]["data"][175055]={["end"]={["U"]={164067}},["lvl"]=19,["min"]=19,["race"]=1101,["pre"]={175054},["start"]={["U"]={164060}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175055]=nil end
pfCoA.imported[175055]=true; pfCoA.friendText[175055]=true
pfDB["quests"]["data"][175056]={["end"]={["U"]={164067}},["lvl"]=19,["min"]=19,["race"]=1101,["pre"]={175055},["start"]={["U"]={164067}},["obj"]={["U"]={164068,9920210}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175056]=nil end
pfCoA.imported[175056]=true; pfCoA.friendText[175056]=true
pfDB["quests"]["data"][175057]={["end"]={["U"]={164070}},["lvl"]=22,["min"]=19,["race"]=1101,["pre"]={175056},["start"]={["U"]={164070}},["obj"]={["U"]={164071}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175057]=nil end
pfCoA.imported[175057]=true; pfCoA.friendText[175057]=true
pfDB["quests"]["data"][175058]={["end"]={["U"]={164070}},["lvl"]=19,["min"]=19,["race"]=1101,["pre"]={175056},["start"]={["U"]={164070}},["obj"]={["I"]={559883,559884,559885}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175058]=nil end
pfCoA.imported[175058]=true; pfCoA.friendText[175058]=true
pfDB["quests"]["data"][175059]={["end"]={["U"]={164006}},["lvl"]=19,["min"]=19,["race"]=1101,["pre"]={175057},["start"]={["U"]={164070}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175059]=nil end
pfCoA.imported[175059]=true; pfCoA.friendText[175059]=true
pfDB["quests"]["data"][175060]={["end"]={["U"]={164060}},["lvl"]=19,["min"]=19,["start"]={["U"]={164082}},["obj"]={["I"]={559886},["U"]={164072}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175060]=nil end
pfCoA.imported[175060]=true; pfCoA.friendText[175060]=true
pfDB["quests"]["data"][175061]={["end"]={["U"]={164006}},["lvl"]=21,["min"]=20,["start"]={["O"]={2300716}},["obj"]={["I"]={559887},["U"]={164074,164515}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175061]=nil end
pfCoA.imported[175061]=true; pfCoA.friendText[175061]=true
pfDB["quests"]["data"][175062]={["end"]={["U"]={164324}},["lvl"]=21,["min"]=20,["start"]={["I"]={559888}},["obj"]={["I"]={559888},["U"]={164081}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175062]=nil end
pfCoA.imported[175062]=true; pfCoA.friendText[175062]=true
pfDB["quests"]["data"][175063]={["end"]={["U"]={164006}},["lvl"]=21,["min"]=20,["start"]={["O"]={2300716}},["obj"]={["I"]={559889},["U"]={164076,164516}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175063]=nil end
pfCoA.imported[175063]=true; pfCoA.friendText[175063]=true
pfDB["quests"]["data"][175064]={["end"]={["U"]={164079}},["lvl"]=18,["min"]=18,["race"]=1101,["start"]={["U"]={164079}},["obj"]={["I"]={559890}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175064]=nil end
pfCoA.imported[175064]=true; pfCoA.friendText[175064]=true
pfDB["quests"]["data"][175065]={["end"]={["U"]={164079}},["lvl"]=18,["min"]=18,["race"]=1101,["pre"]={175064},["start"]={["U"]={164079}},["obj"]={["I"]={559891,559953},["O"]={2300669}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175065]=nil end
pfCoA.imported[175065]=true; pfCoA.friendText[175065]=true
pfDB["quests"]["data"][175066]={["end"]={["U"]={164079}},["lvl"]=18,["min"]=18,["race"]=1101,["pre"]={175065},["start"]={["U"]={164079}},["obj"]={["U"]={164079}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175066]=nil end
pfCoA.imported[175066]=true; pfCoA.friendText[175066]=true
pfDB["quests"]["data"][175067]={["end"]={["U"]={164236}},["lvl"]=21,["min"]=21,["race"]=1101,["start"]={["U"]={164235}},["obj"]={["I"]={559892}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175067]=nil end
pfCoA.imported[175067]=true; pfCoA.friendText[175067]=true
pfDB["quests"]["data"][175068]={["end"]={["U"]={164236}},["lvl"]=22,["min"]=21,["race"]=1101,["pre"]={175067},["start"]={["U"]={164236}},["obj"]={["U"]={164154,164155}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175068]=nil end
pfCoA.imported[175068]=true; pfCoA.friendText[175068]=true
pfDB["quests"]["data"][175069]={["end"]={["U"]={164236}},["lvl"]=21,["min"]=21,["race"]=1101,["pre"]={175067},["start"]={["U"]={164236}},["obj"]={["U"]={164519}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175069]=nil end
pfCoA.imported[175069]=true; pfCoA.friendText[175069]=true
pfDB["quests"]["data"][175070]={["end"]={["U"]={164236}},["lvl"]=22,["min"]=21,["race"]=1101,["pre"]={175068},["start"]={["U"]={164236}},["obj"]={["U"]={164237}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175070]=nil end
pfCoA.imported[175070]=true; pfCoA.friendText[175070]=true
pfDB["quests"]["data"][175071]={["end"]={["U"]={164236}},["lvl"]=21,["min"]=21,["race"]=1101,["pre"]={175068},["start"]={["U"]={164236}},["obj"]={["U"]={164520}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175071]=nil end
pfCoA.imported[175071]=true; pfCoA.friendText[175071]=true
pfDB["quests"]["data"][175072]={["end"]={["U"]={164238}},["lvl"]=21,["min"]=21,["race"]=1101,["pre"]={175070},["start"]={["U"]={164236}},["obj"]={["U"]={164238}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175072]=nil end
pfCoA.imported[175072]=true; pfCoA.friendText[175072]=true
pfDB["quests"]["data"][175073]={["end"]={["U"]={164241}},["lvl"]=21,["min"]=21,["start"]={["U"]={164174}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175073]=nil end
pfCoA.imported[175073]=true; pfCoA.friendText[175073]=true
pfDB["quests"]["data"][175074]={["end"]={["U"]={164241}},["lvl"]=22,["min"]=21,["race"]=1101,["start"]={["U"]={164241}},["obj"]={["I"]={559893,559954}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175074]=nil end
pfCoA.imported[175074]=true; pfCoA.friendText[175074]=true
pfDB["quests"]["data"][175075]={["end"]={["U"]={164241}},["lvl"]=21,["min"]=21,["race"]=1101,["start"]={["U"]={164241}},["obj"]={["I"]={559894}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175075]=nil end
pfCoA.imported[175075]=true; pfCoA.friendText[175075]=true
pfDB["quests"]["data"][175076]={["end"]={["U"]={164242}},["lvl"]=22,["min"]=21,["race"]=1101,["start"]={["U"]={164242}},["obj"]={["I"]={559895,559955}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175076]=nil end
pfCoA.imported[175076]=true; pfCoA.friendText[175076]=true
pfDB["quests"]["data"][175077]={["end"]={["U"]={164242}},["lvl"]=21,["min"]=21,["race"]=1101,["pre"]={175076},["start"]={["U"]={164242}},["obj"]={["U"]={164160,164161}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175077]=nil end
pfCoA.imported[175077]=true; pfCoA.friendText[175077]=true
pfDB["quests"]["data"][175078]={["end"]={["U"]={164243}},["lvl"]=21,["min"]=21,["race"]=1101,["start"]={["U"]={164238}},["obj"]={["U"]={164521}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175078]=nil end
pfCoA.imported[175078]=true; pfCoA.friendText[175078]=true
pfDB["quests"]["data"][175079]={["end"]={["U"]={164165}},["lvl"]=21,["min"]=21,["race"]=1101,["pre"]={175078},["start"]={["U"]={164243}},["obj"]={["U"]={164247,164253}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175079]=nil end
pfCoA.imported[175079]=true; pfCoA.friendText[175079]=true
pfDB["quests"]["data"][175080]={["end"]={["U"]={164165}},["lvl"]=21,["min"]=21,["race"]=1101,["pre"]={175078},["start"]={["U"]={164243}},["obj"]={["I"]={559896},["O"]={2300684}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175080]=nil end
pfCoA.imported[175080]=true; pfCoA.friendText[175080]=true
pfDB["quests"]["data"][175081]={["end"]={["U"]={164248}},["lvl"]=21,["min"]=21,["race"]=1101,["start"]={["U"]={164165}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175081]=nil end
pfCoA.imported[175081]=true; pfCoA.friendText[175081]=true
pfDB["quests"]["data"][175082]={["end"]={["U"]={164248}},["lvl"]=21,["min"]=21,["race"]=1101,["pre"]={175081},["start"]={["U"]={164248}},["obj"]={["I"]={559897}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175082]=nil end
pfCoA.imported[175082]=true; pfCoA.friendText[175082]=true
pfDB["quests"]["data"][175083]={["end"]={["U"]={164252}},["lvl"]=21,["min"]=21,["race"]=1101,["pre"]={175082},["start"]={["U"]={164248}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175083]=nil end
pfCoA.imported[175083]=true; pfCoA.friendText[175083]=true
pfDB["quests"]["data"][175084]={["end"]={["U"]={164165}},["lvl"]=21,["min"]=21,["race"]=1101,["pre"]={175083},["start"]={["U"]={164252}},["obj"]={["I"]={559925},["U"]={164263}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175084]=nil end
pfCoA.imported[175084]=true; pfCoA.friendText[175084]=true
pfDB["quests"]["data"][175085]={["end"]={["U"]={164165}},["lvl"]=21,["min"]=21,["race"]=1101,["start"]={["U"]={164165}},["obj"]={["U"]={164254}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175085]=nil end
pfCoA.imported[175085]=true; pfCoA.friendText[175085]=true
pfDB["quests"]["data"][175086]={["end"]={["U"]={164262}},["lvl"]=21,["min"]=21,["race"]=1101,["start"]={["U"]={164165}},["obj"]={["U"]={164262}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175086]=nil end
pfCoA.imported[175086]=true; pfCoA.friendText[175086]=true
pfDB["quests"]["data"][175087]={["end"]={["U"]={164268}},["lvl"]=24,["min"]=21,["race"]=1101,["pre"]={175086},["start"]={["U"]={164262}},["obj"]={["U"]={164264,164265,164266}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175087]=nil end
pfCoA.imported[175087]=true; pfCoA.friendText[175087]=true
pfDB["quests"]["data"][175088]={["end"]={["U"]={164268}},["lvl"]=24,["min"]=21,["race"]=1101,["pre"]={175086},["start"]={["U"]={164262}},["obj"]={["I"]={559926},["U"]={164267}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175088]=nil end
pfCoA.imported[175088]=true; pfCoA.friendText[175088]=true
pfDB["quests"]["data"][175089]={["end"]={["U"]={164268}},["lvl"]=24,["min"]=21,["race"]=1101,["pre"]={175088},["start"]={["U"]={164268}},["obj"]={["U"]={164269,164270}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175089]=nil end
pfCoA.imported[175089]=true; pfCoA.friendText[175089]=true
pfDB["quests"]["data"][175090]={["end"]={["U"]={164165}},["lvl"]=21,["min"]=21,["race"]=1101,["pre"]={175089},["start"]={["U"]={164268}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175090]=nil end
pfCoA.imported[175090]=true; pfCoA.friendText[175090]=true
pfDB["quests"]["data"][175091]={["end"]={["U"]={164273}},["lvl"]=23,["min"]=21,["race"]=1101,["start"]={["U"]={164276}},["obj"]={["U"]={164273}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175091]=nil end
pfCoA.imported[175091]=true; pfCoA.friendText[175091]=true
pfDB["quests"]["data"][175092]={["end"]={["U"]={164273}},["lvl"]=23,["min"]=21,["race"]=1101,["pre"]={175091},["start"]={["U"]={164273}},["obj"]={["I"]={559956}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175092]=nil end
pfCoA.imported[175092]=true; pfCoA.friendText[175092]=true
pfDB["quests"]["data"][175093]={["end"]={["U"]={1274}},["lvl"]=23,["min"]=21,["race"]=1101,["pre"]={175092},["start"]={["U"]={164273}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175093]=nil end
pfCoA.imported[175093]=true; pfCoA.friendText[175093]=true
pfDB["quests"]["data"][175094]={["end"]={["U"]={164305}},["lvl"]=28,["min"]=28,["race"]=1101,["start"]={["U"]={164304}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175094]=nil end
pfCoA.imported[175094]=true; pfCoA.friendText[175094]=true
pfDB["quests"]["data"][175095]={["end"]={["U"]={164305}},["lvl"]=28,["min"]=28,["race"]=1101,["pre"]={175094},["start"]={["U"]={164305}},["obj"]={["I"]={559903}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175095]=nil end
pfCoA.imported[175095]=true; pfCoA.friendText[175095]=true
pfDB["quests"]["data"][175096]={["end"]={["U"]={164302}},["lvl"]=28,["min"]=28,["start"]={["U"]={164278}},["obj"]={["I"]={559904},["U"]={445304}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175096]=nil end
pfCoA.imported[175096]=true; pfCoA.friendText[175096]=true
pfDB["quests"]["data"][175097]={["end"]={["U"]={164302}},["lvl"]=28,["min"]=28,["pre"]={175096},["start"]={["U"]={164302}},["obj"]={["O"]={2300687},["U"]={164308}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175097]=nil end
pfCoA.imported[175097]=true; pfCoA.friendText[175097]=true
pfDB["quests"]["data"][175098]={["end"]={["U"]={164302}},["lvl"]=28,["min"]=28,["pre"]={175096},["start"]={["U"]={164302}},["obj"]={["I"]={559905},["U"]={164322}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175098]=nil end
pfCoA.imported[175098]=true; pfCoA.friendText[175098]=true
pfDB["quests"]["data"][175099]={["end"]={["U"]={164278}},["lvl"]=28,["min"]=28,["pre"]={175097},["start"]={["U"]={164302}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175099]=nil end
pfCoA.imported[175099]=true; pfCoA.friendText[175099]=true
pfDB["quests"]["data"][175100]={["end"]={["U"]={164309}},["lvl"]=28,["min"]=28,["pre"]={175099},["start"]={["U"]={164278}},["obj"]={["U"]={164524}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175100]=nil end
pfCoA.imported[175100]=true; pfCoA.friendText[175100]=true
pfDB["quests"]["data"][175101]={["end"]={["U"]={164309}},["lvl"]=28,["min"]=28,["pre"]={175100},["start"]={["U"]={164309}},["obj"]={["U"]={164310,164312}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175101]=nil end
pfCoA.imported[175101]=true; pfCoA.friendText[175101]=true
pfDB["quests"]["data"][175102]={["end"]={["U"]={164278}},["lvl"]=28,["min"]=28,["pre"]={175100},["start"]={["U"]={164309}},["obj"]={["U"]={164314}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175102]=nil end
pfCoA.imported[175102]=true; pfCoA.friendText[175102]=true
pfDB["quests"]["data"][175103]={["end"]={["U"]={164221}},["lvl"]=28,["min"]=28,["pre"]={175102},["start"]={["U"]={164278}},["obj"]={["I"]={559906}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175103]=nil end
pfCoA.imported[175103]=true; pfCoA.friendText[175103]=true
pfDB["quests"]["data"][175104]={["end"]={["U"]={164315}},["lvl"]=28,["min"]=28,["race"]=1101,["start"]={["U"]={164315}},["obj"]={["I"]={559907}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175104]=nil end
pfCoA.imported[175104]=true; pfCoA.friendText[175104]=true
pfDB["quests"]["data"][175105]={["end"]={["U"]={164315}},["lvl"]=28,["min"]=28,["race"]=1101,["pre"]={175104},["start"]={["U"]={164315}},["obj"]={["U"]={164318}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175105]=nil end
pfCoA.imported[175105]=true; pfCoA.friendText[175105]=true
pfDB["quests"]["data"][175106]={["end"]={["U"]={164316}},["lvl"]=28,["min"]=28,["start"]={["U"]={164316}},["obj"]={["U"]={164317}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175106]=nil end
pfCoA.imported[175106]=true; pfCoA.friendText[175106]=true
pfDB["quests"]["data"][175107]={["end"]={["U"]={164012}},["lvl"]=27,["min"]=27,["pre"]={175059},["start"]={["U"]={164006}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175107]=nil end
pfCoA.imported[175107]=true; pfCoA.friendText[175107]=true
pfDB["quests"]["data"][175108]={["end"]={["U"]={164327}},["lvl"]=27,["min"]=27,["pre"]={175107},["start"]={["U"]={164012}},["obj"]={["U"]={164525}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175108]=nil end
pfCoA.imported[175108]=true; pfCoA.friendText[175108]=true
pfDB["quests"]["data"][175109]={["end"]={["U"]={164327}},["lvl"]=27,["min"]=27,["pre"]={175107},["start"]={["U"]={164012}},["obj"]={["U"]={164328}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175109]=nil end
pfCoA.imported[175109]=true; pfCoA.friendText[175109]=true
pfDB["quests"]["data"][175110]={["end"]={["U"]={164012}},["lvl"]=27,["min"]=27,["pre"]={175109},["start"]={["U"]={164327}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175110]=nil end
pfCoA.imported[175110]=true; pfCoA.friendText[175110]=true
pfDB["quests"]["data"][175111]={["end"]={["U"]={164339}},["lvl"]=28,["min"]=27,["pre"]={175110},["start"]={["U"]={164012}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175111]=nil end
pfCoA.imported[175111]=true; pfCoA.friendText[175111]=true
pfDB["quests"]["data"][175112]={["end"]={["U"]={164339}},["lvl"]=28,["min"]=27,["pre"]={175111},["start"]={["U"]={164339}},["obj"]={["U"]={164341}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175112]=nil end
pfCoA.imported[175112]=true; pfCoA.friendText[175112]=true
pfDB["quests"]["data"][175113]={["end"]={["U"]={164339}},["lvl"]=27,["min"]=27,["pre"]={175111},["start"]={["U"]={164339}},["obj"]={["I"]={559909},["U"]={164526}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175113]=nil end
pfCoA.imported[175113]=true; pfCoA.friendText[175113]=true
pfDB["quests"]["data"][175114]={["end"]={["U"]={164339}},["lvl"]=27,["min"]=27,["pre"]={175111},["start"]={["U"]={164339}},["obj"]={["U"]={164342}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175114]=nil end
pfCoA.imported[175114]=true; pfCoA.friendText[175114]=true
pfDB["quests"]["data"][175115]={["end"]={["U"]={164340}},["lvl"]=27,["min"]=27,["pre"]={175111},["start"]={["U"]={164340}},["obj"]={["I"]={559910}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175115]=nil end
pfCoA.imported[175115]=true; pfCoA.friendText[175115]=true
pfDB["quests"]["data"][175116]={["end"]={["U"]={164340}},["lvl"]=27,["min"]=27,["pre"]={175111},["start"]={["U"]={164340}},["obj"]={["U"]={164344}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175116]=nil end
pfCoA.imported[175116]=true; pfCoA.friendText[175116]=true
pfDB["quests"]["data"][175117]={["end"]={["U"]={164355}},["lvl"]=28,["min"]=27,["start"]={["U"]={164340}},["obj"]={["I"]={559911},["U"]={164345,164347,164511,164530}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175117]=nil end
pfCoA.imported[175117]=true; pfCoA.friendText[175117]=true
pfDB["quests"]["data"][175118]={["end"]={["U"]={164355}},["lvl"]=27,["min"]=27,["pre"]={175117},["start"]={["U"]={164355}},["obj"]={["U"]={164355}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175118]=nil end
pfCoA.imported[175118]=true; pfCoA.friendText[175118]=true
pfDB["quests"]["data"][175119]={["end"]={["U"]={164355}},["lvl"]=29,["min"]=27,["pre"]={175118},["start"]={["U"]={164355}},["obj"]={["U"]={164356}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175119]=nil end
pfCoA.imported[175119]=true; pfCoA.friendText[175119]=true
pfDB["quests"]["data"][175120]={["end"]={["U"]={164355}},["lvl"]=27,["min"]=27,["pre"]={175118},["start"]={["U"]={164355}},["obj"]={["I"]={559914},["O"]={2300693}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175120]=nil end
pfCoA.imported[175120]=true; pfCoA.friendText[175120]=true
pfDB["quests"]["data"][175121]={["end"]={["U"]={164357}},["lvl"]=29,["min"]=27,["pre"]={175120},["start"]={["U"]={164355}},["obj"]={["I"]={559915}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175121]=nil end
pfCoA.imported[175121]=true; pfCoA.friendText[175121]=true
pfDB["quests"]["data"][175122]={["end"]={["U"]={164005}},["lvl"]=27,["min"]=27,["pre"]={175121},["start"]={["U"]={164357}},["obj"]={["I"]={559916}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175122]=nil end
pfCoA.imported[175122]=true; pfCoA.friendText[175122]=true
pfDB["quests"]["data"][175123]={["end"]={["U"]={164005}},["lvl"]=27,["min"]=27,["race"]=1101,["pre"]={175122},["start"]={["U"]={164005}},["obj"]={["U"]={164005}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175123]=nil end
pfCoA.imported[175123]=true; pfCoA.friendText[175123]=true
pfDB["quests"]["data"][175124]={["end"]={["U"]={164355}},["lvl"]=29,["min"]=27,["race"]=1101,["pre"]={175123},["start"]={["U"]={164005}},["obj"]={["I"]={559917}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175124]=nil end
pfCoA.imported[175124]=true; pfCoA.friendText[175124]=true
pfDB["quests"]["data"][175125]={["end"]={["U"]={164355}},["lvl"]=29,["min"]=27,["pre"]={175124},["start"]={["U"]={164355}},["obj"]={["I"]={559918,559919}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175125]=nil end
pfCoA.imported[175125]=true; pfCoA.friendText[175125]=true
pfDB["quests"]["data"][175126]={["end"]={["U"]={164355}},["lvl"]=27,["min"]=27,["start"]={["U"]={164355}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175126]=nil end
pfCoA.imported[175126]=true; pfCoA.friendText[175126]=true
pfDB["quests"]["data"][175127]={["end"]={["U"]={164359}},["lvl"]=28,["min"]=25,["pre"]={175109},["start"]={["U"]={164327}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175127]=nil end
pfCoA.imported[175127]=true; pfCoA.friendText[175127]=true
pfDB["quests"]["data"][175128]={["end"]={["U"]={164012}},["lvl"]=25,["min"]=25,["race"]=1101,["pre"]={175127},["start"]={["U"]={164359}},["obj"]={["U"]={164361}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175128]=nil end
pfCoA.imported[175128]=true; pfCoA.friendText[175128]=true
pfDB["quests"]["data"][175129]={["end"]={["U"]={164012}},["lvl"]=28,["min"]=25,["race"]=1101,["pre"]={175127},["start"]={["U"]={164359}},["obj"]={["U"]={164429,164430}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175129]=nil end
pfCoA.imported[175129]=true; pfCoA.friendText[175129]=true
pfDB["quests"]["data"][175130]={["end"]={["U"]={164324}},["lvl"]=25,["min"]=25,["start"]={["I"]={559920}},["obj"]={["I"]={559920}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175130]=nil end
pfCoA.imported[175130]=true; pfCoA.friendText[175130]=true
pfDB["quests"]["data"][175131]={["end"]={["O"]={2302011}},["lvl"]=23,["min"]=22,["start"]={["U"]={164376}},["obj"]={["U"]={164377,164511,165502}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175131]=nil end
pfCoA.imported[175131]=true; pfCoA.friendText[175131]=true
pfDB["quests"]["data"][175132]={["end"]={["U"]={164379}},["lvl"]=22,["min"]=22,["pre"]={175131},["start"]={["O"]={2302011}},["obj"]={["U"]={164380}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175132]=nil end
pfCoA.imported[175132]=true; pfCoA.friendText[175132]=true
pfDB["quests"]["data"][175133]={["end"]={["U"]={164379}},["lvl"]=22,["min"]=22,["pre"]={175132},["start"]={["U"]={164379}},["obj"]={["I"]={559921},["U"]={164420,165503}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175133]=nil end
pfCoA.imported[175133]=true; pfCoA.friendText[175133]=true
pfDB["quests"]["data"][175134]={["end"]={["U"]={164379}},["lvl"]=22,["min"]=22,["pre"]={175133},["start"]={["U"]={164379}},["obj"]={["U"]={164380,164382}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175134]=nil end
pfCoA.imported[175134]=true; pfCoA.friendText[175134]=true
pfDB["quests"]["data"][175135]={["end"]={["U"]={164389}},["lvl"]=22,["min"]=22,["pre"]={175134},["start"]={["U"]={164379}},["obj"]={["U"]={164389}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175135]=nil end
pfCoA.imported[175135]=true; pfCoA.friendText[175135]=true
pfDB["quests"]["data"][175136]={["end"]={["U"]={164391}},["lvl"]=22,["min"]=22,["pre"]={175135},["start"]={["U"]={164389}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175136]=nil end
pfCoA.imported[175136]=true; pfCoA.friendText[175136]=true
pfDB["quests"]["data"][175137]={["end"]={["U"]={164392}},["lvl"]=22,["min"]=22,["pre"]={175136},["start"]={["U"]={164391}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175137]=nil end
pfCoA.imported[175137]=true; pfCoA.friendText[175137]=true
pfDB["quests"]["data"][175138]={["end"]={["U"]={164393}},["lvl"]=24,["min"]=22,["start"]={["U"]={164392}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175138]=nil end
pfCoA.imported[175138]=true; pfCoA.friendText[175138]=true
pfDB["quests"]["data"][175139]={["end"]={["U"]={164393}},["lvl"]=22,["min"]=22,["race"]=1101,["pre"]={175138},["start"]={["U"]={164393}},["obj"]={["O"]={2300699},["U"]={164394}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175139]=nil end
pfCoA.imported[175139]=true; pfCoA.friendText[175139]=true
pfDB["quests"]["data"][175140]={["end"]={["U"]={164396}},["lvl"]=22,["min"]=22,["race"]=1101,["pre"]={175139},["start"]={["U"]={164393}},["obj"]={["U"]={164396}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175140]=nil end
pfCoA.imported[175140]=true; pfCoA.friendText[175140]=true
pfDB["quests"]["data"][175141]={["end"]={["U"]={164396}},["lvl"]=22,["min"]=22,["pre"]={175140},["start"]={["U"]={164396}},["obj"]={["U"]={164398}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175141]=nil end
pfCoA.imported[175141]=true; pfCoA.friendText[175141]=true
pfDB["quests"]["data"][175142]={["end"]={["U"]={164396}},["lvl"]=24,["min"]=22,["pre"]={175140},["start"]={["U"]={164396}},["obj"]={["I"]={559924}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175142]=nil end
pfCoA.imported[175142]=true; pfCoA.friendText[175142]=true
pfDB["quests"]["data"][175143]={["end"]={["U"]={164396}},["lvl"]=22,["min"]=22,["pre"]={175140},["start"]={["U"]={164396}},["obj"]={["U"]={164399}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175143]=nil end
pfCoA.imported[175143]=true; pfCoA.friendText[175143]=true
pfDB["quests"]["data"][175144]={["end"]={["U"]={164393}},["lvl"]=22,["min"]=22,["start"]={["U"]={164396}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175144]=nil end
pfCoA.imported[175144]=true; pfCoA.friendText[175144]=true
pfDB["quests"]["data"][175145]={["end"]={["U"]={164392}},["lvl"]=24,["min"]=22,["race"]=1101,["pre"]={175144},["start"]={["U"]={164393}},["obj"]={["U"]={164392}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175145]=nil end
pfCoA.imported[175145]=true; pfCoA.friendText[175145]=true
pfDB["quests"]["data"][175146]={["end"]={["U"]={164433}},["lvl"]=23,["min"]=23,["start"]={["U"]={164392}},["obj"]={["U"]={164433}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175146]=nil end
pfCoA.imported[175146]=true; pfCoA.friendText[175146]=true
pfDB["quests"]["data"][175147]={["end"]={["U"]={164433}},["lvl"]=26,["min"]=23,["race"]=1101,["pre"]={175146},["start"]={["U"]={164433}},["obj"]={["U"]={164438}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175147]=nil end
pfCoA.imported[175147]=true; pfCoA.friendText[175147]=true
pfDB["quests"]["data"][175148]={["end"]={["U"]={164436}},["lvl"]=26,["min"]=23,["race"]=1101,["pre"]={175146},["start"]={["U"]={164436}},["obj"]={["I"]={559927}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175148]=nil end
pfCoA.imported[175148]=true; pfCoA.friendText[175148]=true
pfDB["quests"]["data"][175149]={["end"]={["U"]={164442}},["lvl"]=26,["min"]=23,["race"]=1101,["pre"]={175147},["start"]={["U"]={164433}},["obj"]={["I"]={559928}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175149]=nil end
pfCoA.imported[175149]=true; pfCoA.friendText[175149]=true
pfDB["quests"]["data"][175150]={["end"]={["U"]={164442}},["lvl"]=23,["min"]=23,["pre"]={175149},["start"]={["U"]={164442}},["obj"]={["O"]={2300709}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175150]=nil end
pfCoA.imported[175150]=true; pfCoA.friendText[175150]=true
pfDB["quests"]["data"][175151]={["end"]={["U"]={164442}},["lvl"]=23,["min"]=23,["pre"]={175149},["start"]={["U"]={164442}},["obj"]={["U"]={164443}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175151]=nil end
pfCoA.imported[175151]=true; pfCoA.friendText[175151]=true
pfDB["quests"]["data"][175152]={["end"]={["U"]={164448}},["lvl"]=23,["min"]=23,["start"]={["U"]={164442}},["obj"]={["U"]={164447,164449}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175152]=nil end
pfCoA.imported[175152]=true; pfCoA.friendText[175152]=true
pfDB["quests"]["data"][175153]={["end"]={["U"]={164450}},["lvl"]=23,["min"]=23,["pre"]={175152},["start"]={["U"]={164448}},["obj"]={["I"]={559929},["O"]={2300717,2300718},["U"]={164450}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175153]=nil end
pfCoA.imported[175153]=true; pfCoA.friendText[175153]=true
pfDB["quests"]["data"][175154]={["end"]={["U"]={164806}},["lvl"]=23,["min"]=23,["pre"]={175153},["start"]={["U"]={164450}},["obj"]={["U"]={164599,164806,164916}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175154]=nil end
pfCoA.imported[175154]=true; pfCoA.friendText[175154]=true
pfDB["quests"]["data"][175155]={["end"]={["U"]={164806}},["lvl"]=23,["min"]=23,["pre"]={175154},["start"]={["U"]={164806}},["obj"]={["U"]={164806}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175155]=nil end
pfCoA.imported[175155]=true; pfCoA.friendText[175155]=true
pfDB["quests"]["data"][175156]={["end"]={["U"]={164392}},["lvl"]=23,["min"]=23,["pre"]={175155},["start"]={["U"]={164806}},["obj"]={["U"]={164392}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175156]=nil end
pfCoA.imported[175156]=true; pfCoA.friendText[175156]=true
pfDB["quests"]["data"][175157]={["end"]={["U"]={164421}},["lvl"]=21,["min"]=21,["start"]={["U"]={164421}},["obj"]={["U"]={164431}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175157]=nil end
pfCoA.imported[175157]=true; pfCoA.friendText[175157]=true
pfCoA.extra[175157]={[16]={175158}}
pfDB["quests"]["data"][175158]={["end"]={["U"]={164422}},["lvl"]=21,["min"]=21,["start"]={["U"]={164422}},["obj"]={["U"]={164431}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175158]=nil end
pfCoA.imported[175158]=true; pfCoA.friendText[175158]=true
pfCoA.extra[175158]={[16]={175157}}
pfDB["quests"]["data"][175159]={["end"]={["U"]={164421}},["lvl"]=21,["min"]=21,["start"]={["U"]={164421}},["obj"]={["U"]={164432}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175159]=nil end
pfCoA.imported[175159]=true; pfCoA.friendText[175159]=true
pfCoA.extra[175159]={[16]={175160}}
pfDB["quests"]["data"][175160]={["end"]={["U"]={164422}},["lvl"]=21,["min"]=21,["start"]={["U"]={164422}},["obj"]={["U"]={164432}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175160]=nil end
pfCoA.imported[175160]=true; pfCoA.friendText[175160]=true
pfCoA.extra[175160]={[16]={175159}}
pfDB["quests"]["data"][175161]={["end"]={["U"]={164404}},["lvl"]=21,["min"]=21,["start"]={["U"]={164404}},["obj"]={["I"]={559932,568525}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175161]=nil end
pfCoA.imported[175161]=true; pfCoA.friendText[175161]=true
pfDB["quests"]["data"][175162]={["end"]={["U"]={164393}},["lvl"]=25,["min"]=21,["start"]={["U"]={164423}},["obj"]={["U"]={165513}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175162]=nil end
pfCoA.imported[175162]=true; pfCoA.friendText[175162]=true
pfDB["quests"]["data"][175163]={["end"]={["U"]={164393}},["lvl"]=21,["min"]=21,["race"]=1101,["pre"]={175162},["start"]={["U"]={164393}},["obj"]={["I"]={559942,559943}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175163]=nil end
pfCoA.imported[175163]=true; pfCoA.friendText[175163]=true
pfDB["quests"]["data"][175164]={["end"]={["U"]={164165}},["lvl"]=21,["min"]=21,["race"]=1101,["pre"]={175163},["start"]={["U"]={164393}},["obj"]={["U"]={164165}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175164]=nil end
pfCoA.imported[175164]=true; pfCoA.friendText[175164]=true
pfDB["quests"]["data"][175165]={["end"]={["U"]={164464}},["lvl"]=21,["min"]=21,["start"]={["U"]={164464}},["obj"]={["I"]={559944}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175165]=nil end
pfCoA.imported[175165]=true; pfCoA.friendText[175165]=true
pfDB["quests"]["data"][175166]={["end"]={["U"]={164453}},["lvl"]=22,["min"]=22,["start"]={["U"]={164392}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175166]=nil end
pfCoA.imported[175166]=true; pfCoA.friendText[175166]=true
pfDB["quests"]["data"][175167]={["end"]={["U"]={164453}},["lvl"]=25,["min"]=22,["pre"]={175166},["start"]={["U"]={164453}},["obj"]={["U"]={164454,164455,164533,164534}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175167]=nil end
pfCoA.imported[175167]=true; pfCoA.friendText[175167]=true
pfDB["quests"]["data"][175168]={["end"]={["U"]={164454}},["lvl"]=22,["min"]=22,["pre"]={175167},["start"]={["U"]={164454}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175168]=nil end
pfCoA.imported[175168]=true; pfCoA.friendText[175168]=true
pfCoA.extra[175168]={[16]={175169}}
pfDB["quests"]["data"][175169]={["end"]={["U"]={164455}},["lvl"]=25,["min"]=22,["pre"]={175167},["start"]={["U"]={164455}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175169]=nil end
pfCoA.imported[175169]=true; pfCoA.friendText[175169]=true
pfCoA.extra[175169]={[16]={175168}}
pfDB["quests"]["data"][175170]={["end"]={["U"]={164454}},["lvl"]=22,["min"]=22,["pre"]={175168},["start"]={["U"]={164454}},["obj"]={["O"]={2300710,2300711}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175170]=nil end
pfCoA.imported[175170]=true; pfCoA.friendText[175170]=true
pfDB["quests"]["data"][175171]={["end"]={["U"]={164455}},["lvl"]=22,["min"]=22,["pre"]={175169},["start"]={["U"]={164455}},["obj"]={["O"]={2300712,2300713}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175171]=nil end
pfCoA.imported[175171]=true; pfCoA.friendText[175171]=true
pfDB["quests"]["data"][175172]={["end"]={["U"]={164454}},["lvl"]=22,["min"]=22,["pre"]={175170},["start"]={["U"]={164454}},["obj"]={["U"]={164459}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175172]=nil end
pfCoA.imported[175172]=true; pfCoA.friendText[175172]=true
pfDB["quests"]["data"][175173]={["end"]={["U"]={164455}},["lvl"]=25,["min"]=22,["pre"]={175171},["start"]={["U"]={164455}},["obj"]={["U"]={164459}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175173]=nil end
pfCoA.imported[175173]=true; pfCoA.friendText[175173]=true
pfDB["quests"]["data"][175174]={["end"]={["U"]={164460}},["lvl"]=22,["min"]=22,["pre"]={175172},["start"]={["U"]={164454}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175174]=nil end
pfCoA.imported[175174]=true; pfCoA.friendText[175174]=true
pfDB["quests"]["data"][175175]={["end"]={["U"]={164460}},["lvl"]=22,["min"]=22,["pre"]={175173},["start"]={["U"]={164455}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175175]=nil end
pfCoA.imported[175175]=true; pfCoA.friendText[175175]=true
pfDB["quests"]["data"][175176]={["end"]={["U"]={164460}},["lvl"]=25,["min"]=22,["start"]={["U"]={164460}},["obj"]={["U"]={164461}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175176]=nil end
pfCoA.imported[175176]=true; pfCoA.friendText[175176]=true
pfDB["quests"]["data"][175177]={["end"]={["U"]={164462}},["lvl"]=25,["min"]=22,["pre"]={175176},["start"]={["U"]={164460}},["obj"]={["I"]={559930}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175177]=nil end
pfCoA.imported[175177]=true; pfCoA.friendText[175177]=true
pfDB["quests"]["data"][175178]={["end"]={["U"]={164453}},["lvl"]=22,["min"]=22,["pre"]={175177},["start"]={["U"]={164462}},["obj"]={["I"]={559931}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175178]=nil end
pfCoA.imported[175178]=true; pfCoA.friendText[175178]=true
pfDB["quests"]["data"][175179]={["end"]={["U"]={164454}},["lvl"]=22,["min"]=22,["pre"]={175178},["start"]={["U"]={164453}},["obj"]={["U"]={164454}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175179]=nil end
pfCoA.imported[175179]=true; pfCoA.friendText[175179]=true
pfCoA.extra[175179]={[16]={175180}}
pfDB["quests"]["data"][175180]={["end"]={["U"]={164455}},["lvl"]=22,["min"]=22,["pre"]={175178},["start"]={["U"]={164453}},["obj"]={["U"]={164455}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175180]=nil end
pfCoA.imported[175180]=true; pfCoA.friendText[175180]=true
pfCoA.extra[175180]={[16]={175179}}
pfDB["quests"]["data"][175181]={["end"]={["U"]={164421}},["lvl"]=22,["min"]=22,["pre"]={175179},["start"]={["U"]={164454}},["obj"]={["U"]={164421}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175181]=nil end
pfCoA.imported[175181]=true; pfCoA.friendText[175181]=true
pfDB["quests"]["data"][175182]={["end"]={["U"]={164422}},["lvl"]=22,["min"]=22,["pre"]={175180},["start"]={["U"]={164455}},["obj"]={["U"]={164422}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175182]=nil end
pfCoA.imported[175182]=true; pfCoA.friendText[175182]=true
pfDB["quests"]["data"][175183]={["end"]={["U"]={164466}},["lvl"]=24,["min"]=24,["pre"]={175136},["start"]={["U"]={164389}},["obj"]={["I"]={559957},["U"]={164466}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175183]=nil end
pfCoA.imported[175183]=true; pfCoA.friendText[175183]=true
pfDB["quests"]["data"][175184]={["end"]={["U"]={164466}},["lvl"]=24,["min"]=24,["race"]=1101,["pre"]={175183},["start"]={["U"]={164466}},["obj"]={["U"]={164469}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175184]=nil end
pfCoA.imported[175184]=true; pfCoA.friendText[175184]=true
pfDB["quests"]["data"][175185]={["end"]={["U"]={164466}},["lvl"]=24,["min"]=24,["race"]=1101,["pre"]={175183},["start"]={["U"]={164466}},["obj"]={["I"]={559958}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175185]=nil end
pfCoA.imported[175185]=true; pfCoA.friendText[175185]=true
pfDB["quests"]["data"][175186]={["end"]={["U"]={164472}},["lvl"]=24,["min"]=24,["race"]=1101,["pre"]={175184},["start"]={["U"]={164466}},["obj"]={["U"]={164472}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175186]=nil end
pfCoA.imported[175186]=true; pfCoA.friendText[175186]=true
pfDB["quests"]["data"][175187]={["end"]={["U"]={164472}},["lvl"]=24,["min"]=24,["pre"]={175186},["start"]={["U"]={164472}},["obj"]={["U"]={164473}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175187]=nil end
pfCoA.imported[175187]=true; pfCoA.friendText[175187]=true
pfDB["quests"]["data"][175188]={["end"]={["U"]={164472}},["lvl"]=24,["min"]=24,["pre"]={175186},["start"]={["U"]={164472}},["obj"]={["I"]={559935}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175188]=nil end
pfCoA.imported[175188]=true; pfCoA.friendText[175188]=true
pfDB["quests"]["data"][175189]={["end"]={["U"]={164472}},["lvl"]=24,["min"]=24,["pre"]={175187},["start"]={["U"]={164472}},["obj"]={["I"]={559936,559937,559938,559939,559940,559941}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175189]=nil end
pfCoA.imported[175189]=true; pfCoA.friendText[175189]=true
pfDB["quests"]["data"][175190]={["end"]={["O"]={2302010}},["lvl"]=24,["min"]=24,["pre"]={175188},["start"]={["U"]={164472}},["obj"]={["U"]={165516}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175190]=nil end
pfCoA.imported[175190]=true; pfCoA.friendText[175190]=true
pfDB["quests"]["data"][175191]={["end"]={["U"]={164475}},["lvl"]=24,["min"]=24,["pre"]={175190},["start"]={["O"]={2302010}},["obj"]={["U"]={165517,165518}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175191]=nil end
pfCoA.imported[175191]=true; pfCoA.friendText[175191]=true
pfDB["quests"]["data"][175192]={["end"]={["U"]={164475}},["lvl"]=24,["min"]=24,["pre"]={175191},["start"]={["U"]={164475}},["obj"]={["U"]={164476}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175192]=nil end
pfCoA.imported[175192]=true; pfCoA.friendText[175192]=true
pfDB["quests"]["data"][175193]={["end"]={["U"]={164475}},["lvl"]=24,["min"]=24,["pre"]={175192},["start"]={["U"]={164475}},["obj"]={["U"]={164477}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175193]=nil end
pfCoA.imported[175193]=true; pfCoA.friendText[175193]=true
pfDB["quests"]["data"][175194]={["end"]={["U"]={164475}},["lvl"]=24,["min"]=24,["pre"]={175193},["start"]={["U"]={164475}},["obj"]={["U"]={164478}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175194]=nil end
pfCoA.imported[175194]=true; pfCoA.friendText[175194]=true
pfDB["quests"]["data"][175195]={["end"]={["U"]={164472}},["lvl"]=24,["min"]=24,["pre"]={175194},["start"]={["U"]={164475}},["obj"]={["U"]={164472}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175195]=nil end
pfCoA.imported[175195]=true; pfCoA.friendText[175195]=true
pfDB["quests"]["data"][175196]={["end"]={["U"]={164391}},["lvl"]=24,["min"]=24,["pre"]={175195},["start"]={["U"]={164472}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175196]=nil end
pfCoA.imported[175196]=true; pfCoA.friendText[175196]=true
pfDB["quests"]["data"][175198]={["end"]={["U"]={164980}},["lvl"]=18,["min"]=18,["race"]=1101,["pre"]={175001},["start"]={["U"]={164215}},["obj"]={["U"]={164981}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175198]=nil end
pfCoA.imported[175198]=true; pfCoA.friendText[175198]=true
pfDB["quests"]["data"][175200]={["end"]={["U"]={164556}},["lvl"]=19,["min"]=19,["race"]=1101,["start"]={["U"]={164556}},["obj"]={["U"]={164994,164995,164996}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175200]=nil end
pfCoA.imported[175200]=true; pfCoA.friendText[175200]=true
pfDB["quests"]["data"][175201]={["end"]={["U"]={164010}},["lvl"]=18,["min"]=18,["pre"]={175026},["start"]={["U"]={164032}},["obj"]={["U"]={164010}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175201]=nil end
pfCoA.imported[175201]=true; pfCoA.friendText[175201]=true
pfDB["quests"]["data"][175202]={["end"]={["U"]={164006}},["lvl"]=18,["min"]=18,["start"]={["U"]={164010}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175202]=nil end
pfCoA.imported[175202]=true; pfCoA.friendText[175202]=true
pfDB["quests"]["data"][175203]={["end"]={["O"]={2300715}},["lvl"]=19,["min"]=19,["pre"]={175045},["start"]={["U"]={164597}},["obj"]={["O"]={2310423},["U"]={164589}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175203]=nil end
pfCoA.imported[175203]=true; pfCoA.friendText[175203]=true
pfDB["quests"]["data"][175204]={["end"]={["O"]={2300715}},["lvl"]=19,["min"]=19,["pre"]={175203},["start"]={["O"]={2300715}},["obj"]={["U"]={164598}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175204]=nil end
pfCoA.imported[175204]=true; pfCoA.friendText[175204]=true
pfDB["quests"]["data"][175205]={["end"]={["U"]={164006}},["lvl"]=20,["min"]=19,["pre"]={175204},["start"]={["O"]={2300715}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175205]=nil end
pfCoA.imported[175205]=true; pfCoA.friendText[175205]=true
pfDB["quests"]["data"][175208]={["end"]={["U"]={164376}},["lvl"]=22,["min"]=22,["race"]=1101,["start"]={["U"]={164979}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175208]=nil end
pfCoA.imported[175208]=true; pfCoA.friendText[175208]=true
pfDB["quests"]["data"][175323]={["end"]={["U"]={164593}},["lvl"]=18,["min"]=18,["start"]={["U"]={164593}},["obj"]={["I"]={560337}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175323]=nil end
pfCoA.imported[175323]=true; pfCoA.friendText[175323]=true
pfDB["quests"]["data"][175324]={["end"]={["U"]={164593}},["lvl"]=18,["min"]=18,["start"]={["U"]={164593}},["obj"]={["I"]={560338}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175324]=nil end
pfCoA.imported[175324]=true; pfCoA.friendText[175324]=true
pfDB["quests"]["data"][175325]={["end"]={["U"]={164593}},["lvl"]=18,["min"]=18,["start"]={["U"]={164593}},["obj"]={["I"]={560339}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175325]=nil end
pfCoA.imported[175325]=true; pfCoA.friendText[175325]=true
pfDB["quests"]["data"][175326]={["end"]={["U"]={164119}},["lvl"]=18,["min"]=18,["race"]=1101,["start"]={["U"]={164119}},["obj"]={["U"]={164084}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175326]=nil end
pfCoA.imported[175326]=true; pfCoA.friendText[175326]=true
pfDB["quests"]["data"][175327]={["end"]={["U"]={164116}},["lvl"]=18,["min"]=18,["race"]=1101,["start"]={["U"]={164116}},["obj"]={["I"]={560340}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175327]=nil end
pfCoA.imported[175327]=true; pfCoA.friendText[175327]=true
pfDB["quests"]["data"][175328]={["end"]={["U"]={164014}},["lvl"]=19,["min"]=19,["race"]=1101,["pre"]={175042},["start"]={["U"]={164013}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175328]=nil end
pfCoA.imported[175328]=true; pfCoA.friendText[175328]=true
pfDB["quests"]["data"][175329]={["end"]={["U"]={164494}},["lvl"]=20,["min"]=19,["start"]={["U"]={164184}},["obj"]={["I"]={560341}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175329]=nil end
pfCoA.imported[175329]=true; pfCoA.friendText[175329]=true
pfDB["quests"]["data"][175330]={["end"]={["U"]={164038}},["lvl"]=19,["min"]=19,["start"]={["U"]={164008}},["obj"]={["I"]={560342}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175330]=nil end
pfCoA.imported[175330]=true; pfCoA.friendText[175330]=true
pfDB["quests"]["data"][175331]={["end"]={["U"]={164593}},["lvl"]=19,["min"]=19,["start"]={["U"]={164596}},["obj"]={["I"]={560343}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175331]=nil end
pfCoA.imported[175331]=true; pfCoA.friendText[175331]=true
pfDB["quests"]["data"][175332]={["end"]={["U"]={164178}},["lvl"]=20,["min"]=20,["start"]={["U"]={164178}},["obj"]={["I"]={560344}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175332]=nil end
pfCoA.imported[175332]=true; pfCoA.friendText[175332]=true
pfDB["quests"]["data"][175333]={["end"]={["U"]={164178}},["lvl"]=20,["min"]=20,["start"]={["I"]={560345}},["obj"]={["I"]={560345}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175333]=nil end
pfCoA.imported[175333]=true; pfCoA.friendText[175333]=true
pfDB["quests"]["data"][175334]={["end"]={["U"]={164943}},["lvl"]=20,["min"]=20,["start"]={["U"]={164943}},["obj"]={["I"]={560346}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175334]=nil end
pfCoA.imported[175334]=true; pfCoA.friendText[175334]=true
pfDB["quests"]["data"][175335]={["end"]={["U"]={164346}},["lvl"]=28,["min"]=28,["pre"]={175117},["start"]={["U"]={164346}},["obj"]={["I"]={560347}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175335]=nil end
pfCoA.imported[175335]=true; pfCoA.friendText[175335]=true
pfDB["quests"]["data"][175336]={["end"]={["U"]={164355}},["lvl"]=28,["min"]=28,["pre"]={175118},["start"]={["U"]={164355}},["obj"]={["I"]={560348}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175336]=nil end
pfCoA.imported[175336]=true; pfCoA.friendText[175336]=true
pfDB["quests"]["data"][175337]={["end"]={["U"]={164404}},["lvl"]=22,["min"]=22,["race"]=1101,["start"]={["U"]={164380}},["obj"]={["I"]={560349}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175337]=nil end
pfCoA.imported[175337]=true; pfCoA.friendText[175337]=true
pfDB["quests"]["data"][175338]={["end"]={["U"]={164998}},["lvl"]=22,["min"]=22,["pre"]={175134},["start"]={["U"]={164379}},["obj"]={["I"]={560350}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175338]=nil end
pfCoA.imported[175338]=true; pfCoA.friendText[175338]=true
pfDB["quests"]["data"][175339]={["end"]={["U"]={164638}},["lvl"]=25,["min"]=22,["start"]={["U"]={164638}},["obj"]={["I"]={560351}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175339]=nil end
pfCoA.imported[175339]=true; pfCoA.friendText[175339]=true
pfDB["quests"]["data"][175340]={["end"]={["U"]={164414}},["lvl"]=24,["min"]=22,["start"]={["U"]={164414}},["obj"]={["I"]={560352},["O"]={2310431}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175340]=nil end
pfCoA.imported[175340]=true; pfCoA.friendText[175340]=true
pfDB["quests"]["data"][175341]={["end"]={["U"]={164976}},["lvl"]=24,["min"]=22,["start"]={["U"]={164976}},["obj"]={["I"]={560353}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175341]=nil end
pfCoA.imported[175341]=true; pfCoA.friendText[175341]=true
pfDB["quests"]["data"][175342]={["end"]={["U"]={164168}},["lvl"]=21,["min"]=21,["race"]=1101,["start"]={["U"]={164168}},["obj"]={["I"]={560354}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175342]=nil end
pfCoA.imported[175342]=true; pfCoA.friendText[175342]=true
pfDB["quests"]["data"][175343]={["end"]={["U"]={164324}},["lvl"]=18,["min"]=18,["race"]=1101,["pre"]={175033},["start"]={["U"]={164283}},["obj"]={["I"]={560355}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175343]=nil end
pfCoA.imported[175343]=true; pfCoA.friendText[175343]=true
pfDB["quests"]["data"][175344]={["end"]={["U"]={164995}},["lvl"]=20,["min"]=20,["race"]=1101,["start"]={["U"]={164995}},["obj"]={["U"]={164313,164997}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175344]=nil end
pfCoA.imported[175344]=true; pfCoA.friendText[175344]=true
pfDB["quests"]["data"][175345]={["end"]={["U"]={164556}},["lvl"]=20,["min"]=20,["race"]=1101,["start"]={["U"]={164556}},["obj"]={["U"]={164195}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175345]=nil end
pfCoA.imported[175345]=true; pfCoA.friendText[175345]=true
pfDB["quests"]["data"][175346]={["end"]={["U"]={164376}},["lvl"]=22,["min"]=22,["race"]=1101,["start"]={["U"]={1274}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175346]=nil end
pfCoA.imported[175346]=true; pfCoA.friendText[175346]=true
pfDB["quests"]["data"][175347]={["end"]={["U"]={164032}},["lvl"]=18,["min"]=18,["start"]={["I"]={560357}},["obj"]={["I"]={560356}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175347]=nil end
pfCoA.imported[175347]=true; pfCoA.friendText[175347]=true
pfDB["quests"]["data"][175348]={["end"]={["U"]={164006}},["lvl"]=27,["min"]=27,["pre"]={175156},["start"]={["U"]={164392}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175348]=nil end
pfCoA.imported[175348]=true; pfCoA.friendText[175348]=true
pfDB["quests"]["data"][175349]={["end"]={["U"]={164116}},["lvl"]=18,["min"]=18,["start"]={["U"]={164596}},["obj"]={["I"]={559961}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175349]=nil end
pfCoA.imported[175349]=true; pfCoA.friendText[175349]=true
pfDB["quests"]["data"][175350]={["end"]={["U"]={164949}},["lvl"]=21,["min"]=21,["start"]={["U"]={164595}},["obj"]={["I"]={559962}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][175350]=nil end
pfCoA.imported[175350]=true; pfCoA.friendText[175350]=true
pfDB["quests"]["data"][176000]={["end"]={["U"]={9312001,9312002}},["lvl"]=34,["min"]=30,["start"]={["I"]={9707001}},["obj"]={["I"]={9707001}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][176000]=nil end
pfCoA.imported[176000]=true; pfCoA.friendText[176000]=true
pfCoA.extra[176000]={[30]=60}
pfDB["quests"]["data"][176001]={["end"]={["U"]={9312001}},["lvl"]=35,["min"]=30,["race"]=1101,["pre"]={176000},["start"]={["U"]={9312001}},["obj"]={["I"]={9707002,9707003,9707004}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][176001]=nil end
pfCoA.imported[176001]=true; pfCoA.friendText[176001]=true
pfCoA.extra[176001]={[22]=176002,[30]=60}
pfDB["quests"]["data"][176002]={["end"]={["U"]={9312001}},["lvl"]=36,["min"]=30,["race"]=1101,["pre"]={176001},["start"]={["U"]={9312001}},["obj"]={["I"]={9707005}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][176002]=nil end
pfCoA.imported[176002]=true; pfCoA.friendText[176002]=true
pfCoA.extra[176002]={[22]=176003,[30]=60}
pfDB["quests"]["data"][176003]={["end"]={["U"]={9312001}},["lvl"]=37,["min"]=30,["race"]=1101,["pre"]={176002},["start"]={["U"]={9312001}},["obj"]={["I"]={9707007}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][176003]=nil end
pfCoA.imported[176003]=true; pfCoA.friendText[176003]=true
pfCoA.extra[176003]={[22]=176004,[30]=60}
pfDB["quests"]["data"][176004]={["end"]={["U"]={2496}},["lvl"]=38,["min"]=30,["race"]=1101,["pre"]={176003},["start"]={["U"]={9312001}},["obj"]={["I"]={9707008}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][176004]=nil end
pfCoA.imported[176004]=true; pfCoA.friendText[176004]=true
pfCoA.extra[176004]={[30]=60}
pfDB["quests"]["data"][176011]={["end"]={["U"]={9312002}},["lvl"]=35,["min"]=30,["race"]=690,["pre"]={176000},["start"]={["U"]={9312002}},["obj"]={["I"]={9707002,9707003,9707004}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][176011]=nil end
pfCoA.imported[176011]=true; pfCoA.friendText[176011]=true
pfCoA.extra[176011]={[22]=176012,[30]=60}
pfDB["quests"]["data"][176012]={["end"]={["U"]={9312002}},["lvl"]=36,["min"]=30,["race"]=690,["pre"]={176011},["start"]={["U"]={9312002}},["obj"]={["I"]={9707005}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][176012]=nil end
pfCoA.imported[176012]=true; pfCoA.friendText[176012]=true
pfCoA.extra[176012]={[22]=176013,[30]=60}
pfDB["quests"]["data"][176013]={["end"]={["U"]={9312002}},["lvl"]=37,["min"]=30,["race"]=690,["pre"]={176012},["start"]={["U"]={9312002}},["obj"]={["I"]={9707007}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][176013]=nil end
pfCoA.imported[176013]=true; pfCoA.friendText[176013]=true
pfCoA.extra[176013]={[22]=176014,[30]=60}
pfDB["quests"]["data"][176014]={["end"]={["U"]={2496}},["lvl"]=38,["min"]=30,["race"]=690,["pre"]={176013},["start"]={["U"]={9312002}},["obj"]={["I"]={9707008}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][176014]=nil end
pfCoA.imported[176014]=true; pfCoA.friendText[176014]=true
pfCoA.extra[176014]={[30]=60}
pfDB["quests"]["data"][420458]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][420458]=nil end
pfCoA.imported[420458]=true; pfCoA.friendText[420458]=true
pfDB["quests"]["data"][420459]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][420459]=nil end
pfCoA.imported[420459]=true; pfCoA.friendText[420459]=true
pfDB["quests"]["data"][420460]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][420460]=nil end
pfCoA.imported[420460]=true; pfCoA.friendText[420460]=true
pfDB["quests"]["data"][967082]={["end"]={["O"]={402000}},["lvl"]=60,["min"]=60,["start"]={["O"]={402000}},["obj"]={["U"]={8524,8525,8543}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][967082]=nil end
pfCoA.imported[967082]=true; pfCoA.friendText[967082]=true
pfCoA.extra[967082]={[24]=1}
pfDB["quests"]["data"][967083]={["end"]={["O"]={402000}},["lvl"]=60,["min"]=60,["start"]={["O"]={402000}},["obj"]={["U"]={9447,9448,9451}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][967083]=nil end
pfCoA.imported[967083]=true; pfCoA.friendText[967083]=true
pfCoA.extra[967083]={[24]=1}
pfDB["quests"]["data"][967084]={["end"]={["O"]={402000}},["lvl"]=60,["min"]=60,["start"]={["O"]={402000}},["obj"]={["U"]={7438,7439,7440}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][967084]=nil end
pfCoA.imported[967084]=true; pfCoA.friendText[967084]=true
pfCoA.extra[967084]={[24]=1}
pfDB["quests"]["data"][967085]={["end"]={["O"]={402000}},["lvl"]=60,["min"]=60,["start"]={["O"]={402000}},["obj"]={["U"]={7433,7434}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][967085]=nil end
pfCoA.imported[967085]=true; pfCoA.friendText[967085]=true
pfCoA.extra[967085]={[24]=1}
pfDB["quests"]["data"][967097]={["end"]={["O"]={402000}},["lvl"]=60,["min"]=60,["start"]={["O"]={402000}},["obj"]={["U"]={7452,7453,7454}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][967097]=nil end
pfCoA.imported[967097]=true; pfCoA.friendText[967097]=true
pfCoA.extra[967097]={[24]=1}
pfDB["quests"]["data"][967098]={["end"]={["O"]={402000}},["lvl"]=60,["min"]=60,["start"]={["O"]={402000}},["obj"]={["U"]={7435,7436,7437}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][967098]=nil end
pfCoA.imported[967098]=true; pfCoA.friendText[967098]=true
pfCoA.extra[967098]={[24]=1}
pfDB["quests"]["data"][980019]={["end"]={["O"]={402000}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000}},["obj"]={["I"]={28457},["U"]={18875}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980019]=nil end
pfCoA.imported[980019]=true; pfCoA.friendText[980019]=true
pfCoA.extra[980019]={[24]=1}
pfDB["quests"]["data"][980104]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18658,18660,18661}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980104]=nil end
pfCoA.imported[980104]=true; pfCoA.friendText[980104]=true
pfCoA.extra[980104]={[24]=1}
pfDB["quests"]["data"][980105]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17138,18064,18413}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980105]=nil end
pfCoA.imported[980105]=true; pfCoA.friendText[980105]=true
pfCoA.extra[980105]={[24]=1}
pfDB["quests"]["data"][980106]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22342,22393}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980106]=nil end
pfCoA.imported[980106]=true; pfCoA.friendText[980106]=true
pfCoA.extra[980106]={[24]=1}
pfDB["quests"]["data"][980107]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16945,17152,18535,18536}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980107]=nil end
pfCoA.imported[980107]=true; pfCoA.friendText[980107]=true
pfCoA.extra[980107]={[24]=1}
pfDB["quests"]["data"][980112]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19996,19997,20756}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980112]=nil end
pfCoA.imported[980112]=true; pfCoA.friendText[980112]=true
pfCoA.extra[980112]={[24]=1}
pfDB["quests"]["data"][980113]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19747,19979,21516,21519}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980113]=nil end
pfCoA.imported[980113]=true; pfCoA.friendText[980113]=true
pfCoA.extra[980113]={[24]=1}
pfDB["quests"]["data"][980114]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19973,20557,22180}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980114]=nil end
pfCoA.imported[980114]=true; pfCoA.friendText[980114]=true
pfCoA.extra[980114]={[24]=1}
pfDB["quests"]["data"][980115]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19989,19990}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980115]=nil end
pfCoA.imported[980115]=true; pfCoA.friendText[980115]=true
pfCoA.extra[980115]={[24]=1}
pfDB["quests"]["data"][980120]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20611,20671,20773}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980120]=nil end
pfCoA.imported[980120]=true; pfCoA.friendText[980120]=true
pfCoA.extra[980120]={[24]=1}
pfDB["quests"]["data"][980121]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18886,20202}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980121]=nil end
pfCoA.imported[980121]=true; pfCoA.friendText[980121]=true
pfCoA.extra[980121]={[24]=1}
pfDB["quests"]["data"][980122]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20285,20340,20554,20803}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980122]=nil end
pfCoA.imported[980122]=true; pfCoA.friendText[980122]=true
pfCoA.extra[980122]={[24]=1}
pfDB["quests"]["data"][980123]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18850,19831,20140,20435}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980123]=nil end
pfCoA.imported[980123]=true; pfCoA.friendText[980123]=true
pfCoA.extra[980123]={[24]=1}
pfDB["quests"]["data"][980128]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19765,19788,20795}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980128]=nil end
pfCoA.imported[980128]=true; pfCoA.friendText[980128]=true
pfCoA.extra[980128]={[24]=1}
pfDB["quests"]["data"][980131]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22252,22253}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980131]=nil end
pfCoA.imported[980131]=true; pfCoA.friendText[980131]=true
pfCoA.extra[980131]={[24]=1}
pfDB["quests"]["data"][980204]={["end"]={["O"]={402001}},["lvl"]=70,["min"]=67,["start"]={["O"]={402001}},["obj"]={["U"]={18658,18660,18661}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980204]=nil end
pfCoA.imported[980204]=true; pfCoA.friendText[980204]=true
pfCoA.extra[980204]={[24]=1}
pfDB["quests"]["data"][980205]={["end"]={["O"]={402001}},["lvl"]=70,["min"]=67,["start"]={["O"]={402001}},["obj"]={["U"]={17138,18064,18413}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980205]=nil end
pfCoA.imported[980205]=true; pfCoA.friendText[980205]=true
pfCoA.extra[980205]={[24]=1}
pfDB["quests"]["data"][980206]={["end"]={["O"]={402001}},["lvl"]=70,["min"]=67,["start"]={["O"]={402001}},["obj"]={["U"]={22342,22393}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980206]=nil end
pfCoA.imported[980206]=true; pfCoA.friendText[980206]=true
pfCoA.extra[980206]={[24]=1}
pfDB["quests"]["data"][980207]={["end"]={["O"]={402001}},["lvl"]=70,["min"]=67,["start"]={["O"]={402001}},["obj"]={["U"]={16945,17152,18535,18536}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980207]=nil end
pfCoA.imported[980207]=true; pfCoA.friendText[980207]=true
pfCoA.extra[980207]={[24]=1}
pfDB["quests"]["data"][980212]={["end"]={["O"]={402001}},["lvl"]=70,["min"]=67,["start"]={["O"]={402001}},["obj"]={["U"]={19996,19997,20756}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980212]=nil end
pfCoA.imported[980212]=true; pfCoA.friendText[980212]=true
pfCoA.extra[980212]={[24]=1}
pfDB["quests"]["data"][980213]={["end"]={["O"]={402001}},["lvl"]=70,["min"]=67,["start"]={["O"]={402001}},["obj"]={["U"]={19747,19979,21516,21519}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980213]=nil end
pfCoA.imported[980213]=true; pfCoA.friendText[980213]=true
pfCoA.extra[980213]={[24]=1}
pfDB["quests"]["data"][980214]={["end"]={["O"]={402001}},["lvl"]=70,["min"]=67,["start"]={["O"]={402001}},["obj"]={["U"]={19973,20557,22180}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980214]=nil end
pfCoA.imported[980214]=true; pfCoA.friendText[980214]=true
pfCoA.extra[980214]={[24]=1}
pfDB["quests"]["data"][980215]={["end"]={["O"]={402001}},["lvl"]=70,["min"]=67,["start"]={["O"]={402001}},["obj"]={["U"]={19989,19990,20329}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980215]=nil end
pfCoA.imported[980215]=true; pfCoA.friendText[980215]=true
pfCoA.extra[980215]={[24]=1}
pfDB["quests"]["data"][980220]={["end"]={["O"]={402001}},["lvl"]=70,["min"]=67,["start"]={["O"]={402001}},["obj"]={["U"]={20611,20671,20773}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980220]=nil end
pfCoA.imported[980220]=true; pfCoA.friendText[980220]=true
pfCoA.extra[980220]={[24]=1}
pfDB["quests"]["data"][980221]={["end"]={["O"]={402001}},["lvl"]=70,["min"]=67,["start"]={["O"]={402001}},["obj"]={["U"]={18886,20202}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980221]=nil end
pfCoA.imported[980221]=true; pfCoA.friendText[980221]=true
pfCoA.extra[980221]={[24]=1}
pfDB["quests"]["data"][980222]={["end"]={["O"]={402001}},["lvl"]=70,["min"]=67,["start"]={["O"]={402001}},["obj"]={["U"]={20285,20340,20554,20803}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980222]=nil end
pfCoA.imported[980222]=true; pfCoA.friendText[980222]=true
pfCoA.extra[980222]={[24]=1}
pfDB["quests"]["data"][980223]={["end"]={["O"]={402001}},["lvl"]=70,["min"]=67,["start"]={["O"]={402001}},["obj"]={["U"]={18850,19831,20140,20435}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980223]=nil end
pfCoA.imported[980223]=true; pfCoA.friendText[980223]=true
pfCoA.extra[980223]={[24]=1}
pfDB["quests"]["data"][980228]={["end"]={["O"]={402001}},["lvl"]=70,["min"]=67,["start"]={["O"]={402001}},["obj"]={["U"]={19765,19788,20795}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980228]=nil end
pfCoA.imported[980228]=true; pfCoA.friendText[980228]=true
pfCoA.extra[980228]={[24]=1}
pfDB["quests"]["data"][980231]={["end"]={["O"]={402001}},["lvl"]=70,["min"]=67,["start"]={["O"]={402001}},["obj"]={["U"]={22252,22253}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980231]=nil end
pfCoA.imported[980231]=true; pfCoA.friendText[980231]=true
pfCoA.extra[980231]={[24]=1}
pfDB["quests"]["data"][980232]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17149,17150}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980232]=nil end
pfCoA.imported[980232]=true; pfCoA.friendText[980232]=true
pfCoA.extra[980232]={[24]=1}
pfDB["quests"]["data"][980233]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17981}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980233]=nil end
pfCoA.imported[980233]=true; pfCoA.friendText[980233]=true
pfCoA.extra[980233]={[24]=1}
pfDB["quests"]["data"][980234]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17136,17137}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980234]=nil end
pfCoA.imported[980234]=true; pfCoA.friendText[980234]=true
pfCoA.extra[980234]={[24]=1}
pfDB["quests"]["data"][980235]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17154}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980235]=nil end
pfCoA.imported[980235]=true; pfCoA.friendText[980235]=true
pfCoA.extra[980235]={[24]=1}
pfDB["quests"]["data"][980239]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21004,21189}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980239]=nil end
pfCoA.imported[980239]=true; pfCoA.friendText[980239]=true
pfCoA.extra[980239]={[24]=1}
pfDB["quests"]["data"][980242]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16944,16948}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980242]=nil end
pfCoA.imported[980242]=true; pfCoA.friendText[980242]=true
pfCoA.extra[980242]={[24]=1}
pfDB["quests"]["data"][980243]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20141,20394}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980243]=nil end
pfCoA.imported[980243]=true; pfCoA.friendText[980243]=true
pfCoA.extra[980243]={[24]=1}
pfDB["quests"]["data"][980248]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19768}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980248]=nil end
pfCoA.imported[980248]=true; pfCoA.friendText[980248]=true
pfCoA.extra[980248]={[24]=1}
pfDB["quests"]["data"][980249]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21408,21878}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980249]=nil end
pfCoA.imported[980249]=true; pfCoA.friendText[980249]=true
pfCoA.extra[980249]={[24]=1}
pfDB["quests"]["data"][980252]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18113,18114,20270}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980252]=nil end
pfCoA.imported[980252]=true; pfCoA.friendText[980252]=true
pfCoA.extra[980252]={[24]=1}
pfDB["quests"]["data"][980253]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18122,19946,19947}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980253]=nil end
pfCoA.imported[980253]=true; pfCoA.friendText[980253]=true
pfCoA.extra[980253]={[24]=1}
pfDB["quests"]["data"][980254]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18124,19402,20324}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980254]=nil end
pfCoA.imported[980254]=true; pfCoA.friendText[980254]=true
pfCoA.extra[980254]={[24]=1}
pfDB["quests"]["data"][980255]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18044,20088,20089}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980255]=nil end
pfCoA.imported[980255]=true; pfCoA.friendText[980255]=true
pfCoA.extra[980255]={[24]=1}
pfDB["quests"]["data"][980256]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18125,19519}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980256]=nil end
pfCoA.imported[980256]=true; pfCoA.friendText[980256]=true
pfCoA.extra[980256]={[24]=1}
pfDB["quests"]["data"][980257]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18119,19732,20443}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980257]=nil end
pfCoA.imported[980257]=true; pfCoA.friendText[980257]=true
pfCoA.extra[980257]={[24]=1}
pfDB["quests"]["data"][980258]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18120,18121,20444}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980258]=nil end
pfCoA.imported[980258]=true; pfCoA.friendText[980258]=true
pfCoA.extra[980258]={[24]=1}
pfDB["quests"]["data"][980259]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22143,22144,22148}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980259]=nil end
pfCoA.imported[980259]=true; pfCoA.friendText[980259]=true
pfCoA.extra[980259]={[24]=1}
pfDB["quests"]["data"][980260]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17142,17143,18456}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980260]=nil end
pfCoA.imported[980260]=true; pfCoA.friendText[980260]=true
pfCoA.extra[980260]={[24]=1}
pfDB["quests"]["data"][980261]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={1410,5355,16769}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980261]=nil end
pfCoA.imported[980261]=true; pfCoA.friendText[980261]=true
pfCoA.extra[980261]={[24]=1}
pfDB["quests"]["data"][980262]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21644,21650,21911}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980262]=nil end
pfCoA.imported[980262]=true; pfCoA.friendText[980262]=true
pfCoA.extra[980262]={[24]=1}
pfDB["quests"]["data"][980263]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18454,18455}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980263]=nil end
pfCoA.imported[980263]=true; pfCoA.friendText[980263]=true
pfCoA.extra[980263]={[24]=1}
pfDB["quests"]["data"][980264]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21368,21370,21405}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980264]=nil end
pfCoA.imported[980264]=true; pfCoA.friendText[980264]=true
pfCoA.extra[980264]={[24]=1}
pfDB["quests"]["data"][980265]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18260,18262}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980265]=nil end
pfCoA.imported[980265]=true; pfCoA.friendText[980265]=true
pfCoA.extra[980265]={[24]=1}
pfDB["quests"]["data"][980266]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16772,16810,18595}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980266]=nil end
pfCoA.imported[980266]=true; pfCoA.friendText[980266]=true
pfCoA.extra[980266]={[24]=1}
pfDB["quests"]["data"][980267]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21661,21662,22381}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980267]=nil end
pfCoA.imported[980267]=true; pfCoA.friendText[980267]=true
pfCoA.extra[980267]={[24]=1}
pfDB["quests"]["data"][980268]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18077,18079,20115}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980268]=nil end
pfCoA.imported[980268]=true; pfCoA.friendText[980268]=true
pfCoA.extra[980268]={[24]=1}
pfDB["quests"]["data"][980269]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18115,18116}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][980269]=nil end
pfCoA.imported[980269]=true; pfCoA.friendText[980269]=true
pfCoA.extra[980269]={[24]=1}
pfDB["quests"]["data"][982019]={["end"]={["O"]={422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={422000,1804480}},["obj"]={["I"]={28457},["U"]={18875}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][982019]=nil end
pfCoA.imported[982019]=true; pfCoA.friendText[982019]=true
pfCoA.extra[982019]={[24]=1}
pfDB["quests"]["data"][1660082]={["end"]={["U"]={162932}},["lvl"]=15,["min"]=15,["start"]={["U"]={162932}},["obj"]={["U"]={162705,162733,162735,162736}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1660082]=nil end
pfCoA.imported[1660082]=true; pfCoA.friendText[1660082]=true
pfDB["quests"]["data"][1660083]={["end"]={["U"]={162933}},["lvl"]=15,["min"]=10,["start"]={["U"]={162933}},["obj"]={["U"]={162988}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1660083]=nil end
pfCoA.imported[1660083]=true; pfCoA.friendText[1660083]=true
pfDB["quests"]["data"][1660084]={["end"]={["U"]={162933}},["lvl"]=15,["min"]=10,["start"]={["U"]={162933}},["obj"]={["U"]={162766,162767,162770,162782,162979,162980,162981}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1660084]=nil end
pfCoA.imported[1660084]=true; pfCoA.friendText[1660084]=true
patchQuest(4420430,{["start"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,97921,776785}},["end"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,97921,776785}},["min"]=5})
pfDB["quests"]["data"][4420431]={["end"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,75133}},["lvl"]=5,["min"]=5,["race"]=2,["start"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,75133}},["obj"]={["U"]={445303}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4420431]=nil end
pfCoA.imported[4420431]=true; pfCoA.friendText[4420431]=true
patchQuest(4420432,{["start"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,97921,776785}},["end"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,97921,776785}}})
pfDB["quests"]["data"][4420433]={["end"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,97921,776785}},["lvl"]=5,["min"]=5,["race"]=8,["start"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,97921,776785}},["obj"]={["U"]={445303}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4420433]=nil end
pfCoA.imported[4420433]=true; pfCoA.friendText[4420433]=true
patchQuest(4420434,{["start"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,75133}},["end"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,75133}},["min"]=5})
patchQuest(4420435,{["start"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,75133}},["end"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,75133}},["min"]=5})
pfDB["quests"]["data"][4420436]={["end"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,97921,776785}},["lvl"]=5,["min"]=5,["race"]=64,["start"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,97921,776785}},["obj"]={["U"]={445303}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4420436]=nil end
pfCoA.imported[4420436]=true; pfCoA.friendText[4420436]=true
patchQuest(4420437,{["start"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,75133}},["end"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,75133}},["min"]=5})
pfDB["quests"]["data"][4420438]={["end"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,75133}},["lvl"]=5,["min"]=5,["race"]=512,["start"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,75133}},["obj"]={["U"]={445303}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4420438]=nil end
pfCoA.imported[4420438]=true; pfCoA.friendText[4420438]=true
patchQuest(4420439,{["start"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,97921,776785}},["end"]={["U"]={3690,4732,4752,4753,4772,4773,7953,7954,16280,20914,97921,776785}},["min"]=5})
pfDB["quests"]["data"][8200169]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21754,21961}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200169]=nil end
pfCoA.imported[8200169]=true; pfCoA.friendText[8200169]=true
pfCoA.extra[8200169]={[24]=1}
pfDB["quests"]["data"][8200170]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19823}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200170]=nil end
pfCoA.imported[8200170]=true; pfCoA.friendText[8200170]=true
pfCoA.extra[8200170]={[24]=1}
pfDB["quests"]["data"][8200171]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19824,22093}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200171]=nil end
pfCoA.imported[8200171]=true; pfCoA.friendText[8200171]=true
pfCoA.extra[8200171]={[24]=1}
pfDB["quests"]["data"][8200172]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18885}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200172]=nil end
pfCoA.imported[8200172]=true; pfCoA.friendText[8200172]=true
pfCoA.extra[8200172]={[24]=1}
pfDB["quests"]["data"][8200173]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18886}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200173]=nil end
pfCoA.imported[8200173]=true; pfCoA.friendText[8200173]=true
pfCoA.extra[8200173]={[24]=1}
pfDB["quests"]["data"][8200174]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19188}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200174]=nil end
pfCoA.imported[8200174]=true; pfCoA.friendText[8200174]=true
pfCoA.extra[8200174]={[24]=1}
pfDB["quests"]["data"][8200175]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16945,17152}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200175]=nil end
pfCoA.imported[8200175]=true; pfCoA.friendText[8200175]=true
pfCoA.extra[8200175]={[24]=1}
pfDB["quests"]["data"][8200177]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22363,22393}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200177]=nil end
pfCoA.imported[8200177]=true; pfCoA.friendText[8200177]=true
pfCoA.extra[8200177]={[24]=1}
pfDB["quests"]["data"][8200178]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16805}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200178]=nil end
pfCoA.imported[8200178]=true; pfCoA.friendText[8200178]=true
pfCoA.extra[8200178]={[24]=1}
pfDB["quests"]["data"][8200179]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16863}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200179]=nil end
pfCoA.imported[8200179]=true; pfCoA.friendText[8200179]=true
pfCoA.extra[8200179]={[24]=1}
pfDB["quests"]["data"][8200180]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16879}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200180]=nil end
pfCoA.imported[8200180]=true; pfCoA.friendText[8200180]=true
pfCoA.extra[8200180]={[24]=1}
pfDB["quests"]["data"][8200181]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16880}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200181]=nil end
pfCoA.imported[8200181]=true; pfCoA.friendText[8200181]=true
pfCoA.extra[8200181]={[24]=1}
pfDB["quests"]["data"][8200182]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16904}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200182]=nil end
pfCoA.imported[8200182]=true; pfCoA.friendText[8200182]=true
pfCoA.extra[8200182]={[24]=1}
pfDB["quests"]["data"][8200183]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16905}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200183]=nil end
pfCoA.imported[8200183]=true; pfCoA.friendText[8200183]=true
pfCoA.extra[8200183]={[24]=1}
pfDB["quests"]["data"][8200184]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16906}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200184]=nil end
pfCoA.imported[8200184]=true; pfCoA.friendText[8200184]=true
pfCoA.extra[8200184]={[24]=1}
pfDB["quests"]["data"][8200185]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16932}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200185]=nil end
pfCoA.imported[8200185]=true; pfCoA.friendText[8200185]=true
pfCoA.extra[8200185]={[24]=1}
pfDB["quests"]["data"][8200186]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16933}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200186]=nil end
pfCoA.imported[8200186]=true; pfCoA.friendText[8200186]=true
pfCoA.extra[8200186]={[24]=1}
pfDB["quests"]["data"][8200187]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16934}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200187]=nil end
pfCoA.imported[8200187]=true; pfCoA.friendText[8200187]=true
pfCoA.extra[8200187]={[24]=1}
pfDB["quests"]["data"][8200188]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16943}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200188]=nil end
pfCoA.imported[8200188]=true; pfCoA.friendText[8200188]=true
pfCoA.extra[8200188]={[24]=1}
pfDB["quests"]["data"][8200189]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16944}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200189]=nil end
pfCoA.imported[8200189]=true; pfCoA.friendText[8200189]=true
pfCoA.extra[8200189]={[24]=1}
pfDB["quests"]["data"][8200190]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16946}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200190]=nil end
pfCoA.imported[8200190]=true; pfCoA.friendText[8200190]=true
pfCoA.extra[8200190]={[24]=1}
pfDB["quests"]["data"][8200191]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16947}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200191]=nil end
pfCoA.imported[8200191]=true; pfCoA.friendText[8200191]=true
pfCoA.extra[8200191]={[24]=1}
pfDB["quests"]["data"][8200192]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16948}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200192]=nil end
pfCoA.imported[8200192]=true; pfCoA.friendText[8200192]=true
pfCoA.extra[8200192]={[24]=1}
pfDB["quests"]["data"][8200193]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16949}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200193]=nil end
pfCoA.imported[8200193]=true; pfCoA.friendText[8200193]=true
pfCoA.extra[8200193]={[24]=1}
pfDB["quests"]["data"][8200194]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16950}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200194]=nil end
pfCoA.imported[8200194]=true; pfCoA.friendText[8200194]=true
pfCoA.extra[8200194]={[24]=1}
pfDB["quests"]["data"][8200195]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16951}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200195]=nil end
pfCoA.imported[8200195]=true; pfCoA.friendText[8200195]=true
pfCoA.extra[8200195]={[24]=1}
pfDB["quests"]["data"][8200196]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16952}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200196]=nil end
pfCoA.imported[8200196]=true; pfCoA.friendText[8200196]=true
pfCoA.extra[8200196]={[24]=1}
pfDB["quests"]["data"][8200197]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16954}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200197]=nil end
pfCoA.imported[8200197]=true; pfCoA.friendText[8200197]=true
pfCoA.extra[8200197]={[24]=1}
pfDB["quests"]["data"][8200198]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16960}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200198]=nil end
pfCoA.imported[8200198]=true; pfCoA.friendText[8200198]=true
pfCoA.extra[8200198]={[24]=1}
pfDB["quests"]["data"][8200199]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16972}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200199]=nil end
pfCoA.imported[8200199]=true; pfCoA.friendText[8200199]=true
pfCoA.extra[8200199]={[24]=1}
pfDB["quests"]["data"][8200200]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16974}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200200]=nil end
pfCoA.imported[8200200]=true; pfCoA.friendText[8200200]=true
pfCoA.extra[8200200]={[24]=1}
pfDB["quests"]["data"][8200201]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={16975}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200201]=nil end
pfCoA.imported[8200201]=true; pfCoA.friendText[8200201]=true
pfCoA.extra[8200201]={[24]=1}
pfDB["quests"]["data"][8200202]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17014}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200202]=nil end
pfCoA.imported[8200202]=true; pfCoA.friendText[8200202]=true
pfCoA.extra[8200202]={[24]=1}
pfDB["quests"]["data"][8200203]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17035}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200203]=nil end
pfCoA.imported[8200203]=true; pfCoA.friendText[8200203]=true
pfCoA.extra[8200203]={[24]=1}
pfDB["quests"]["data"][8200204]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17053}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200204]=nil end
pfCoA.imported[8200204]=true; pfCoA.friendText[8200204]=true
pfCoA.extra[8200204]={[24]=1}
pfDB["quests"]["data"][8200205]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17058}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200205]=nil end
pfCoA.imported[8200205]=true; pfCoA.friendText[8200205]=true
pfCoA.extra[8200205]={[24]=1}
pfDB["quests"]["data"][8200206]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17128}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200206]=nil end
pfCoA.imported[8200206]=true; pfCoA.friendText[8200206]=true
pfCoA.extra[8200206]={[24]=1}
pfDB["quests"]["data"][8200207]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17129}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200207]=nil end
pfCoA.imported[8200207]=true; pfCoA.friendText[8200207]=true
pfCoA.extra[8200207]={[24]=1}
pfDB["quests"]["data"][8200208]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17130}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200208]=nil end
pfCoA.imported[8200208]=true; pfCoA.friendText[8200208]=true
pfCoA.extra[8200208]={[24]=1}
pfDB["quests"]["data"][8200209]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17131}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200209]=nil end
pfCoA.imported[8200209]=true; pfCoA.friendText[8200209]=true
pfCoA.extra[8200209]={[24]=1}
pfDB["quests"]["data"][8200210]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17132}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200210]=nil end
pfCoA.imported[8200210]=true; pfCoA.friendText[8200210]=true
pfCoA.extra[8200210]={[24]=1}
pfDB["quests"]["data"][8200211]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17133}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200211]=nil end
pfCoA.imported[8200211]=true; pfCoA.friendText[8200211]=true
pfCoA.extra[8200211]={[24]=1}
pfDB["quests"]["data"][8200212]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17151}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200212]=nil end
pfCoA.imported[8200212]=true; pfCoA.friendText[8200212]=true
pfCoA.extra[8200212]={[24]=1}
pfDB["quests"]["data"][8200213]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17153}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200213]=nil end
pfCoA.imported[8200213]=true; pfCoA.friendText[8200213]=true
pfCoA.extra[8200213]={[24]=1}
pfDB["quests"]["data"][8200214]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17154}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200214]=nil end
pfCoA.imported[8200214]=true; pfCoA.friendText[8200214]=true
pfCoA.extra[8200214]={[24]=1}
pfDB["quests"]["data"][8200215]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17155}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200215]=nil end
pfCoA.imported[8200215]=true; pfCoA.friendText[8200215]=true
pfCoA.extra[8200215]={[24]=1}
pfDB["quests"]["data"][8200216]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17156}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200216]=nil end
pfCoA.imported[8200216]=true; pfCoA.friendText[8200216]=true
pfCoA.extra[8200216]={[24]=1}
pfDB["quests"]["data"][8200217]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17157}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200217]=nil end
pfCoA.imported[8200217]=true; pfCoA.friendText[8200217]=true
pfCoA.extra[8200217]={[24]=1}
pfDB["quests"]["data"][8200218]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17158}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200218]=nil end
pfCoA.imported[8200218]=true; pfCoA.friendText[8200218]=true
pfCoA.extra[8200218]={[24]=1}
pfDB["quests"]["data"][8200219]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17159}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200219]=nil end
pfCoA.imported[8200219]=true; pfCoA.friendText[8200219]=true
pfCoA.extra[8200219]={[24]=1}
pfDB["quests"]["data"][8200220]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17160}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200220]=nil end
pfCoA.imported[8200220]=true; pfCoA.friendText[8200220]=true
pfCoA.extra[8200220]={[24]=1}
pfDB["quests"]["data"][8200221]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={17981}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200221]=nil end
pfCoA.imported[8200221]=true; pfCoA.friendText[8200221]=true
pfCoA.extra[8200221]={[24]=1}
pfDB["quests"]["data"][8200222]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18033}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200222]=nil end
pfCoA.imported[8200222]=true; pfCoA.friendText[8200222]=true
pfCoA.extra[8200222]={[24]=1}
pfDB["quests"]["data"][8200223]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18043}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200223]=nil end
pfCoA.imported[8200223]=true; pfCoA.friendText[8200223]=true
pfCoA.extra[8200223]={[24]=1}
pfDB["quests"]["data"][8200224]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18062}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200224]=nil end
pfCoA.imported[8200224]=true; pfCoA.friendText[8200224]=true
pfCoA.extra[8200224]={[24]=1}
pfDB["quests"]["data"][8200225]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18124}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200225]=nil end
pfCoA.imported[8200225]=true; pfCoA.friendText[8200225]=true
pfCoA.extra[8200225]={[24]=1}
pfDB["quests"]["data"][8200226]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18125}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200226]=nil end
pfCoA.imported[8200226]=true; pfCoA.friendText[8200226]=true
pfCoA.extra[8200226]={[24]=1}
pfDB["quests"]["data"][8200227]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18127}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200227]=nil end
pfCoA.imported[8200227]=true; pfCoA.friendText[8200227]=true
pfCoA.extra[8200227]={[24]=1}
pfDB["quests"]["data"][8200228]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18128}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200228]=nil end
pfCoA.imported[8200228]=true; pfCoA.friendText[8200228]=true
pfCoA.extra[8200228]={[24]=1}
pfDB["quests"]["data"][8200229]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18129}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200229]=nil end
pfCoA.imported[8200229]=true; pfCoA.friendText[8200229]=true
pfCoA.extra[8200229]={[24]=1}
pfDB["quests"]["data"][8200230]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18130}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200230]=nil end
pfCoA.imported[8200230]=true; pfCoA.friendText[8200230]=true
pfCoA.extra[8200230]={[24]=1}
pfDB["quests"]["data"][8200231]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18131}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200231]=nil end
pfCoA.imported[8200231]=true; pfCoA.friendText[8200231]=true
pfCoA.extra[8200231]={[24]=1}
pfDB["quests"]["data"][8200232]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18132}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200232]=nil end
pfCoA.imported[8200232]=true; pfCoA.friendText[8200232]=true
pfCoA.extra[8200232]={[24]=1}
pfDB["quests"]["data"][8200233]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18133}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200233]=nil end
pfCoA.imported[8200233]=true; pfCoA.friendText[8200233]=true
pfCoA.extra[8200233]={[24]=1}
pfDB["quests"]["data"][8200234]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18134}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200234]=nil end
pfCoA.imported[8200234]=true; pfCoA.friendText[8200234]=true
pfCoA.extra[8200234]={[24]=1}
pfDB["quests"]["data"][8200235]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18135}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200235]=nil end
pfCoA.imported[8200235]=true; pfCoA.friendText[8200235]=true
pfCoA.extra[8200235]={[24]=1}
pfDB["quests"]["data"][8200236]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18136}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200236]=nil end
pfCoA.imported[8200236]=true; pfCoA.friendText[8200236]=true
pfCoA.extra[8200236]={[24]=1}
pfDB["quests"]["data"][8200237]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18137}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200237]=nil end
pfCoA.imported[8200237]=true; pfCoA.friendText[8200237]=true
pfCoA.extra[8200237]={[24]=1}
pfDB["quests"]["data"][8200238]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18138}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200238]=nil end
pfCoA.imported[8200238]=true; pfCoA.friendText[8200238]=true
pfCoA.extra[8200238]={[24]=1}
pfDB["quests"]["data"][8200239]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18205}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200239]=nil end
pfCoA.imported[8200239]=true; pfCoA.friendText[8200239]=true
pfCoA.extra[8200239]={[24]=1}
pfDB["quests"]["data"][8200240]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18212}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200240]=nil end
pfCoA.imported[8200240]=true; pfCoA.friendText[8200240]=true
pfCoA.extra[8200240]={[24]=1}
pfDB["quests"]["data"][8200241]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18213}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200241]=nil end
pfCoA.imported[8200241]=true; pfCoA.friendText[8200241]=true
pfCoA.extra[8200241]={[24]=1}
pfDB["quests"]["data"][8200242]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18214}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200242]=nil end
pfCoA.imported[8200242]=true; pfCoA.friendText[8200242]=true
pfCoA.extra[8200242]={[24]=1}
pfDB["quests"]["data"][8200243]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18220}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200243]=nil end
pfCoA.imported[8200243]=true; pfCoA.friendText[8200243]=true
pfCoA.extra[8200243]={[24]=1}
pfDB["quests"]["data"][8200244]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18289}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200244]=nil end
pfCoA.imported[8200244]=true; pfCoA.friendText[8200244]=true
pfCoA.extra[8200244]={[24]=1}
pfDB["quests"]["data"][8200245]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18334}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200245]=nil end
pfCoA.imported[8200245]=true; pfCoA.friendText[8200245]=true
pfCoA.extra[8200245]={[24]=1}
pfDB["quests"]["data"][8200246]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18437}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200246]=nil end
pfCoA.imported[8200246]=true; pfCoA.friendText[8200246]=true
pfCoA.extra[8200246]={[24]=1}
pfDB["quests"]["data"][8200247]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18460}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200247]=nil end
pfCoA.imported[8200247]=true; pfCoA.friendText[8200247]=true
pfCoA.extra[8200247]={[24]=1}
pfDB["quests"]["data"][8200248]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18461}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200248]=nil end
pfCoA.imported[8200248]=true; pfCoA.friendText[8200248]=true
pfCoA.extra[8200248]={[24]=1}
pfDB["quests"]["data"][8200249]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18463}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200249]=nil end
pfCoA.imported[8200249]=true; pfCoA.friendText[8200249]=true
pfCoA.extra[8200249]={[24]=1}
pfDB["quests"]["data"][8200250]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18464}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200250]=nil end
pfCoA.imported[8200250]=true; pfCoA.friendText[8200250]=true
pfCoA.extra[8200250]={[24]=1}
pfDB["quests"]["data"][8200251]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18465}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200251]=nil end
pfCoA.imported[8200251]=true; pfCoA.friendText[8200251]=true
pfCoA.extra[8200251]={[24]=1}
pfDB["quests"]["data"][8200252]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18466}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200252]=nil end
pfCoA.imported[8200252]=true; pfCoA.friendText[8200252]=true
pfCoA.extra[8200252]={[24]=1}
pfDB["quests"]["data"][8200253]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18467}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200253]=nil end
pfCoA.imported[8200253]=true; pfCoA.friendText[8200253]=true
pfCoA.extra[8200253]={[24]=1}
pfDB["quests"]["data"][8200254]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18468}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200254]=nil end
pfCoA.imported[8200254]=true; pfCoA.friendText[8200254]=true
pfCoA.extra[8200254]={[24]=1}
pfDB["quests"]["data"][8200255]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18469}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200255]=nil end
pfCoA.imported[8200255]=true; pfCoA.friendText[8200255]=true
pfCoA.extra[8200255]={[24]=1}
pfDB["quests"]["data"][8200256]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18470}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200256]=nil end
pfCoA.imported[8200256]=true; pfCoA.friendText[8200256]=true
pfCoA.extra[8200256]={[24]=1}
pfDB["quests"]["data"][8200257]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18476}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200257]=nil end
pfCoA.imported[8200257]=true; pfCoA.friendText[8200257]=true
pfCoA.extra[8200257]={[24]=1}
pfDB["quests"]["data"][8200258]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18477}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200258]=nil end
pfCoA.imported[8200258]=true; pfCoA.friendText[8200258]=true
pfCoA.extra[8200258]={[24]=1}
pfDB["quests"]["data"][8200259]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18661}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200259]=nil end
pfCoA.imported[8200259]=true; pfCoA.friendText[8200259]=true
pfCoA.extra[8200259]={[24]=1}
pfDB["quests"]["data"][8200260]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18750}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200260]=nil end
pfCoA.imported[8200260]=true; pfCoA.friendText[8200260]=true
pfCoA.extra[8200260]={[24]=1}
pfDB["quests"]["data"][8200261]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18827}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200261]=nil end
pfCoA.imported[8200261]=true; pfCoA.friendText[8200261]=true
pfCoA.extra[8200261]={[24]=1}
pfDB["quests"]["data"][8200262]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18858}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200262]=nil end
pfCoA.imported[8200262]=true; pfCoA.friendText[8200262]=true
pfCoA.extra[8200262]={[24]=1}
pfDB["quests"]["data"][8200263]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18859}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200263]=nil end
pfCoA.imported[8200263]=true; pfCoA.friendText[8200263]=true
pfCoA.extra[8200263]={[24]=1}
pfDB["quests"]["data"][8200264]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18860}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200264]=nil end
pfCoA.imported[8200264]=true; pfCoA.friendText[8200264]=true
pfCoA.extra[8200264]={[24]=1}
pfDB["quests"]["data"][8200265]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18864}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200265]=nil end
pfCoA.imported[8200265]=true; pfCoA.friendText[8200265]=true
pfCoA.extra[8200265]={[24]=1}
pfDB["quests"]["data"][8200266]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18865}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200266]=nil end
pfCoA.imported[8200266]=true; pfCoA.friendText[8200266]=true
pfCoA.extra[8200266]={[24]=1}
pfDB["quests"]["data"][8200267]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18866}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200267]=nil end
pfCoA.imported[8200267]=true; pfCoA.friendText[8200267]=true
pfCoA.extra[8200267]={[24]=1}
pfDB["quests"]["data"][8200268]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18867}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200268]=nil end
pfCoA.imported[8200268]=true; pfCoA.friendText[8200268]=true
pfCoA.extra[8200268]={[24]=1}
pfDB["quests"]["data"][8200269]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18869}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200269]=nil end
pfCoA.imported[8200269]=true; pfCoA.friendText[8200269]=true
pfCoA.extra[8200269]={[24]=1}
pfDB["quests"]["data"][8200270]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18870}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200270]=nil end
pfCoA.imported[8200270]=true; pfCoA.friendText[8200270]=true
pfCoA.extra[8200270]={[24]=1}
pfDB["quests"]["data"][8200271]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18872}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200271]=nil end
pfCoA.imported[8200271]=true; pfCoA.friendText[8200271]=true
pfCoA.extra[8200271]={[24]=1}
pfDB["quests"]["data"][8200272]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18873}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200272]=nil end
pfCoA.imported[8200272]=true; pfCoA.friendText[8200272]=true
pfCoA.extra[8200272]={[24]=1}
pfDB["quests"]["data"][8200273]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18877}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200273]=nil end
pfCoA.imported[8200273]=true; pfCoA.friendText[8200273]=true
pfCoA.extra[8200273]={[24]=1}
pfDB["quests"]["data"][8200274]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18879}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200274]=nil end
pfCoA.imported[8200274]=true; pfCoA.friendText[8200274]=true
pfCoA.extra[8200274]={[24]=1}
pfDB["quests"]["data"][8200275]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18880}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200275]=nil end
pfCoA.imported[8200275]=true; pfCoA.friendText[8200275]=true
pfCoA.extra[8200275]={[24]=1}
pfDB["quests"]["data"][8200276]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18881}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200276]=nil end
pfCoA.imported[8200276]=true; pfCoA.friendText[8200276]=true
pfCoA.extra[8200276]={[24]=1}
pfDB["quests"]["data"][8200277]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18882}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200277]=nil end
pfCoA.imported[8200277]=true; pfCoA.friendText[8200277]=true
pfCoA.extra[8200277]={[24]=1}
pfDB["quests"]["data"][8200278]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18883}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200278]=nil end
pfCoA.imported[8200278]=true; pfCoA.friendText[8200278]=true
pfCoA.extra[8200278]={[24]=1}
pfDB["quests"]["data"][8200279]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18884}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200279]=nil end
pfCoA.imported[8200279]=true; pfCoA.friendText[8200279]=true
pfCoA.extra[8200279]={[24]=1}
pfDB["quests"]["data"][8200280]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18964}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200280]=nil end
pfCoA.imported[8200280]=true; pfCoA.friendText[8200280]=true
pfCoA.extra[8200280]={[24]=1}
pfDB["quests"]["data"][8200281]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18975}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200281]=nil end
pfCoA.imported[8200281]=true; pfCoA.friendText[8200281]=true
pfCoA.extra[8200281]={[24]=1}
pfDB["quests"]["data"][8200282]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18978}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200282]=nil end
pfCoA.imported[8200282]=true; pfCoA.friendText[8200282]=true
pfCoA.extra[8200282]={[24]=1}
pfDB["quests"]["data"][8200283]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={18981}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200283]=nil end
pfCoA.imported[8200283]=true; pfCoA.friendText[8200283]=true
pfCoA.extra[8200283]={[24]=1}
pfDB["quests"]["data"][8200284]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19136}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200284]=nil end
pfCoA.imported[8200284]=true; pfCoA.friendText[8200284]=true
pfCoA.extra[8200284]={[24]=1}
pfDB["quests"]["data"][8200286]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19189}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200286]=nil end
pfCoA.imported[8200286]=true; pfCoA.friendText[8200286]=true
pfCoA.extra[8200286]={[24]=1}
pfDB["quests"]["data"][8200287]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19190}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200287]=nil end
pfCoA.imported[8200287]=true; pfCoA.friendText[8200287]=true
pfCoA.extra[8200287]={[24]=1}
pfDB["quests"]["data"][8200288]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19192}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200288]=nil end
pfCoA.imported[8200288]=true; pfCoA.friendText[8200288]=true
pfCoA.extra[8200288]={[24]=1}
pfDB["quests"]["data"][8200289]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19261}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200289]=nil end
pfCoA.imported[8200289]=true; pfCoA.friendText[8200289]=true
pfCoA.extra[8200289]={[24]=1}
pfDB["quests"]["data"][8200290]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19324}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200290]=nil end
pfCoA.imported[8200290]=true; pfCoA.friendText[8200290]=true
pfCoA.extra[8200290]={[24]=1}
pfDB["quests"]["data"][8200291]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19349}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200291]=nil end
pfCoA.imported[8200291]=true; pfCoA.friendText[8200291]=true
pfCoA.extra[8200291]={[24]=1}
pfDB["quests"]["data"][8200292]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19350}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200292]=nil end
pfCoA.imported[8200292]=true; pfCoA.friendText[8200292]=true
pfCoA.extra[8200292]={[24]=1}
pfDB["quests"]["data"][8200293]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19402}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200293]=nil end
pfCoA.imported[8200293]=true; pfCoA.friendText[8200293]=true
pfCoA.extra[8200293]={[24]=1}
pfDB["quests"]["data"][8200294]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19408}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200294]=nil end
pfCoA.imported[8200294]=true; pfCoA.friendText[8200294]=true
pfCoA.extra[8200294]={[24]=1}
pfDB["quests"]["data"][8200295]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19423}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200295]=nil end
pfCoA.imported[8200295]=true; pfCoA.friendText[8200295]=true
pfCoA.extra[8200295]={[24]=1}
pfDB["quests"]["data"][8200296]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19434}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200296]=nil end
pfCoA.imported[8200296]=true; pfCoA.friendText[8200296]=true
pfCoA.extra[8200296]={[24]=1}
pfDB["quests"]["data"][8200297]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19519}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200297]=nil end
pfCoA.imported[8200297]=true; pfCoA.friendText[8200297]=true
pfCoA.extra[8200297]={[24]=1}
pfDB["quests"]["data"][8200298]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19527}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200298]=nil end
pfCoA.imported[8200298]=true; pfCoA.friendText[8200298]=true
pfCoA.extra[8200298]={[24]=1}
pfDB["quests"]["data"][8200299]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19706}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200299]=nil end
pfCoA.imported[8200299]=true; pfCoA.friendText[8200299]=true
pfCoA.extra[8200299]={[24]=1}
pfDB["quests"]["data"][8200300]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19729}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200300]=nil end
pfCoA.imported[8200300]=true; pfCoA.friendText[8200300]=true
pfCoA.extra[8200300]={[24]=1}
pfDB["quests"]["data"][8200301]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19730}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200301]=nil end
pfCoA.imported[8200301]=true; pfCoA.friendText[8200301]=true
pfCoA.extra[8200301]={[24]=1}
pfDB["quests"]["data"][8200302]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19734}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200302]=nil end
pfCoA.imported[8200302]=true; pfCoA.friendText[8200302]=true
pfCoA.extra[8200302]={[24]=1}
pfDB["quests"]["data"][8200303]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19740}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200303]=nil end
pfCoA.imported[8200303]=true; pfCoA.friendText[8200303]=true
pfCoA.extra[8200303]={[24]=1}
pfDB["quests"]["data"][8200304]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19755}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200304]=nil end
pfCoA.imported[8200304]=true; pfCoA.friendText[8200304]=true
pfCoA.extra[8200304]={[24]=1}
pfDB["quests"]["data"][8200305]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19756}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200305]=nil end
pfCoA.imported[8200305]=true; pfCoA.friendText[8200305]=true
pfCoA.extra[8200305]={[24]=1}
pfDB["quests"]["data"][8200306]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19760}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200306]=nil end
pfCoA.imported[8200306]=true; pfCoA.friendText[8200306]=true
pfCoA.extra[8200306]={[24]=1}
pfDB["quests"]["data"][8200307]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19784}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200307]=nil end
pfCoA.imported[8200307]=true; pfCoA.friendText[8200307]=true
pfCoA.extra[8200307]={[24]=1}
pfDB["quests"]["data"][8200308]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19799}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200308]=nil end
pfCoA.imported[8200308]=true; pfCoA.friendText[8200308]=true
pfCoA.extra[8200308]={[24]=1}
pfDB["quests"]["data"][8200309]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19800}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200309]=nil end
pfCoA.imported[8200309]=true; pfCoA.friendText[8200309]=true
pfCoA.extra[8200309]={[24]=1}
pfDB["quests"]["data"][8200310]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19801}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200310]=nil end
pfCoA.imported[8200310]=true; pfCoA.friendText[8200310]=true
pfCoA.extra[8200310]={[24]=1}
pfDB["quests"]["data"][8200311]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19802}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200311]=nil end
pfCoA.imported[8200311]=true; pfCoA.friendText[8200311]=true
pfCoA.extra[8200311]={[24]=1}
pfDB["quests"]["data"][8200312]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19825}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200312]=nil end
pfCoA.imported[8200312]=true; pfCoA.friendText[8200312]=true
pfCoA.extra[8200312]={[24]=1}
pfDB["quests"]["data"][8200313]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19826}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200313]=nil end
pfCoA.imported[8200313]=true; pfCoA.friendText[8200313]=true
pfCoA.extra[8200313]={[24]=1}
pfDB["quests"]["data"][8200314]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19852}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200314]=nil end
pfCoA.imported[8200314]=true; pfCoA.friendText[8200314]=true
pfCoA.extra[8200314]={[24]=1}
pfDB["quests"]["data"][8200315]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19853}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200315]=nil end
pfCoA.imported[8200315]=true; pfCoA.friendText[8200315]=true
pfCoA.extra[8200315]={[24]=1}
pfDB["quests"]["data"][8200316]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19881}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200316]=nil end
pfCoA.imported[8200316]=true; pfCoA.friendText[8200316]=true
pfCoA.extra[8200316]={[24]=1}
pfDB["quests"]["data"][8200317]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19960}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200317]=nil end
pfCoA.imported[8200317]=true; pfCoA.friendText[8200317]=true
pfCoA.extra[8200317]={[24]=1}
pfDB["quests"]["data"][8200318]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19961}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200318]=nil end
pfCoA.imported[8200318]=true; pfCoA.friendText[8200318]=true
pfCoA.extra[8200318]={[24]=1}
pfDB["quests"]["data"][8200319]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19973}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200319]=nil end
pfCoA.imported[8200319]=true; pfCoA.friendText[8200319]=true
pfCoA.extra[8200319]={[24]=1}
pfDB["quests"]["data"][8200320]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={19979}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200320]=nil end
pfCoA.imported[8200320]=true; pfCoA.friendText[8200320]=true
pfCoA.extra[8200320]={[24]=1}
pfDB["quests"]["data"][8200321]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20058}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200321]=nil end
pfCoA.imported[8200321]=true; pfCoA.friendText[8200321]=true
pfCoA.extra[8200321]={[24]=1}
pfDB["quests"]["data"][8200322]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20079}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200322]=nil end
pfCoA.imported[8200322]=true; pfCoA.friendText[8200322]=true
pfCoA.extra[8200322]={[24]=1}
pfDB["quests"]["data"][8200323]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20090}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200323]=nil end
pfCoA.imported[8200323]=true; pfCoA.friendText[8200323]=true
pfCoA.extra[8200323]={[24]=1}
pfDB["quests"]["data"][8200324]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20141}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200324]=nil end
pfCoA.imported[8200324]=true; pfCoA.friendText[8200324]=true
pfCoA.extra[8200324]={[24]=1}
pfDB["quests"]["data"][8200325]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20196}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200325]=nil end
pfCoA.imported[8200325]=true; pfCoA.friendText[8200325]=true
pfCoA.extra[8200325]={[24]=1}
pfDB["quests"]["data"][8200326]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20197}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200326]=nil end
pfCoA.imported[8200326]=true; pfCoA.friendText[8200326]=true
pfCoA.extra[8200326]={[24]=1}
pfDB["quests"]["data"][8200327]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20198}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200327]=nil end
pfCoA.imported[8200327]=true; pfCoA.friendText[8200327]=true
pfCoA.extra[8200327]={[24]=1}
pfDB["quests"]["data"][8200328]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20279}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200328]=nil end
pfCoA.imported[8200328]=true; pfCoA.friendText[8200328]=true
pfCoA.extra[8200328]={[24]=1}
pfDB["quests"]["data"][8200329]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20280}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200329]=nil end
pfCoA.imported[8200329]=true; pfCoA.friendText[8200329]=true
pfCoA.extra[8200329]={[24]=1}
pfDB["quests"]["data"][8200330]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20283}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200330]=nil end
pfCoA.imported[8200330]=true; pfCoA.friendText[8200330]=true
pfCoA.extra[8200330]={[24]=1}
pfDB["quests"]["data"][8200331]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20285}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200331]=nil end
pfCoA.imported[8200331]=true; pfCoA.friendText[8200331]=true
pfCoA.extra[8200331]={[24]=1}
pfDB["quests"]["data"][8200332]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20290}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200332]=nil end
pfCoA.imported[8200332]=true; pfCoA.friendText[8200332]=true
pfCoA.extra[8200332]={[24]=1}
pfDB["quests"]["data"][8200333]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20324}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200333]=nil end
pfCoA.imported[8200333]=true; pfCoA.friendText[8200333]=true
pfCoA.extra[8200333]={[24]=1}
pfDB["quests"]["data"][8200334]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20326}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200334]=nil end
pfCoA.imported[8200334]=true; pfCoA.friendText[8200334]=true
pfCoA.extra[8200334]={[24]=1}
pfDB["quests"]["data"][8200335]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20330}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200335]=nil end
pfCoA.imported[8200335]=true; pfCoA.friendText[8200335]=true
pfCoA.extra[8200335]={[24]=1}
pfDB["quests"]["data"][8200336]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20332}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200336]=nil end
pfCoA.imported[8200336]=true; pfCoA.friendText[8200336]=true
pfCoA.extra[8200336]={[24]=1}
pfDB["quests"]["data"][8200337]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20387}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200337]=nil end
pfCoA.imported[8200337]=true; pfCoA.friendText[8200337]=true
pfCoA.extra[8200337]={[24]=1}
pfDB["quests"]["data"][8200338]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20394}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200338]=nil end
pfCoA.imported[8200338]=true; pfCoA.friendText[8200338]=true
pfCoA.extra[8200338]={[24]=1}
pfDB["quests"]["data"][8200339]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20404}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200339]=nil end
pfCoA.imported[8200339]=true; pfCoA.friendText[8200339]=true
pfCoA.extra[8200339]={[24]=1}
pfDB["quests"]["data"][8200340]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20409}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200340]=nil end
pfCoA.imported[8200340]=true; pfCoA.friendText[8200340]=true
pfCoA.extra[8200340]={[24]=1}
pfDB["quests"]["data"][8200341]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20495}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200341]=nil end
pfCoA.imported[8200341]=true; pfCoA.friendText[8200341]=true
pfCoA.extra[8200341]={[24]=1}
pfDB["quests"]["data"][8200342]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20502}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200342]=nil end
pfCoA.imported[8200342]=true; pfCoA.friendText[8200342]=true
pfCoA.extra[8200342]={[24]=1}
pfDB["quests"]["data"][8200343]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20514}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200343]=nil end
pfCoA.imported[8200343]=true; pfCoA.friendText[8200343]=true
pfCoA.extra[8200343]={[24]=1}
pfDB["quests"]["data"][8200344]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20516}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200344]=nil end
pfCoA.imported[8200344]=true; pfCoA.friendText[8200344]=true
pfCoA.extra[8200344]={[24]=1}
pfDB["quests"]["data"][8200345]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20557}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200345]=nil end
pfCoA.imported[8200345]=true; pfCoA.friendText[8200345]=true
pfCoA.extra[8200345]={[24]=1}
pfDB["quests"]["data"][8200346]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20607}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200346]=nil end
pfCoA.imported[8200346]=true; pfCoA.friendText[8200346]=true
pfCoA.extra[8200346]={[24]=1}
pfDB["quests"]["data"][8200347]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20610}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200347]=nil end
pfCoA.imported[8200347]=true; pfCoA.friendText[8200347]=true
pfCoA.extra[8200347]={[24]=1}
pfDB["quests"]["data"][8200348]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20611}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200348]=nil end
pfCoA.imported[8200348]=true; pfCoA.friendText[8200348]=true
pfCoA.extra[8200348]={[24]=1}
pfDB["quests"]["data"][8200349]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20634}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200349]=nil end
pfCoA.imported[8200349]=true; pfCoA.friendText[8200349]=true
pfCoA.extra[8200349]={[24]=1}
pfDB["quests"]["data"][8200350]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20671}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200350]=nil end
pfCoA.imported[8200350]=true; pfCoA.friendText[8200350]=true
pfCoA.extra[8200350]={[24]=1}
pfDB["quests"]["data"][8200351]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20673}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200351]=nil end
pfCoA.imported[8200351]=true; pfCoA.friendText[8200351]=true
pfCoA.extra[8200351]={[24]=1}
pfDB["quests"]["data"][8200352]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20713}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200352]=nil end
pfCoA.imported[8200352]=true; pfCoA.friendText[8200352]=true
pfCoA.extra[8200352]={[24]=1}
pfDB["quests"]["data"][8200353]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20714}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200353]=nil end
pfCoA.imported[8200353]=true; pfCoA.friendText[8200353]=true
pfCoA.extra[8200353]={[24]=1}
pfDB["quests"]["data"][8200354]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20728}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200354]=nil end
pfCoA.imported[8200354]=true; pfCoA.friendText[8200354]=true
pfCoA.extra[8200354]={[24]=1}
pfDB["quests"]["data"][8200355]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20747}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200355]=nil end
pfCoA.imported[8200355]=true; pfCoA.friendText[8200355]=true
pfCoA.extra[8200355]={[24]=1}
pfDB["quests"]["data"][8200356]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20748}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200356]=nil end
pfCoA.imported[8200356]=true; pfCoA.friendText[8200356]=true
pfCoA.extra[8200356]={[24]=1}
pfDB["quests"]["data"][8200357]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20749}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200357]=nil end
pfCoA.imported[8200357]=true; pfCoA.friendText[8200357]=true
pfCoA.extra[8200357]={[24]=1}
pfDB["quests"]["data"][8200358]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20751}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200358]=nil end
pfCoA.imported[8200358]=true; pfCoA.friendText[8200358]=true
pfCoA.extra[8200358]={[24]=1}
pfDB["quests"]["data"][8200359]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20773}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200359]=nil end
pfCoA.imported[8200359]=true; pfCoA.friendText[8200359]=true
pfCoA.extra[8200359]={[24]=1}
pfDB["quests"]["data"][8200360]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20774}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200360]=nil end
pfCoA.imported[8200360]=true; pfCoA.friendText[8200360]=true
pfCoA.extra[8200360]={[24]=1}
pfDB["quests"]["data"][8200361]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20777}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200361]=nil end
pfCoA.imported[8200361]=true; pfCoA.friendText[8200361]=true
pfCoA.extra[8200361]={[24]=1}
pfDB["quests"]["data"][8200362]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20887}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200362]=nil end
pfCoA.imported[8200362]=true; pfCoA.friendText[8200362]=true
pfCoA.extra[8200362]={[24]=1}
pfDB["quests"]["data"][8200363]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20924}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200363]=nil end
pfCoA.imported[8200363]=true; pfCoA.friendText[8200363]=true
pfCoA.extra[8200363]={[24]=1}
pfDB["quests"]["data"][8200364]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20925}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200364]=nil end
pfCoA.imported[8200364]=true; pfCoA.friendText[8200364]=true
pfCoA.extra[8200364]={[24]=1}
pfDB["quests"]["data"][8200365]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20928}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200365]=nil end
pfCoA.imported[8200365]=true; pfCoA.friendText[8200365]=true
pfCoA.extra[8200365]={[24]=1}
pfDB["quests"]["data"][8200366]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20929}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200366]=nil end
pfCoA.imported[8200366]=true; pfCoA.friendText[8200366]=true
pfCoA.extra[8200366]={[24]=1}
pfDB["quests"]["data"][8200367]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20930}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200367]=nil end
pfCoA.imported[8200367]=true; pfCoA.friendText[8200367]=true
pfCoA.extra[8200367]={[24]=1}
pfDB["quests"]["data"][8200368]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20934}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200368]=nil end
pfCoA.imported[8200368]=true; pfCoA.friendText[8200368]=true
pfCoA.extra[8200368]={[24]=1}
pfDB["quests"]["data"][8200369]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20987}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200369]=nil end
pfCoA.imported[8200369]=true; pfCoA.friendText[8200369]=true
pfCoA.extra[8200369]={[24]=1}
pfDB["quests"]["data"][8200370]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={20998}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200370]=nil end
pfCoA.imported[8200370]=true; pfCoA.friendText[8200370]=true
pfCoA.extra[8200370]={[24]=1}
pfDB["quests"]["data"][8200371]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21004}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200371]=nil end
pfCoA.imported[8200371]=true; pfCoA.friendText[8200371]=true
pfCoA.extra[8200371]={[24]=1}
pfDB["quests"]["data"][8200372]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21021}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200372]=nil end
pfCoA.imported[8200372]=true; pfCoA.friendText[8200372]=true
pfCoA.extra[8200372]={[24]=1}
pfDB["quests"]["data"][8200373]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21022}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200373]=nil end
pfCoA.imported[8200373]=true; pfCoA.friendText[8200373]=true
pfCoA.extra[8200373]={[24]=1}
pfDB["quests"]["data"][8200374]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21033}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200374]=nil end
pfCoA.imported[8200374]=true; pfCoA.friendText[8200374]=true
pfCoA.extra[8200374]={[24]=1}
pfDB["quests"]["data"][8200375]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21040}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200375]=nil end
pfCoA.imported[8200375]=true; pfCoA.friendText[8200375]=true
pfCoA.extra[8200375]={[24]=1}
pfDB["quests"]["data"][8200376]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21042}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200376]=nil end
pfCoA.imported[8200376]=true; pfCoA.friendText[8200376]=true
pfCoA.extra[8200376]={[24]=1}
pfDB["quests"]["data"][8200377]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21050}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200377]=nil end
pfCoA.imported[8200377]=true; pfCoA.friendText[8200377]=true
pfCoA.extra[8200377]={[24]=1}
pfDB["quests"]["data"][8200378]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21058}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200378]=nil end
pfCoA.imported[8200378]=true; pfCoA.friendText[8200378]=true
pfCoA.extra[8200378]={[24]=1}
pfDB["quests"]["data"][8200379]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21059}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200379]=nil end
pfCoA.imported[8200379]=true; pfCoA.friendText[8200379]=true
pfCoA.extra[8200379]={[24]=1}
pfDB["quests"]["data"][8200380]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21060}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200380]=nil end
pfCoA.imported[8200380]=true; pfCoA.friendText[8200380]=true
pfCoA.extra[8200380]={[24]=1}
pfDB["quests"]["data"][8200381]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21061}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200381]=nil end
pfCoA.imported[8200381]=true; pfCoA.friendText[8200381]=true
pfCoA.extra[8200381]={[24]=1}
pfDB["quests"]["data"][8200382]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21108}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200382]=nil end
pfCoA.imported[8200382]=true; pfCoA.friendText[8200382]=true
pfCoA.extra[8200382]={[24]=1}
pfDB["quests"]["data"][8200383]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21123}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200383]=nil end
pfCoA.imported[8200383]=true; pfCoA.friendText[8200383]=true
pfCoA.extra[8200383]={[24]=1}
pfDB["quests"]["data"][8200384]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21124}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200384]=nil end
pfCoA.imported[8200384]=true; pfCoA.friendText[8200384]=true
pfCoA.extra[8200384]={[24]=1}
pfDB["quests"]["data"][8200385]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21198}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200385]=nil end
pfCoA.imported[8200385]=true; pfCoA.friendText[8200385]=true
pfCoA.extra[8200385]={[24]=1}
pfDB["quests"]["data"][8200386]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21200}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200386]=nil end
pfCoA.imported[8200386]=true; pfCoA.friendText[8200386]=true
pfCoA.extra[8200386]={[24]=1}
pfDB["quests"]["data"][8200387]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21314}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200387]=nil end
pfCoA.imported[8200387]=true; pfCoA.friendText[8200387]=true
pfCoA.extra[8200387]={[24]=1}
pfDB["quests"]["data"][8200388]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21324}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200388]=nil end
pfCoA.imported[8200388]=true; pfCoA.friendText[8200388]=true
pfCoA.extra[8200388]={[24]=1}
pfDB["quests"]["data"][8200389]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21326}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200389]=nil end
pfCoA.imported[8200389]=true; pfCoA.friendText[8200389]=true
pfCoA.extra[8200389]={[24]=1}
pfDB["quests"]["data"][8200390]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21337}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200390]=nil end
pfCoA.imported[8200390]=true; pfCoA.friendText[8200390]=true
pfCoA.extra[8200390]={[24]=1}
pfDB["quests"]["data"][8200391]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21385}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200391]=nil end
pfCoA.imported[8200391]=true; pfCoA.friendText[8200391]=true
pfCoA.extra[8200391]={[24]=1}
pfDB["quests"]["data"][8200392]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21386}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200392]=nil end
pfCoA.imported[8200392]=true; pfCoA.friendText[8200392]=true
pfCoA.extra[8200392]={[24]=1}
pfDB["quests"]["data"][8200393]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21387}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200393]=nil end
pfCoA.imported[8200393]=true; pfCoA.friendText[8200393]=true
pfCoA.extra[8200393]={[24]=1}
pfDB["quests"]["data"][8200394]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21408}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200394]=nil end
pfCoA.imported[8200394]=true; pfCoA.friendText[8200394]=true
pfCoA.extra[8200394]={[24]=1}
pfDB["quests"]["data"][8200395]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21450}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200395]=nil end
pfCoA.imported[8200395]=true; pfCoA.friendText[8200395]=true
pfCoA.extra[8200395]={[24]=1}
pfDB["quests"]["data"][8200396]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21462}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200396]=nil end
pfCoA.imported[8200396]=true; pfCoA.friendText[8200396]=true
pfCoA.extra[8200396]={[24]=1}
pfDB["quests"]["data"][8200397]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21516}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200397]=nil end
pfCoA.imported[8200397]=true; pfCoA.friendText[8200397]=true
pfCoA.extra[8200397]={[24]=1}
pfDB["quests"]["data"][8200398]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21519}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200398]=nil end
pfCoA.imported[8200398]=true; pfCoA.friendText[8200398]=true
pfCoA.extra[8200398]={[24]=1}
pfDB["quests"]["data"][8200399]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21520}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200399]=nil end
pfCoA.imported[8200399]=true; pfCoA.friendText[8200399]=true
pfCoA.extra[8200399]={[24]=1}
pfDB["quests"]["data"][8200400]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21636}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200400]=nil end
pfCoA.imported[8200400]=true; pfCoA.friendText[8200400]=true
pfCoA.extra[8200400]={[24]=1}
pfDB["quests"]["data"][8200401]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21651}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200401]=nil end
pfCoA.imported[8200401]=true; pfCoA.friendText[8200401]=true
pfCoA.extra[8200401]={[24]=1}
pfDB["quests"]["data"][8200402]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21656}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200402]=nil end
pfCoA.imported[8200402]=true; pfCoA.friendText[8200402]=true
pfCoA.extra[8200402]={[24]=1}
pfDB["quests"]["data"][8200403]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21721}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200403]=nil end
pfCoA.imported[8200403]=true; pfCoA.friendText[8200403]=true
pfCoA.extra[8200403]={[24]=1}
pfDB["quests"]["data"][8200404]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21722}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200404]=nil end
pfCoA.imported[8200404]=true; pfCoA.friendText[8200404]=true
pfCoA.extra[8200404]={[24]=1}
pfDB["quests"]["data"][8200405]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21723}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200405]=nil end
pfCoA.imported[8200405]=true; pfCoA.friendText[8200405]=true
pfCoA.extra[8200405]={[24]=1}
pfDB["quests"]["data"][8200406]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21728}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200406]=nil end
pfCoA.imported[8200406]=true; pfCoA.friendText[8200406]=true
pfCoA.extra[8200406]={[24]=1}
pfDB["quests"]["data"][8200407]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=71,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21763}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200407]=nil end
pfCoA.imported[8200407]=true; pfCoA.friendText[8200407]=true
pfCoA.extra[8200407]={[24]=1}
pfDB["quests"]["data"][8200408]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21784}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200408]=nil end
pfCoA.imported[8200408]=true; pfCoA.friendText[8200408]=true
pfCoA.extra[8200408]={[24]=1}
pfDB["quests"]["data"][8200409]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=71,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21787}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200409]=nil end
pfCoA.imported[8200409]=true; pfCoA.friendText[8200409]=true
pfCoA.extra[8200409]={[24]=1}
pfDB["quests"]["data"][8200410]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21788}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200410]=nil end
pfCoA.imported[8200410]=true; pfCoA.friendText[8200410]=true
pfCoA.extra[8200410]={[24]=1}
pfDB["quests"]["data"][8200411]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21795}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200411]=nil end
pfCoA.imported[8200411]=true; pfCoA.friendText[8200411]=true
pfCoA.extra[8200411]={[24]=1}
pfDB["quests"]["data"][8200412]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21802}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200412]=nil end
pfCoA.imported[8200412]=true; pfCoA.friendText[8200412]=true
pfCoA.extra[8200412]={[24]=1}
pfDB["quests"]["data"][8200413]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21804}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200413]=nil end
pfCoA.imported[8200413]=true; pfCoA.friendText[8200413]=true
pfCoA.extra[8200413]={[24]=1}
pfDB["quests"]["data"][8200414]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21808}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200414]=nil end
pfCoA.imported[8200414]=true; pfCoA.friendText[8200414]=true
pfCoA.extra[8200414]={[24]=1}
pfDB["quests"]["data"][8200415]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21815}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200415]=nil end
pfCoA.imported[8200415]=true; pfCoA.friendText[8200415]=true
pfCoA.extra[8200415]={[24]=1}
pfDB["quests"]["data"][8200416]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21816}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200416]=nil end
pfCoA.imported[8200416]=true; pfCoA.friendText[8200416]=true
pfCoA.extra[8200416]={[24]=1}
pfDB["quests"]["data"][8200417]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21839}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200417]=nil end
pfCoA.imported[8200417]=true; pfCoA.friendText[8200417]=true
pfCoA.extra[8200417]={[24]=1}
pfDB["quests"]["data"][8200418]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21854}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200418]=nil end
pfCoA.imported[8200418]=true; pfCoA.friendText[8200418]=true
pfCoA.extra[8200418]={[24]=1}
pfDB["quests"]["data"][8200419]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21864}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200419]=nil end
pfCoA.imported[8200419]=true; pfCoA.friendText[8200419]=true
pfCoA.extra[8200419]={[24]=1}
pfDB["quests"]["data"][8200420]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21878}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200420]=nil end
pfCoA.imported[8200420]=true; pfCoA.friendText[8200420]=true
pfCoA.extra[8200420]={[24]=1}
pfDB["quests"]["data"][8200421]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21879}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200421]=nil end
pfCoA.imported[8200421]=true; pfCoA.friendText[8200421]=true
pfCoA.extra[8200421]={[24]=1}
pfDB["quests"]["data"][8200422]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21901}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200422]=nil end
pfCoA.imported[8200422]=true; pfCoA.friendText[8200422]=true
pfCoA.extra[8200422]={[24]=1}
pfDB["quests"]["data"][8200423]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={21923}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200423]=nil end
pfCoA.imported[8200423]=true; pfCoA.friendText[8200423]=true
pfCoA.extra[8200423]={[24]=1}
pfDB["quests"]["data"][8200424]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22044}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200424]=nil end
pfCoA.imported[8200424]=true; pfCoA.friendText[8200424]=true
pfCoA.extra[8200424]={[24]=1}
pfDB["quests"]["data"][8200425]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22045}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200425]=nil end
pfCoA.imported[8200425]=true; pfCoA.friendText[8200425]=true
pfCoA.extra[8200425]={[24]=1}
pfDB["quests"]["data"][8200426]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22052}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200426]=nil end
pfCoA.imported[8200426]=true; pfCoA.friendText[8200426]=true
pfCoA.extra[8200426]={[24]=1}
pfDB["quests"]["data"][8200427]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22095}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200427]=nil end
pfCoA.imported[8200427]=true; pfCoA.friendText[8200427]=true
pfCoA.extra[8200427]={[24]=1}
pfDB["quests"]["data"][8200428]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22100}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200428]=nil end
pfCoA.imported[8200428]=true; pfCoA.friendText[8200428]=true
pfCoA.extra[8200428]={[24]=1}
pfDB["quests"]["data"][8200429]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22105}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200429]=nil end
pfCoA.imported[8200429]=true; pfCoA.friendText[8200429]=true
pfCoA.extra[8200429]={[24]=1}
pfDB["quests"]["data"][8200430]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22123}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200430]=nil end
pfCoA.imported[8200430]=true; pfCoA.friendText[8200430]=true
pfCoA.extra[8200430]={[24]=1}
pfDB["quests"]["data"][8200431]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22180}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200431]=nil end
pfCoA.imported[8200431]=true; pfCoA.friendText[8200431]=true
pfCoA.extra[8200431]={[24]=1}
pfDB["quests"]["data"][8200432]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22181}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200432]=nil end
pfCoA.imported[8200432]=true; pfCoA.friendText[8200432]=true
pfCoA.extra[8200432]={[24]=1}
pfDB["quests"]["data"][8200433]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22195}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200433]=nil end
pfCoA.imported[8200433]=true; pfCoA.friendText[8200433]=true
pfCoA.extra[8200433]={[24]=1}
pfDB["quests"]["data"][8200434]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=71,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22204}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200434]=nil end
pfCoA.imported[8200434]=true; pfCoA.friendText[8200434]=true
pfCoA.extra[8200434]={[24]=1}
pfDB["quests"]["data"][8200435]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22244}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200435]=nil end
pfCoA.imported[8200435]=true; pfCoA.friendText[8200435]=true
pfCoA.extra[8200435]={[24]=1}
pfDB["quests"]["data"][8200437]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22265}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200437]=nil end
pfCoA.imported[8200437]=true; pfCoA.friendText[8200437]=true
pfCoA.extra[8200437]={[24]=1}
pfDB["quests"]["data"][8200438]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22291}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200438]=nil end
pfCoA.imported[8200438]=true; pfCoA.friendText[8200438]=true
pfCoA.extra[8200438]={[24]=1}
pfDB["quests"]["data"][8200439]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=71,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22298}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200439]=nil end
pfCoA.imported[8200439]=true; pfCoA.friendText[8200439]=true
pfCoA.extra[8200439]={[24]=1}
pfDB["quests"]["data"][8200440]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22307}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200440]=nil end
pfCoA.imported[8200440]=true; pfCoA.friendText[8200440]=true
pfCoA.extra[8200440]={[24]=1}
pfDB["quests"]["data"][8200441]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22309}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200441]=nil end
pfCoA.imported[8200441]=true; pfCoA.friendText[8200441]=true
pfCoA.extra[8200441]={[24]=1}
pfDB["quests"]["data"][8200442]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22310}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200442]=nil end
pfCoA.imported[8200442]=true; pfCoA.friendText[8200442]=true
pfCoA.extra[8200442]={[24]=1}
pfDB["quests"]["data"][8200443]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22311}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200443]=nil end
pfCoA.imported[8200443]=true; pfCoA.friendText[8200443]=true
pfCoA.extra[8200443]={[24]=1}
pfDB["quests"]["data"][8200444]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22313}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200444]=nil end
pfCoA.imported[8200444]=true; pfCoA.friendText[8200444]=true
pfCoA.extra[8200444]={[24]=1}
pfDB["quests"]["data"][8200445]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22323}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200445]=nil end
pfCoA.imported[8200445]=true; pfCoA.friendText[8200445]=true
pfCoA.extra[8200445]={[24]=1}
pfDB["quests"]["data"][8200446]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22394}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200446]=nil end
pfCoA.imported[8200446]=true; pfCoA.friendText[8200446]=true
pfCoA.extra[8200446]={[24]=1}
pfDB["quests"]["data"][8200447]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22807}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200447]=nil end
pfCoA.imported[8200447]=true; pfCoA.friendText[8200447]=true
pfCoA.extra[8200447]={[24]=1}
pfDB["quests"]["data"][8200448]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22859}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200448]=nil end
pfCoA.imported[8200448]=true; pfCoA.friendText[8200448]=true
pfCoA.extra[8200448]={[24]=1}
pfDB["quests"]["data"][8200449]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={22181}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200449]=nil end
pfCoA.imported[8200449]=true; pfCoA.friendText[8200449]=true
pfCoA.extra[8200449]={[24]=1}
pfDB["quests"]["data"][8200450]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={23020}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200450]=nil end
pfCoA.imported[8200450]=true; pfCoA.friendText[8200450]=true
pfCoA.extra[8200450]={[24]=1}
pfDB["quests"]["data"][8200451]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={23026}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200451]=nil end
pfCoA.imported[8200451]=true; pfCoA.friendText[8200451]=true
pfCoA.extra[8200451]={[24]=1}
pfDB["quests"]["data"][8200452]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={23051}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200452]=nil end
pfCoA.imported[8200452]=true; pfCoA.friendText[8200452]=true
pfCoA.extra[8200452]={[24]=1}
pfDB["quests"]["data"][8200453]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={23169}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200453]=nil end
pfCoA.imported[8200453]=true; pfCoA.friendText[8200453]=true
pfCoA.extra[8200453]={[24]=1}
pfDB["quests"]["data"][8200455]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={23219}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200455]=nil end
pfCoA.imported[8200455]=true; pfCoA.friendText[8200455]=true
pfCoA.extra[8200455]={[24]=1}
pfDB["quests"]["data"][8200456]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={23264}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200456]=nil end
pfCoA.imported[8200456]=true; pfCoA.friendText[8200456]=true
pfCoA.extra[8200456]={[24]=1}
pfDB["quests"]["data"][8200457]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={23326}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200457]=nil end
pfCoA.imported[8200457]=true; pfCoA.friendText[8200457]=true
pfCoA.extra[8200457]={[24]=1}
pfDB["quests"]["data"][8200458]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={23386}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200458]=nil end
pfCoA.imported[8200458]=true; pfCoA.friendText[8200458]=true
pfCoA.extra[8200458]={[24]=1}
pfDB["quests"]["data"][8200460]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={24919}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200460]=nil end
pfCoA.imported[8200460]=true; pfCoA.friendText[8200460]=true
pfCoA.extra[8200460]={[24]=1}
pfDB["quests"]["data"][8200461]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={24922}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200461]=nil end
pfCoA.imported[8200461]=true; pfCoA.friendText[8200461]=true
pfCoA.extra[8200461]={[24]=1}
pfDB["quests"]["data"][8200462]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={24999}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200462]=nil end
pfCoA.imported[8200462]=true; pfCoA.friendText[8200462]=true
pfCoA.extra[8200462]={[24]=1}
pfDB["quests"]["data"][8200463]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={25001}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200463]=nil end
pfCoA.imported[8200463]=true; pfCoA.friendText[8200463]=true
pfCoA.extra[8200463]={[24]=1}
pfDB["quests"]["data"][8200464]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=70,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={25002}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200464]=nil end
pfCoA.imported[8200464]=true; pfCoA.friendText[8200464]=true
pfCoA.extra[8200464]={[24]=1}
pfDB["quests"]["data"][8200465]={["end"]={["O"]={402000,402001,422000,1804480}},["lvl"]=70,["min"]=67,["start"]={["O"]={402000,402001,422000,1804480}},["obj"]={["U"]={25049}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][8200465]=nil end
pfCoA.imported[8200465]=true; pfCoA.friendText[8200465]=true
pfCoA.extra[8200465]={[24]=1}

-- New & updated CoA NPCs (coords, level, faction)
pfDB["units"]["data"][162704]={["coords"]={},["lvl"]="60",["rnk"]="3"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][162704]=nil end
pfDB["units"]["data"][162705]={["coords"]={},["fac"]="AH",["lvl"]="58-59"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][162705]=nil end
pfDB["units"]["data"][162716]={["coords"]={},["lvl"]="60",["rnk"]="3"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][162716]=nil end
pfDB["units"]["data"][162733]={["coords"]={},["lvl"]="59-60",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][162733]=nil end
pfDB["units"]["data"][162735]={["coords"]={},["lvl"]="59-60",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][162735]=nil end
pfDB["units"]["data"][162736]={["coords"]={},["lvl"]="59-60",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][162736]=nil end
pfDB["units"]["data"][162766]={["coords"]={},["lvl"]="59-60",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][162766]=nil end
pfDB["units"]["data"][162767]={["coords"]={},["lvl"]="59-60",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][162767]=nil end
pfDB["units"]["data"][162770]={["coords"]={},["lvl"]="59-60",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][162770]=nil end
pfDB["units"]["data"][162773]={["coords"]={},["lvl"]="59-60",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][162773]=nil end
pfDB["units"]["data"][162775]={["coords"]={},["lvl"]="59-60",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][162775]=nil end
pfDB["units"]["data"][162782]={["coords"]={},["lvl"]="59-60",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][162782]=nil end
pfDB["units"]["data"][162784]={["coords"]={},["lvl"]="59-60",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][162784]=nil end
pfDB["units"]["data"][162932]={["coords"]={},["fac"]="AH",["lvl"]="15"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][162932]=nil end
pfDB["units"]["data"][162933]={["coords"]={},["fac"]="AH",["lvl"]="58-59"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][162933]=nil end
pfDB["units"]["data"][162979]={["coords"]={},["lvl"]="59-60",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][162979]=nil end
pfDB["units"]["data"][162980]={["coords"]={},["lvl"]="59-60",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][162980]=nil end
pfDB["units"]["data"][162981]={["coords"]={},["lvl"]="58-59"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][162981]=nil end
pfDB["units"]["data"][162988]={["coords"]={},["lvl"]="59-60",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][162988]=nil end
pfDB["units"]["data"][164000]={["coords"]={{43.86,66.27,12,0}},["fac"]="AH",["lvl"]="35"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164000]=nil end
pfDB["units"]["data"][164001]={["coords"]={{82.34,28.32,1519,0}},["fac"]="A",["lvl"]="55"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164001]=nil end
pfDB["units"]["data"][164002]={["coords"]={{39.2,73.52,10302,0}},["fac"]="AH",["lvl"]="42"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164002]=nil end
pfDB["units"]["data"][164004]={["coords"]={{39.67,73.99,10302,0},{38.64,74.87,10302,0},{38.38,75.52,10302,0},{38,74.36,10302,0},{38.85,76.49,10302,0},{36.47,72.09,10302,0},{36.22,71.36,10302,0},{36.79,71.98,10302,0},{36.99,71.88,10302,0},{36.96,71.61,10302,0},{35.52,71.2,10302,0},{35.43,71.39,10302,0},{35.72,72.31,10302,0},{35.84,72.42,10302,0},{38,76.95,10302,0},{37.28,74.15,10302,0},{36.6,70.86,10302,0},{35.47,71.71,10302,0},{37.83,75.24,10302,0},{37.89,75.51,10302,0},{37.56,74.72,10302,0},{37.93,75.46,10302,0},{38.48,77.11,10302,0},{37.33,73.66,10302,0},{37.34,75.07,10302,0},{37.66,75.07,10302,0},{37.47,75.65,10302,0},{37.75,76.52,10302,0},{36.69,72.96,10302,0},{37.28,73.67,10302,0},{38.03,74.05,10302,0},{38.13,76.42,10302,0},{36.48,72.52,10302,0}},["lvl"]="17"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164004]=nil end
pfDB["units"]["data"][164005]={["coords"]={{26.07,51.2,10302,0}},["fac"]="A",["lvl"]="30",["rnk"]="3"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164005]=nil end
pfDB["units"]["data"][164006]={["coords"]={{26,50.8,10302,0}},["fac"]="AH",["lvl"]="60",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164006]=nil end
pfDB["units"]["data"][164007]={["coords"]={{61.18,31.23,1519,0}},["fac"]="AH",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164007]=nil end
pfDB["units"]["data"][164008]={["coords"]={{26.46,50.32,10302,0}},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164008]=nil end
pfDB["units"]["data"][164010]={["coords"]={{44.74,72.73,10302,0}},["fac"]="AH",["lvl"]="50"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164010]=nil end
pfDB["units"]["data"][164011]={["coords"]={{35.79,41.23,10302,0}},["fac"]="AH",["lvl"]="35"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164011]=nil end
pfDB["units"]["data"][164012]={["coords"]={{20.31,51.37,10302,0}},["fac"]="AH",["lvl"]="35"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164012]=nil end
pfDB["units"]["data"][164013]={["coords"]={{28.47,67.87,10302,0}},["fac"]="A",["lvl"]="45"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164013]=nil end
pfDB["units"]["data"][164014]={["coords"]={{27.73,47.38,10302,0}},["fac"]="AH",["lvl"]="54"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164014]=nil end
pfDB["units"]["data"][164015]={["coords"]={{40.37,85.39,10302,0}},["fac"]="A",["lvl"]="18"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164015]=nil end
pfDB["units"]["data"][164017]={["coords"]={{40.3,85.41,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164017]=nil end
pfDB["units"]["data"][164020]={["coords"]={{38.49,76.91,10302,0},{38.11,83.9,10302,0},{38.75,83.32,10302,0},{38.42,82.2,10302,0},{37.78,81.84,10302,0},{39.56,76.73,10302,0},{39.24,78.31,10302,0},{38.57,76.4,10302,0},{38.37,76.76,10302,0},{38.77,79.1,10302,0},{37.25,73.66,10302,0},{37.07,73.53,10302,0},{39.14,82.13,10302,0},{38.83,80.74,10302,0},{37.82,77.03,10302,0}},["lvl"]="17-18"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164020]=nil end
pfDB["units"]["data"][164021]={["coords"]={{37.05,75.84,10302,0},{37.11,74.77,10302,0},{38.18,74.09,10302,0},{38.27,74.84,10302,0},{38.32,74.77,10302,0},{37.58,73.85,10302,0},{38.41,78.28,10302,0},{37.39,76.99,10302,0},{37.02,74.42,10302,0}},["lvl"]="17-18"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164021]=nil end
pfDB["units"]["data"][164022]={["coords"]={{76.87,22.87,1519,0}},["fac"]="A",["lvl"]="16"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164022]=nil end
pfDB["units"]["data"][164023]={["coords"]={{82.58,19.39,1519,0},{80.48,16.91,1519,0},{78.21,15.92,1519,0},{77.3,13.34,1519,0},{73.39,29.62,1519,0},{72.4,28.42,1519,0},{77.13,16.58,1519,0},{75,13.44,1519,0},{78.39,27.6,1519,0},{74,26.02,1519,0},{74.22,22.84,1519,0},{75.82,25.05,1519,0},{79.1,24.45,1519,0},{79.68,21.2,1519,0},{78.35,21.42,1519,0},{76.41,29.25,1519,0},{82.54,15.38,1519,0},{83.56,16.13,1519,0},{84.57,21.65,1519,0},{51.48,87.89,10302,0},{50.03,87.2,10302,0},{48.33,87.38,10302,0}},["lvl"]="18-19"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164023]=nil end
pfDB["units"]["data"][164024]={["coords"]={{77.42,18.85,1519,0},{74.23,12.86,1519,0},{74.47,27.28,1519,0},{75.61,24.31,1519,0},{79.19,18.94,1519,0},{80.67,13.09,1519,0},{84.72,16.1,1519,0},{51.01,87.85,10302,0}},["lvl"]="18-19"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164024]=nil end
pfDB["units"]["data"][164025]={["coords"]={{76.15,18.96,1519,0}},["fac"]="A",["lvl"]="18"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164025]=nil end
pfDB["units"]["data"][164026]={["coords"]={{75.63,21.57,1519,0}},["fac"]="A",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164026]=nil end
pfDB["units"]["data"][164029]={["coords"]={{55.99,80.17,10302,0},{54.37,83.25,10302,0},{53.93,83.26,10302,0},{55.87,84.61,10302,0},{57.16,85,10302,0},{57.61,84.53,10302,0},{57.84,85.16,10302,0},{57.67,85.5,10302,0},{54.88,80.82,10302,0},{57.19,84.22,10302,0},{54.46,81.86,10302,0},{57.74,79.39,10302,0},{57.81,80.18,10302,0},{53.93,82.45,10302,0},{54.44,82.04,10302,0},{58.69,80.38,10302,0},{55.95,81.42,10302,0},{55.32,79.84,10302,0},{55.29,79.99,10302,0},{55.43,80.76,10302,0},{55.53,78.19,10302,0},{56.41,79.95,10302,0},{56.29,79.44,10302,0},{57.21,79.71,10302,0},{57,79.4,10302,0},{54.84,77.49,10302,0},{55.71,77.84,10302,0},{54.29,78.17,10302,0},{54.5,77.15,10302,0},{56.26,79.33,10302,0},{55.65,78.4,10302,0},{55.9,78.55,10302,0},{57.7,82.41,10302,0},{56.89,83.47,10302,0},{56.51,83.81,10302,0},{55.36,82.55,10302,0},{55.44,80.85,10302,0},{54.97,78.04,10302,0},{54.63,77.42,10302,0},{54.34,78.1,10302,0},{56.23,81.83,10302,0},{56.16,81.71,10302,0},{57.56,81.23,10302,0},{57.22,82.32,10302,0},{57.37,80.15,10302,0},{57.61,80.81,10302,0},{56.9,79.55,10302,0},{56.2,79.36,10302,0},{58.03,80.36,10302,0},{56.52,81.71,10302,0},{57.74,81.07,10302,0},{57.24,82.31,10302,0},{55.63,78.28,10302,0},{56.15,81.58,10302,0}},["lvl"]="18-19"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164029]=nil end
pfDB["units"]["data"][164032]={["coords"]={{49.9,78.04,10302,0}},["fac"]="AH",["lvl"]="39"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164032]=nil end
pfDB["units"]["data"][164033]={["coords"]={{40.38,51.05,10302,0},{43.37,50.54,10302,0},{45.21,46.51,10302,0}},["lvl"]="21-22"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164033]=nil end
pfDB["units"]["data"][164034]={["coords"]={{46.23,74,10302,0}},["fac"]="A",["lvl"]="23"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164034]=nil end
pfDB["units"]["data"][164035]={["coords"]={{44.66,75.54,10302,0}},["fac"]="A",["lvl"]="20"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164035]=nil end
pfDB["units"]["data"][164037]={["coords"]={{47.24,71.94,10302,0}},["fac"]="A",["lvl"]="24"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164037]=nil end
pfDB["units"]["data"][164038]={["coords"]={{27.89,69.08,10302,0}},["fac"]="A",["lvl"]="33"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164038]=nil end
pfDB["units"]["data"][164039]={["coords"]={{38.88,66.68,10302,0},{36.31,65.11,10302,0},{37.31,62.56,10302,0},{28.1,62.27,10302,0},{28.45,63.15,10302,0},{28.55,61.3,10302,0},{27.67,60.57,10302,0},{26.82,61.35,10302,0},{26.11,61.4,10302,0},{25.87,58.62,10302,0},{34.72,56.92,10302,0},{33.89,58.71,10302,0},{31.25,53.7,10302,0},{27.38,54.82,10302,0},{28.83,55.7,10302,0},{32.28,48.33,10302,0},{30.72,48.81,10302,0},{30.11,64.15,10302,0},{27.12,54.42,10302,0},{29.38,55.57,10302,0},{27.75,45.98,10302,0},{32.07,63.35,10302,0},{34.38,63.83,10302,0},{39.71,64.73,10302,0},{34.15,51.69,10302,0},{37.51,65.3,10302,0},{39.07,66.9,10302,0},{36.08,63.14,10302,0},{26.77,61.64,10302,0},{25.6,57.64,10302,0},{27.5,60.52,10302,0},{29.11,62.67,10302,0},{27.95,63.54,10302,0},{31.5,61.37,10302,0},{41.94,65.69,10302,0},{26.31,60.75,10302,0},{29.03,61.06,10302,0},{34.18,61.64,10302,0},{31.89,57.26,10302,0},{36.95,59.67,10302,0},{33.66,58.4,10302,0},{31.57,53.15,10302,0},{29.94,59.53,10302,0},{37.38,65.37,10302,0},{32.31,62.98,10302,0}},["lvl"]="18"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164039]=nil end
pfDB["units"]["data"][164040]={["coords"]={{35.63,60.93,10302,0}},["fac"]="A",["lvl"]="26"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164040]=nil end
pfDB["units"]["data"][164042]={["coords"]={{34.52,58.22,10302,0}},["fac"]="AH",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164042]=nil end
pfDB["units"]["data"][164043]={["coords"]={{31.68,55.21,10302,0},{30.9,55.25,10302,0},{30.33,54.78,10302,0},{29.85,53.23,10302,0},{29.28,53.84,10302,0},{27.86,55.13,10302,0},{27.72,52.9,10302,0},{28.16,53.19,10302,0},{27.08,53.37,10302,0},{27.4,54.14,10302,0},{28.93,55.3,10302,0},{28.38,55.27,10302,0},{30.33,53.98,10302,0},{29.91,53.54,10302,0},{27.9,54.73,10302,0}},["lvl"]="18-19"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164043]=nil end
pfDB["units"]["data"][164044]={["coords"]={{27.53,68.74,10302,0}},["fac"]="A",["lvl"]="27"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164044]=nil end
pfDB["units"]["data"][164045]={["coords"]={{43.29,58.16,10302,0}},["fac"]="A",["lvl"]="18"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164045]=nil end
pfDB["units"]["data"][164047]={["coords"]={{43.24,61.13,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164047]=nil end
pfDB["units"]["data"][164048]={["coords"]={{49.35,62.46,10302,0}},["lvl"]="21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164048]=nil end
pfDB["units"]["data"][164049]={["coords"]={{49.48,63.44,10302,0},{49.96,62.53,10302,0},{41.8,56.52,10302,0},{41.04,56.94,10302,0},{42.24,64.32,10302,0},{42.02,64.06,10302,0},{40.85,63.84,10302,0},{42.31,58.38,10302,0},{41.97,58.9,10302,0},{42.78,59.57,10302,0},{44,62.07,10302,0},{46.83,59.88,10302,0},{41.81,64.33,10302,0},{42.57,57.61,10302,0},{42.69,58.3,10302,0},{42.14,59.56,10302,0},{42.5,59.98,10302,0},{44.57,54.2,10302,0},{44.5,54.11,10302,0},{43.99,55.82,10302,0},{44.58,54.1,10302,0},{43.67,60.3,10302,0},{42.14,62.71,10302,0},{41.18,64.53,10302,0},{44.4,58.95,10302,0},{43.27,59.25,10302,0},{48.34,61.01,10302,0},{48.67,62.76,10302,0},{42.62,59.73,10302,0},{42.22,62.88,10302,0},{43.15,60.36,10302,0},{44.53,59.45,10302,0},{42.01,62.7,10302,0},{40.98,64.43,10302,0}},["lvl"]="18"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164049]=nil end
pfDB["units"]["data"][164050]={["coords"]={{39.8,67.15,10302,0}},["fac"]="AH",["lvl"]="19"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164050]=nil end
pfDB["units"]["data"][164051]={["coords"]={{26.87,71.84,10302,0},{27.14,71.69,10302,0},{27.24,71.85,10302,0},{26.19,71.3,10302,0},{26.6,70.22,10302,0},{26.43,69.98,10302,0},{28.49,71.5,10302,0},{27.99,71.99,10302,0},{27.09,72.49,10302,0},{27.82,73,10302,0},{27.94,68.96,10302,0},{27.5,69.72,10302,0},{27.51,68.68,10302,0},{27.14,68.89,10302,0},{26.12,69.97,10302,0},{28.17,72.08,10302,0},{27.91,70.57,10302,0},{28.23,70.11,10302,0},{27.01,71.25,10302,0},{27.59,71.59,10302,0},{28.58,71.41,10302,0}},["fac"]="AH",["lvl"]="19-20"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164051]=nil end
pfDB["units"]["data"][164052]={["coords"]={{26.14,67.65,10302,0},{26.57,67.02,10302,0},{26.72,68.01,10302,0},{26.92,71.44,10302,0},{26.38,69.85,10302,0},{25.48,68.79,10302,0},{24.99,68.74,10302,0},{25.29,68.17,10302,0},{24.52,67.51,10302,0},{24.92,66.64,10302,0},{27.94,73.58,10302,0},{26.46,67.9,10302,0},{26.51,70.9,10302,0},{25.92,69.41,10302,0},{24.96,68.52,10302,0},{28.37,70.92,10302,0}},["lvl"]="19-20"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164052]=nil end
pfDB["units"]["data"][164054]={["coords"]={{36.41,40.83,10302,0}},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164054]=nil end
pfDB["units"]["data"][164055]={["coords"]={{36.37,40.84,10302,0}},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164055]=nil end
pfDB["units"]["data"][164057]={["coords"]={{37.11,40.85,10302,0}},["fac"]="A",["lvl"]="27"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164057]=nil end
pfDB["units"]["data"][164060]={["coords"]={{44.85,39.49,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164060]=nil end
pfDB["units"]["data"][164061]={["coords"]={{41.41,45.7,10302,0},{42.06,42.11,10302,0},{38.35,44.64,10302,0},{40.94,42.86,10302,0},{41.8,42.22,10302,0},{40.12,43,10302,0},{39.91,41.26,10302,0},{40.25,40.88,10302,0},{41.71,43.74,10302,0},{42.42,44.97,10302,0},{43.38,39.2,10302,0},{40.71,45.47,10302,0},{41.79,43.34,10302,0},{38.27,40.1,10302,0},{43.6,40.23,10302,0},{41.95,39.75,10302,0},{42.58,40.84,10302,0},{43.54,41.93,10302,0},{41.38,41.19,10302,0},{44.44,38.29,10302,0},{39.66,39.19,10302,0},{40.39,40.14,10302,0},{40.72,39.09,10302,0},{41.13,39.64,10302,0},{40.95,40.18,10302,0},{38.87,41.41,10302,0}},["lvl"]="19"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164061]=nil end
pfDB["units"]["data"][164062]={["coords"]={{45.83,37.61,10302,0},{51.64,32.8,10302,0},{52.22,33.11,10302,0},{53.14,35.02,10302,0},{55.49,34.79,10302,0},{51.84,35.74,10302,0},{54.22,32.55,10302,0},{53.53,31.33,10302,0},{54.26,28.87,10302,0},{46.45,35.09,10302,0},{54.51,32.01,10302,0},{55.44,32.56,10302,0},{50.12,33.99,10302,0},{48.31,34.35,10302,0},{46.34,35.76,10302,0}},["lvl"]="20-21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164062]=nil end
pfDB["units"]["data"][164063]={["coords"]={{48.94,33.74,10302,0},{49.73,35.52,10302,0},{46.63,33.65,10302,0},{52.33,32.65,10302,0},{53.55,35.67,10302,0},{54.29,36.03,10302,0},{54.79,35.61,10302,0},{50.84,35.6,10302,0},{51.39,37.19,10302,0},{51.88,37.19,10302,0},{55,29.54,10302,0},{53.94,28.91,10302,0},{53.33,31.01,10302,0},{46.63,34.98,10302,0},{55.64,33.53,10302,0},{54.98,31.63,10302,0}},["lvl"]="20-21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164063]=nil end
pfDB["units"]["data"][164064]={["coords"]={{53.91,29.08,10302,0},{54.55,28.66,10302,0},{54.25,30.92,10302,0},{53.49,31.66,10302,0},{48.75,33.62,10302,0},{47.65,33.81,10302,0},{49.61,35.7,10302,0},{50.95,36.26,10302,0},{54.54,35.59,10302,0},{53.79,35.57,10302,0},{50.68,37.35,10302,0},{51.54,37.66,10302,0},{55.83,35.08,10302,0},{54.09,33.29,10302,0},{53.9,33.25,10302,0},{52.58,35.26,10302,0},{54.94,29.38,10302,0},{52.5,32.9,10302,0},{52.06,32.45,10302,0},{47.71,33.58,10302,0},{49.75,35.85,10302,0},{52.64,32.87,10302,0}},["fac"]="A",["lvl"]="22"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164064]=nil end
pfDB["units"]["data"][164065]={["coords"]={{50.04,33.4,10302,0}},["fac"]="A",["lvl"]="22"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164065]=nil end
pfDB["units"]["data"][164066]={["coords"]={{53.92,30.18,10302,0}},["lvl"]="20"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164066]=nil end
pfDB["units"]["data"][164067]={["coords"]={{47.05,41.26,10302,0}},["fac"]="A",["lvl"]="28"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164067]=nil end
pfDB["units"]["data"][164068]={["coords"]={{47.11,41.53,10302,0},{47.02,41.61,10302,0},{46.93,41.1,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164068]=nil end
pfDB["units"]["data"][164070]={["coords"]={{47.1,40.92,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164070]=nil end
pfDB["units"]["data"][164071]={["coords"]={{53.41,41.94,10302,0}},["lvl"]="25",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164071]=nil end
pfDB["units"]["data"][164072]={["coords"]={{41.82,42.42,10302,0},{39.84,41.57,10302,0},{38.57,42.59,10302,0},{38.54,41.43,10302,0},{41.5,40.53,10302,0},{41.08,40.18,10302,0},{41,40.7,10302,0},{41.82,39.93,10302,0},{40.35,39.75,10302,0},{39.62,39.71,10302,0},{40.06,39.36,10302,0},{39.88,40.72,10302,0},{40.66,39.41,10302,0},{38.79,40.98,10302,0},{38.94,39.8,10302,0}},["fac"]="AH",["lvl"]="21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164072]=nil end
pfDB["units"]["data"][164073]={["coords"]={{42.2,41.99,10302,0},{40.79,42.78,10302,0},{42.03,41.63,10302,0},{41.79,41.71,10302,0},{38.83,42.72,10302,0},{44.67,39.49,10302,0},{45.01,39.4,10302,0},{44.64,38.48,10302,0},{44.85,39.64,10302,0},{43.31,40.09,10302,0},{41.23,41.04,10302,0},{40.96,39.8,10302,0},{41.76,40.3,10302,0},{42.45,40.54,10302,0},{40.11,40.58,10302,0},{39.54,40.17,10302,0},{40.22,39.06,10302,0},{40.01,39.91,10302,0}},["fac"]="AH",["lvl"]="19"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164073]=nil end
pfDB["units"]["data"][164074]={["coords"]={{36.79,52.52,10302,0},{40.6,49.47,10302,0},{39.52,49.04,10302,0},{39.02,51.02,10302,0},{39.82,52.88,10302,0},{39.57,51.63,10302,0},{38.88,53.15,10302,0},{39.66,52.19,10302,0},{38.77,52.56,10302,0},{39.35,53.23,10302,0},{39.86,50.66,10302,0},{36.33,49.07,10302,0},{35.98,50.31,10302,0},{38.39,51.49,10302,0},{38.07,50.36,10302,0},{36.92,50.18,10302,0},{37.35,51.53,10302,0},{38.21,51.72,10302,0},{37.84,50.72,10302,0},{36.42,51.27,10302,0},{38.37,48.52,10302,0},{38.22,51.24,10302,0},{37.14,51.48,10302,0}},["lvl"]="20-21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164074]=nil end
pfDB["units"]["data"][164075]={["coords"]={{39.53,52.43,10302,0}},["lvl"]="22"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164075]=nil end
pfDB["units"]["data"][164076]={["coords"]={{43.82,60.42,10302,0},{43.93,58.68,10302,0},{40.62,59.69,10302,0},{42.65,56.67,10302,0},{41.55,57.38,10302,0},{42.43,59.31,10302,0},{41.86,59.53,10302,0},{41.66,58.99,10302,0},{42.19,59.88,10302,0},{40.61,58.03,10302,0},{41.36,57.58,10302,0},{41.2,58.46,10302,0},{42.46,58.3,10302,0},{42.32,57.6,10302,0}},["lvl"]="20-21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164076]=nil end
pfDB["units"]["data"][164077]={["coords"]={{41.95,59.15,10302,0}},["lvl"]="22"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164077]=nil end
pfDB["units"]["data"][164078]={["coords"]={{43.94,60.33,10302,0},{41.14,60.51,10302,0},{40.11,60.14,10302,0},{43.07,54.97,10302,0},{40.33,56.47,10302,0},{40.88,54.97,10302,0},{44.63,58.77,10302,0},{45.56,58.3,10302,0},{41.34,57.04,10302,0},{44.77,53.51,10302,0},{43.43,56.76,10302,0},{46.91,53.89,10302,0},{46.12,52.55,10302,0},{45.55,53.32,10302,0},{45.71,55.42,10302,0},{45.95,56.41,10302,0},{46.29,57.29,10302,0},{44.64,56.36,10302,0},{44.04,55.32,10302,0}},["fac"]="AH",["lvl"]="21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164078]=nil end
pfDB["units"]["data"][164079]={["coords"]={{49.25,50.65,10302,0}},["fac"]="A",["lvl"]="22"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164079]=nil end
pfDB["units"]["data"][164081]={["coords"]={{42.8,49.76,10302,0},{41.95,51.6,10302,0},{39.58,53.72,10302,0},{44.7,45.27,10302,0},{44.03,46.22,10302,0},{43.81,48.35,10302,0},{42.51,48.55,10302,0},{44.52,47.34,10302,0},{44.72,45.96,10302,0}},["lvl"]="20-21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164081]=nil end
pfDB["units"]["data"][164082]={["coords"]={{36.68,40.49,10302,0}},["fac"]="AH",["lvl"]="21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164082]=nil end
pfDB["units"]["data"][164083]={["coords"]={{67.36,31.1,1519,0},{66.07,28.17,1519,0},{68.36,14.45,1519,0},{69.74,18.63,1519,0},{63.52,23.03,1519,0},{42.35,74.51,10302,0},{44.91,68.08,10302,0},{40.25,68.29,10302,0},{42.45,67.95,10302,0},{36.8,67.83,10302,0},{47.42,73.59,10302,0},{47.1,74.68,10302,0},{39.39,68.73,10302,0},{35.49,61.62,10302,0},{31.01,63.48,10302,0},{61.53,94.2,10302,0},{65.5,92.05,10302,0},{62.3,92.37,10302,0},{42.09,69.38,10302,0},{43.12,65.95,10302,0},{29.29,60.33,10302,0},{48.17,75.67,10302,0},{41.68,73.03,10302,0},{46.46,87.08,10302,0},{37.77,63.89,10302,0},{41.85,86.29,10302,0},{36.08,84.04,10302,0},{37.03,82.45,10302,0},{52.46,79.24,10302,0},{40.1,64.12,10302,0},{41.32,77.33,10302,0},{48.37,76.93,10302,0},{36.92,80.19,10302,0}},["fac"]="AH",["lvl"]="21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164083]=nil end
pfDB["units"]["data"][164084]={["coords"]={{56.01,12.18,1519,0},{49.56,13.89,1519,0},{56.75,13.46,1519,0},{45.38,13.68,1519,0},{49.09,16.81,1519,0},{62,13.87,1519,0},{65.12,15.4,1519,0},{41.38,82.12,10302,0},{41.11,78.85,10302,0},{41.07,73.59,10302,0},{41.29,71.95,10302,0},{35.6,85.81,10302,0},{41.21,74.44,10302,0},{43.74,79.66,10302,0},{41.98,83.78,10302,0},{45.68,81.77,10302,0},{45.24,79.16,10302,0},{45.27,79.76,10302,0},{45.34,78.99,10302,0},{46.26,84.21,10302,0},{43.59,80.43,10302,0},{43.62,80.66,10302,0},{50.1,84.54,10302,0},{44.81,79.56,10302,0},{44.75,79.32,10302,0}},["lvl"]="17-18"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164084]=nil end
pfDB["units"]["data"][164085]={["coords"]={{65.76,51.07,10302,0},{58.53,45.09,10302,0},{61.59,50.64,10302,0},{64.67,50.97,10302,0},{63.6,51.65,10302,0},{63.49,51.01,10302,0},{61.54,49.11,10302,0},{65.91,51.93,10302,0},{60.87,46.81,10302,0},{75.46,27.5,10302,0},{76.31,18.65,10302,0},{78.11,14.2,10302,0},{72.5,15.05,10302,0},{74.15,12.52,10302,0}},["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164085]=nil end
pfDB["units"]["data"][164087]={["coords"]={{44.29,87.42,10302,0},{44.32,77.98,10302,0}},["fac"]="AH",["lvl"]="29"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164087]=nil end
pfDB["units"]["data"][164091]={["coords"]={{43.71,85.61,10302,0},{44.03,86.38,10302,0},{43.86,87.27,10302,0},{44.44,77.99,10302,0},{44.23,77.9,10302,0}},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164091]=nil end
pfDB["units"]["data"][164116]={["coords"]={{44.51,74.02,10302,0}},["fac"]="A",["lvl"]="20"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164116]=nil end
pfDB["units"]["data"][164119]={["coords"]={{44.47,73.25,10302,0}},["fac"]="A",["lvl"]="20"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164119]=nil end
pfDB["units"]["data"][164154]={["coords"]={{71.55,93.96,10302,0},{71.9,99.17,10302,0},{68.57,90.36,10302,0},{68.9,96.44,10302,0},{70.27,95.98,10302,0},{69.64,95.92,10302,0},{70.14,94.88,10302,0},{71.42,96.34,10302,0},{71.84,95.95,10302,0},{72.29,95.79,10302,0},{72.12,95.09,10302,0},{72.19,97.18,10302,0},{72.66,97.13,10302,0},{70.05,96.8,10302,0},{71.06,97.91,10302,0},{71.01,96.22,10302,0},{69.02,97.16,10302,0}},["lvl"]="21-22"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164154]=nil end
pfDB["units"]["data"][164155]={["coords"]={{71.64,98.55,10302,0},{71.58,95.41,10302,0},{72.13,95.96,10302,0},{72.3,94.37,10302,0},{72.16,98.04,10302,0},{72.79,97.55,10302,0},{73.1,96.07,10302,0},{73.09,95.86,10302,0},{70.84,94.37,10302,0},{70.56,96.87,10302,0}},["lvl"]="21-22"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164155]=nil end
pfDB["units"]["data"][164160]={["coords"]={{66.39,82.84,10302,0},{66.42,82.68,10302,0},{58.2,73.99,10302,0},{62.68,78.93,10302,0},{61.7,82.36,10302,0},{61.17,82.02,10302,0},{55.97,81,10302,0},{56.01,81.7,10302,0},{55.28,79.83,10302,0},{55.21,79.87,10302,0},{58.97,71.89,10302,0},{58.41,81.18,10302,0},{62.74,73.55,10302,0},{62.68,73.69,10302,0},{62.6,73.55,10302,0},{57.77,78.7,10302,0},{57.79,78.46,10302,0},{58.66,78.28,10302,0},{57.82,78.65,10302,0},{58.79,77.95,10302,0},{58.48,78.71,10302,0},{59.13,81.12,10302,0},{59.15,80.99,10302,0},{59.07,81.24,10302,0},{59.68,78.76,10302,0},{60.44,79.31,10302,0},{63.16,72.26,10302,0},{61.76,75.34,10302,0},{63.67,72.46,10302,0},{60.06,77.92,10302,0}},["lvl"]="21-22"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164160]=nil end
pfDB["units"]["data"][164161]={["coords"]={{61.23,77.95,10302,0}},["lvl"]="23"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164161]=nil end
pfDB["units"]["data"][164165]={["coords"]={{71.44,61.14,10302,0}},["fac"]="A",["lvl"]="55",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164165]=nil end
pfDB["units"]["data"][164168]={["coords"]={{73.02,60.41,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164168]=nil end
pfDB["units"]["data"][164174]={["coords"]={{32.79,45.44,10302,0}},["fac"]="AH",["lvl"]="21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164174]=nil end
pfDB["units"]["data"][164178]={["coords"]={{27.4,50.67,10302,0}},["fac"]="AH",["lvl"]="20"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164178]=nil end
pfDB["units"]["data"][164184]={["coords"]={{29.15,46.36,10302,0}},["fac"]="AH",["lvl"]="24"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164184]=nil end
pfDB["units"]["data"][164195]={["coords"]={{10.9,39.02,10302,0},{10.93,38.31,10302,0},{12.89,37.3,10302,0},{18.77,37.54,10302,0},{14.16,37.63,10302,0},{14.12,40.38,10302,0},{14.43,39.31,10302,0},{14.21,39.93,10302,0},{13.35,40.93,10302,0},{12.77,40.91,10302,0},{12.05,39.91,10302,0},{13.48,38.91,10302,0},{11.73,38.84,10302,0},{12.08,38.5,10302,0},{11.64,37.8,10302,0},{13.11,37.13,10302,0},{14.58,35.99,10302,0},{14.26,35.98,10302,0},{12.99,35.13,10302,0},{13.14,35.22,10302,0},{12.35,35.06,10302,0},{11.59,36.63,10302,0}},["fac"]="AH",["lvl"]="20-21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164195]=nil end
pfDB["units"]["data"][164196]={["coords"]={{12.29,36.79,10302,0}},["fac"]="A",["lvl"]="50"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164196]=nil end
pfDB["units"]["data"][164197]={["coords"]={{20.66,36.34,10302,0}},["fac"]="AH",["lvl"]="19-20"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164197]=nil end
pfDB["units"]["data"][164198]={["coords"]={{19.98,37.04,10302,0}},["fac"]="AH",["lvl"]="19-20"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164198]=nil end
pfDB["units"]["data"][164199]={["coords"]={{20.42,36.14,10302,0}},["fac"]="AH",["lvl"]="19-20"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164199]=nil end
pfDB["units"]["data"][164200]={["coords"]={{20.73,34.64,10302,0}},["fac"]="AH",["lvl"]="19-20"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164200]=nil end
pfDB["units"]["data"][164201]={["coords"]={{20.29,34.97,10302,0}},["fac"]="AH",["lvl"]="19-20"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164201]=nil end
pfDB["units"]["data"][164202]={["coords"]={{20.72,34.17,10302,0}},["fac"]="AH",["lvl"]="19-20"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164202]=nil end
pfDB["units"]["data"][164203]={["coords"]={{20.12,37.65,10302,0}},["fac"]="AH",["lvl"]="19-20"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164203]=nil end
pfDB["units"]["data"][164204]={["coords"]={{20.25,38.47,10302,0}},["fac"]="AH",["lvl"]="19-20"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164204]=nil end
pfDB["units"]["data"][164205]={["coords"]={{27.94,31.14,10302,0}},["fac"]="A",["lvl"]="35"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164205]=nil end
pfDB["units"]["data"][164206]={["coords"]={{28.22,32.34,10302,0},{28.45,30.89,10302,0},{28.63,30.7,10302,0},{28.15,30.69,10302,0},{28.05,30.45,10302,0},{28.09,31.12,10302,0},{28.14,31.47,10302,0},{28.4,31.46,10302,0},{28.31,31.82,10302,0},{28.25,32.05,10302,0},{37.7,18.45,10302,0},{37.34,18.46,10302,0},{37.39,20.76,10302,0},{38.46,25.46,10302,0},{38.33,24.46,10302,0},{37.89,24.68,10302,0},{39.03,24.72,10302,0},{39.3,24.12,10302,0},{38.94,23.05,10302,0},{38.26,19.78,10302,0},{37.43,23.76,10302,0},{35.7,22,10302,0},{35.14,22.99,10302,0},{37.8,21.71,10302,0},{31.04,32.85,10302,0},{31.92,33.67,10302,0},{31.5,30.57,10302,0},{34.64,26.07,10302,0},{36.15,23.06,10302,0},{39.12,21.48,10302,0},{31.86,32.23,10302,0},{32.64,32.17,10302,0},{32.96,31.69,10302,0},{33.74,32.78,10302,0},{32.96,33.35,10302,0},{33.82,31.24,10302,0},{34.13,31.3,10302,0},{35,32.52,10302,0},{35.92,32.52,10302,0},{35.01,29.89,10302,0},{34.93,28.85,10302,0},{34.78,27.42,10302,0},{35.28,25.48,10302,0},{37.94,22.86,10302,0},{31.19,31.95,10302,0},{30.45,31.65,10302,0},{29.9,32.03,10302,0}},["lvl"]="20-21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164206]=nil end
pfDB["units"]["data"][164207]={["coords"]={{39.64,20.43,10302,0}},["lvl"]="23"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164207]=nil end
pfDB["units"]["data"][164208]={["coords"]={{12.64,39.49,10302,0}},["fac"]="A",["lvl"]="32"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164208]=nil end
pfDB["units"]["data"][164210]={["coords"]={{39.34,73.08,10302,0}},["fac"]="A",["lvl"]="17"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164210]=nil end
pfDB["units"]["data"][164215]={["coords"]={{53.6,95.66,10302,0}},["fac"]="A",["lvl"]="39"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164215]=nil end
pfDB["units"]["data"][164220]={["coords"]={{57.43,53.32,1519,0}},["fac"]="A",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164220]=nil end
pfDB["units"]["data"][164221]={["coords"]={{55.63,83.48,10302,0}},["fac"]="AH",["lvl"]="22"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164221]=nil end
pfDB["units"]["data"][164223]={["coords"]={},["lvl"]="18-19"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164223]=nil end
pfDB["units"]["data"][164224]={["coords"]={{56.41,65.83,10302,0}},["fac"]="AH",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164224]=nil end
pfDB["units"]["data"][164225]={["coords"]={{39.86,67.29,10302,0}},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164225]=nil end
pfDB["units"]["data"][164226]={["coords"]={{44.03,60.03,10302,0}},["lvl"]="18-19"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164226]=nil end
pfDB["units"]["data"][164227]={["coords"]={{44.57,59.08,10302,0}},["lvl"]="18-19"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164227]=nil end
pfDB["units"]["data"][164228]={["coords"]={{43.39,60.13,10302,0}},["lvl"]="18-19"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164228]=nil end
pfDB["units"]["data"][164229]={["coords"]={{44,60.49,10302,0}},["lvl"]="18-19"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164229]=nil end
pfDB["units"]["data"][164230]={["coords"]={{43.01,59.82,10302,0}},["lvl"]="18-19"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164230]=nil end
pfDB["units"]["data"][164231]={["coords"]={{43.8,61.91,10302,0}},["lvl"]="18-19"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164231]=nil end
pfDB["units"]["data"][164232]={["coords"]={{42.6,60.14,10302,0}},["lvl"]="18-19"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164232]=nil end
pfDB["units"]["data"][164233]={["coords"]={{43.95,58.82,10302,0}},["lvl"]="18-19"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164233]=nil end
pfDB["units"]["data"][164235]={["coords"]={{66.48,87.07,10302,0}},["fac"]="A",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164235]=nil end
pfDB["units"]["data"][164236]={["coords"]={{67.8,87.29,10302,0}},["fac"]="A",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164236]=nil end
pfDB["units"]["data"][164237]={["coords"]={{62.79,91.14,10302,0},{62.66,90.7,10302,0},{62.49,85.01,10302,0},{63.41,91.88,10302,0},{62.2,90.65,10302,0},{62.76,89.78,10302,0},{62.47,88.83,10302,0},{62.55,87.61,10302,0},{62.62,87.53,10302,0},{63.14,87.54,10302,0},{63.48,87.18,10302,0},{62.18,87.22,10302,0},{62.6,86.84,10302,0},{62.11,87.19,10302,0},{61.47,87.07,10302,0},{61.35,87.01,10302,0},{61.23,86.46,10302,0},{61.42,85.31,10302,0},{61.16,85.66,10302,0},{61.11,84.49,10302,0},{61.21,83.85,10302,0},{61.7,84.05,10302,0},{62.15,84.57,10302,0},{62.18,85.22,10302,0}},["lvl"]="21-22"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164237]=nil end
pfDB["units"]["data"][164238]={["coords"]={{69.86,77.57,10302,0}},["fac"]="A",["lvl"]="22-23"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164238]=nil end
pfDB["units"]["data"][164241]={["coords"]={{64.55,84.79,10302,0}},["fac"]="A",["lvl"]="8"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164241]=nil end
pfDB["units"]["data"][164242]={["coords"]={{66.64,75.55,10302,0}},["fac"]="A",["lvl"]="22"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164242]=nil end
pfDB["units"]["data"][164243]={["coords"]={{73.24,80.58,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164243]=nil end
pfDB["units"]["data"][164247]={["coords"]={{72.23,64.17,10302,0},{73.7,62.56,10302,0},{75.59,62.64,10302,0},{74.68,60.6,10302,0},{73.75,63.46,10302,0},{72.8,67.31,10302,0},{73.16,67.04,10302,0},{72.9,67.06,10302,0},{73.59,65.99,10302,0},{73.38,65.7,10302,0},{75.11,63.46,10302,0},{72.28,65.48,10302,0},{74.16,64.95,10302,0},{73.66,64.87,10302,0},{74.55,61.18,10302,0},{73.22,64.31,10302,0}},["lvl"]="22-23"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164247]=nil end
pfDB["units"]["data"][164248]={["coords"]={{66.01,54.92,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164248]=nil end
pfDB["units"]["data"][164249]={["coords"]={{66.46,61.2,10302,0},{67.15,60.26,10302,0},{66.63,59.61,10302,0},{67.23,60.2,10302,0},{68.53,54.18,10302,0},{68.18,53.74,10302,0},{68.55,54.3,10302,0},{67.91,53.4,10302,0},{61.96,53.66,10302,0},{61.73,51.85,10302,0},{61.5,51.98,10302,0},{61.51,51.89,10302,0},{68.17,59.25,10302,0},{65.9,56.65,10302,0},{67.11,52.07,10302,0},{66.65,58.68,10302,0},{63.63,52.93,10302,0},{65.37,58.57,10302,0},{65.34,58.64,10302,0},{64.1,53.31,10302,0},{66.61,51.29,10302,0},{66.4,52.01,10302,0},{66.57,52.02,10302,0},{66.43,51.54,10302,0},{66.75,51.36,10302,0},{67.5,56.63,10302,0},{67.79,54.89,10302,0},{67.85,57.15,10302,0}},["fac"]="AH",["lvl"]="22-23"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164249]=nil end
pfDB["units"]["data"][164252]={["coords"]={{63.2,60.29,10302,0}},["fac"]="A",["lvl"]="43"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164252]=nil end
pfDB["units"]["data"][164253]={["coords"]={{73.17,80.13,10302,0},{72.6,79.87,10302,0},{73.01,80.63,10302,0},{74.76,69.66,10302,0},{74.17,68.87,10302,0},{74.84,73.79,10302,0},{72.33,66.3,10302,0},{75.54,62.7,10302,0},{73.82,66.95,10302,0},{74.09,66.66,10302,0},{72.4,67.14,10302,0},{73.42,66.01,10302,0},{74.5,64.77,10302,0},{73.7,69.62,10302,0},{74.07,64.13,10302,0}},["lvl"]="22-23"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164253]=nil end
pfDB["units"]["data"][164254]={["coords"]={{70.98,63.76,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164254]=nil end
pfDB["units"]["data"][164262]={["coords"]={{75.46,71.73,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164262]=nil end
pfDB["units"]["data"][164263]={["coords"]={{73.13,60.18,10302,0},{73.04,58.26,10302,0},{73.59,59.3,10302,0},{73.76,60.03,10302,0},{73.96,59.94,10302,0},{73.75,59.49,10302,0},{72.02,59.89,10302,0},{72.96,60.99,10302,0},{72.7,60.95,10302,0},{72.83,61.25,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164263]=nil end
pfDB["units"]["data"][164264]={["coords"]={{77.73,81.6,10302,0}},["lvl"]="24"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164264]=nil end
pfDB["units"]["data"][164265]={["coords"]={{77.6,84.63,10302,0}},["lvl"]="23-24"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164265]=nil end
pfDB["units"]["data"][164266]={["coords"]={{73.31,83.8,10302,0}},["lvl"]="24"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164266]=nil end
pfDB["units"]["data"][164267]={["coords"]={{74.63,85.1,10302,0}},["lvl"]="23-24",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164267]=nil end
pfDB["units"]["data"][164268]={["coords"]={{77.8,94.13,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164268]=nil end
pfDB["units"]["data"][164269]={["coords"]={{61.99,24.79,12,0},{61.44,22.79,12,0},{62.85,22.28,12,0},{63.87,23.92,12,0},{75.38,93.54,10302,0},{74.89,96.29,10302,0},{76.23,92.89,10302,0},{76.68,99.89,10302,0},{78.64,99.06,10302,0}},["fac"]="AH",["lvl"]="24"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164269]=nil end
pfDB["units"]["data"][164270]={["coords"]={{62.23,25.98,12,0},{63.93,25.34,12,0},{62.45,23.67,12,0},{62.77,25.23,12,0},{63.08,24.89,12,0},{63.49,26.65,12,0},{61.17,21.24,12,0},{61.86,21.5,12,0},{60.86,22.31,12,0},{76.49,91.59,10302,0},{77.31,99.62,10302,0},{77.54,98.57,10302,0},{76.34,96.99,10302,0},{74.85,93.14,10302,0},{75.82,94.15,10302,0},{76.87,98.18,10302,0},{75.73,96.16,10302,0}},["lvl"]="24"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164270]=nil end
pfDB["units"]["data"][164273]={["coords"]={{77.48,57.83,10302,0}},["fac"]="A",["lvl"]="28"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164273]=nil end
pfDB["units"]["data"][164276]={["coords"]={{73.36,60.13,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164276]=nil end
pfDB["units"]["data"][164278]={["coords"]={{57.64,62.71,10302,0}},["fac"]="AH",["lvl"]="1",["rnk"]="3"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164278]=nil end
pfDB["units"]["data"][164283]={["coords"]={{56.42,66.14,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164283]=nil end
pfDB["units"]["data"][164302]={["coords"]={{58.02,55.07,10302,0}},["fac"]="AH",["lvl"]="55",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164302]=nil end
pfDB["units"]["data"][164304]={["coords"]={{57.05,67.3,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164304]=nil end
pfDB["units"]["data"][164305]={["coords"]={{60.43,60,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164305]=nil end
pfDB["units"]["data"][164308]={["coords"]={{57.05,46.95,10302,0},{59.41,50.09,10302,0},{59.71,50.22,10302,0},{59.03,49.24,10302,0},{57.16,49.32,10302,0},{56.78,50.8,10302,0},{57.57,50.42,10302,0},{57.14,52.16,10302,0},{56.36,52.74,10302,0}},["lvl"]="29-30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164308]=nil end
pfDB["units"]["data"][164309]={["coords"]={{54,70.48,10302,0}},["fac"]="AH",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164309]=nil end
pfDB["units"]["data"][164310]={["coords"]={{53.85,70.29,10302,0},{52.52,69.69,10302,0},{53.79,75.08,10302,0},{53.68,75.03,10302,0},{53.37,73.07,10302,0},{54.22,71.46,10302,0},{55.02,74.32,10302,0},{55.1,74.21,10302,0},{53,72.27,10302,0},{53.06,72.17,10302,0},{54.07,73.34,10302,0},{53.49,73.57,10302,0},{54.58,72.97,10302,0},{54.31,71.5,10302,0},{54.46,72.38,10302,0}},["lvl"]="29-30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164310]=nil end
pfDB["units"]["data"][164312]={["coords"]={{53.81,70.55,10302,0},{57.48,76.22,10302,0},{57.44,76,10302,0},{56.22,76.06,10302,0},{54.87,76.28,10302,0},{56.77,75.28,10302,0},{56.35,76.3,10302,0},{55.79,76.91,10302,0},{56.09,76.73,10302,0},{53.84,73.2,10302,0},{56.03,78.28,10302,0},{56.42,77.94,10302,0},{58.45,75.79,10302,0},{58.39,75.96,10302,0},{57.59,73.56,10302,0},{57.64,73.69,10302,0},{54.23,74.09,10302,0},{54.09,73.09,10302,0},{54.26,74.22,10302,0},{55,76.59,10302,0},{56.17,76.19,10302,0},{55.39,77.21,10302,0}},["lvl"]="29-30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164312]=nil end
pfDB["units"]["data"][164313]={["coords"]={{14.7,35.39,10302,0},{14.44,35.37,10302,0},{14.3,35.61,10302,0},{15.15,36.39,10302,0},{15.04,36.64,10302,0},{14.61,36.47,10302,0},{13.85,35.4,10302,0},{14.14,35.13,10302,0},{15.07,35.58,10302,0}},["lvl"]="20-21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164313]=nil end
pfDB["units"]["data"][164314]={["coords"]={{59,74.07,10302,0}},["lvl"]="30",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164314]=nil end
pfDB["units"]["data"][164315]={["coords"]={{56.49,72.87,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164315]=nil end
pfDB["units"]["data"][164316]={["coords"]={{58.44,65.26,10302,0}},["fac"]="AH",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164316]=nil end
pfDB["units"]["data"][164317]={["coords"]={{53.07,42.88,10302,0},{53.08,42.75,10302,0},{54.64,42.27,10302,0},{53.32,43.37,10302,0},{53.83,43.71,10302,0},{54.77,43.32,10302,0},{54.91,44.53,10302,0},{55.1,47,10302,0},{54.63,47.02,10302,0},{54.23,47.49,10302,0},{53.28,44.75,10302,0},{56.33,45.36,10302,0},{55.77,46.04,10302,0},{54.36,45.47,10302,0},{55.09,46.19,10302,0},{54.35,44.92,10302,0},{54.51,44.65,10302,0},{54.26,43.9,10302,0},{53.02,45.88,10302,0},{52.98,45.95,10302,0},{53.68,46.56,10302,0},{52.55,46.21,10302,0},{53.16,45.79,10302,0},{53.29,43.2,10302,0},{54.44,43.56,10302,0}},["lvl"]="29-30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164317]=nil end
pfDB["units"]["data"][164318]={["coords"]={{56.77,71.03,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164318]=nil end
pfDB["units"]["data"][164322]={["coords"]={{59.14,51.79,10302,0},{58.78,50.24,10302,0},{59.35,49.08,10302,0},{58.42,49.87,10302,0},{56.27,53.48,10302,0},{57.82,50.81,10302,0},{56.86,53.01,10302,0},{56.17,51.76,10302,0},{56.3,50.89,10302,0},{56.69,50.05,10302,0}},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164322]=nil end
pfDB["units"]["data"][164324]={["coords"]={{27.37,50.68,10302,0}},["fac"]="AH",["lvl"]="20"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164324]=nil end
pfDB["units"]["data"][164327]={["coords"]={{28.24,47.53,10302,0}},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164327]=nil end
pfDB["units"]["data"][164328]={["coords"]={{27.6,43.34,10302,0},{27.08,49.45,10302,0},{25.11,45.76,10302,0},{24.33,45.15,10302,0},{26.44,43.88,10302,0},{23.14,44.75,10302,0},{24.89,45.3,10302,0},{23.89,44.36,10302,0},{25.42,44.38,10302,0},{26.16,43.53,10302,0},{25.92,44.69,10302,0},{23.54,45.05,10302,0},{27.28,47.66,10302,0},{26.57,46.6,10302,0},{25.47,47.51,10302,0},{26.88,44.6,10302,0},{27.17,45.47,10302,0},{24.65,46.61,10302,0},{25.65,46.56,10302,0},{25.84,47.95,10302,0},{25.26,49.67,10302,0},{24.51,49.46,10302,0},{24.33,47.06,10302,0},{24.82,48.11,10302,0},{23.83,44.52,10302,0},{25.1,44.78,10302,0},{25,44.62,10302,0},{24.74,45.14,10302,0},{26.54,44.39,10302,0},{26.57,44.23,10302,0},{27.35,45.47,10302,0},{26.7,45.77,10302,0},{26.31,46.73,10302,0},{24.89,48.05,10302,0},{25.83,47.82,10302,0},{26.54,47.7,10302,0},{27.28,47.53,10302,0}},["lvl"]="27"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164328]=nil end
pfDB["units"]["data"][164339]={["coords"]={{24.17,62.04,10302,0}},["fac"]="AH",["lvl"]="39"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164339]=nil end
pfDB["units"]["data"][164340]={["coords"]={{24.32,62.25,10302,0}},["fac"]="AH",["lvl"]="42"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164340]=nil end
pfDB["units"]["data"][164341]={["coords"]={{24.06,62.23,10302,0},{24.21,62.46,10302,0},{23.71,62.17,10302,0},{16.48,57.84,10302,0},{16.66,59.45,10302,0},{16.84,56.59,10302,0},{18.33,62.81,10302,0},{17.31,62.26,10302,0},{15.39,60.77,10302,0},{15.48,60.54,10302,0},{15.58,60.43,10302,0},{16.09,63.49,10302,0},{17.15,67.2,10302,0},{18.09,67.44,10302,0},{17.17,68.65,10302,0},{17.63,65.66,10302,0},{19.26,65.42,10302,0},{16.59,64.7,10302,0},{15.26,64.94,10302,0},{15.69,66.74,10302,0},{14.61,69.16,10302,0},{16.36,70.94,10302,0},{16.39,69.59,10302,0},{17.2,70.14,10302,0},{17.16,70.83,10302,0},{17.77,70.45,10302,0},{19.19,67.13,10302,0}},["lvl"]="27-28"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164341]=nil end
pfDB["units"]["data"][164342]={["coords"]={{15.13,68.26,10302,0}},["lvl"]="28-29"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164342]=nil end
pfDB["units"]["data"][164344]={["coords"]={{24.86,68.6,10302,0}},["lvl"]="28"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164344]=nil end
pfDB["units"]["data"][164345]={["coords"]={{33.98,74.47,10302,0}},["fac"]="AH",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164345]=nil end
pfDB["units"]["data"][164346]={["coords"]={{34.01,74.56,10302,0}},["fac"]="AH",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164346]=nil end
pfDB["units"]["data"][164347]={["coords"]={{34.52,75.32,10302,0}},["fac"]="AH",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164347]=nil end
pfDB["units"]["data"][164355]={["coords"]={{36.02,75.72,10302,0}},["fac"]="AH",["lvl"]="45"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164355]=nil end
pfDB["units"]["data"][164356]={["coords"]={{32.57,67.38,10302,0},{36.76,71.23,10302,0},{36.34,72.15,10302,0},{35.28,69.09,10302,0},{34.6,68.82,10302,0},{34.41,69.65,10302,0},{34.24,68.06,10302,0},{31.9,67.82,10302,0},{33.09,68.09,10302,0},{32.58,69.78,10302,0},{34.28,69.58,10302,0},{33.63,71.18,10302,0}},["fac"]="AH",["lvl"]="28-29"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164356]=nil end
pfDB["units"]["data"][164357]={["coords"]={{27.04,50.53,10302,0}},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164357]=nil end
pfDB["units"]["data"][164359]={["coords"]={{10.27,57.56,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164359]=nil end
pfDB["units"]["data"][164361]={["coords"]={{9.34,67.29,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164361]=nil end
pfDB["units"]["data"][164372]={["coords"]={{30.08,59.17,10302,0}},["fac"]="AH",["lvl"]="24"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164372]=nil end
pfDB["units"]["data"][164373]={["coords"]={{27.91,60.43,10302,0},{26.12,61.88,10302,0},{28.27,62.78,10302,0},{27.71,64.42,10302,0},{26.33,62.73,10302,0},{26.69,63.89,10302,0},{26.73,63.25,10302,0},{24.8,64.17,10302,0},{26.09,64.35,10302,0},{25.72,65.05,10302,0},{24.74,63.5,10302,0},{24.08,61.8,10302,0},{24.63,60.92,10302,0},{23.69,60.15,10302,0},{23.46,60.78,10302,0},{23.62,60.42,10302,0},{25.05,61.22,10302,0},{25.22,61.84,10302,0},{24.85,61.13,10302,0},{24.58,62.03,10302,0},{27.8,62.95,10302,0},{26.75,61.43,10302,0},{24.55,60.76,10302,0},{26.49,60.1,10302,0},{25.24,64.23,10302,0},{25.79,60.08,10302,0}},["lvl"]="20-21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164373]=nil end
pfDB["units"]["data"][164374]={["coords"]={{24.25,66.4,10302,0}},["fac"]="AH",["lvl"]="38"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164374]=nil end
pfDB["units"]["data"][164376]={["coords"]={{50.12,53.73,1,0}},["fac"]="AH",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164376]=nil end
pfDB["units"]["data"][164377]={["coords"]={{61.95,6.13,10302,0}},["fac"]="A",["lvl"]="35"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164377]=nil end
pfDB["units"]["data"][164379]={["coords"]={{59.42,19.28,10302,0}},["fac"]="AH",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164379]=nil end
pfDB["units"]["data"][164380]={["coords"]={{59.29,19.06,10302,0}},["fac"]="A",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164380]=nil end
pfDB["units"]["data"][164382]={["coords"]={{59.05,18.29,10302,0}},["fac"]="A",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164382]=nil end
pfDB["units"]["data"][164389]={["coords"]={{69.78,18.14,10302,0}},["fac"]="AH",["lvl"]="30",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164389]=nil end
pfDB["units"]["data"][164391]={["coords"]={{70.12,18.03,10302,0}},["fac"]="AH",["lvl"]="30",["rnk"]="3"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164391]=nil end
pfDB["units"]["data"][164392]={["coords"]={{69.97,17.97,10302,0}},["fac"]="AH",["lvl"]="57",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164392]=nil end
pfDB["units"]["data"][164393]={["coords"]={{65.66,40.42,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164393]=nil end
pfDB["units"]["data"][164394]={["coords"]={{63.25,35.28,10302,0},{62.59,35.17,10302,0},{61.82,35.34,10302,0},{61.91,34.07,10302,0},{62.43,33.87,10302,0},{62.81,36.39,10302,0},{64.53,37.86,10302,0},{64.62,37.19,10302,0},{64.73,35.98,10302,0},{62.21,37.25,10302,0},{60.92,35.96,10302,0},{60.62,32.92,10302,0},{60.76,32.55,10302,0},{61.07,32.53,10302,0},{61.52,37.22,10302,0},{61.1,36.6,10302,0},{62.21,37.75,10302,0},{63.03,38.25,10302,0},{63.72,38.46,10302,0},{64.41,38.66,10302,0},{65.1,38.87,10302,0},{65.92,38.46,10302,0},{65.92,37.22,10302,0},{65.37,36.6,10302,0},{65.1,35.36,10302,0},{64.77,34.95,10302,0},{65.1,34.53,10302,0},{65.92,33.91,10302,0}},["fac"]="AH",["lvl"]="23-24"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164394]=nil end
pfDB["units"]["data"][164396]={["coords"]={{70.35,47.59,10302,0}},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164396]=nil end
pfDB["units"]["data"][164398]={["coords"]={{67.75,44.39,10302,0},{65.56,44.32,10302,0},{65.63,41.82,10302,0},{64.63,41.23,10302,0},{64.43,44.43,10302,0},{67.2,41.16,10302,0},{68.83,40.98,10302,0},{68.96,43.95,10302,0},{67.35,47.23,10302,0},{66.51,46.13,10302,0},{66.09,45.27,10302,0},{66.63,42.99,10302,0},{70.51,46.52,10302,0},{71.13,45.82,10302,0},{63.17,41.35,10302,0},{63,41.77,10302,0},{63.58,42.79,10302,0},{64.57,42.3,10302,0},{64,43.62,10302,0},{64.99,43.54,10302,0},{64.55,44.61,10302,0},{65.59,44.53,10302,0},{66.61,45.06,10302,0},{65.92,45.48,10302,0},{67.3,46.1,10302,0},{68.18,46.92,10302,0},{69.14,47.34,10302,0},{66.04,42.4,10302,0},{67.3,41.76,10302,0},{67.85,43.21,10302,0},{68.68,40.93,10302,0},{67.55,48.14,10302,0},{70.88,46.3,10302,0},{70.82,48.08,10302,0},{69.75,46.92,10302,0}},["lvl"]="23-24"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164398]=nil end
pfDB["units"]["data"][164399]={["coords"]={{62.67,40.9,10302,0}},["lvl"]="25",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164399]=nil end
pfDB["units"]["data"][164404]={["coords"]={{67.18,19.29,10302,0}},["fac"]="AH",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164404]=nil end
pfDB["units"]["data"][164414]={["coords"]={{68.02,20.21,10302,0}},["fac"]="AH",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164414]=nil end
pfDB["units"]["data"][164418]={["coords"]={{49.34,61.81,10302,0},{23.54,29.1,10302,0},{47.12,46.88,10302,0},{49.87,42.28,10302,0},{50.76,40.45,10302,0},{45.98,43.92,10302,0},{23.66,32.28,10302,0},{22.4,31.07,10302,0},{49.64,46.45,10302,0},{50.59,44.88,10302,0},{42.45,45.13,10302,0},{39.45,46.26,10302,0},{42.87,37.86,10302,0},{44.09,42.17,10302,0},{56.8,39.89,10302,0}},["lvl"]="20-21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164418]=nil end
pfDB["units"]["data"][164419]={["coords"]={{49.26,40.68,10302,0},{47.77,44.75,10302,0},{49.68,44.3,10302,0},{44.5,43.47,10302,0},{44.01,36.56,10302,0},{46.23,39.28,10302,0},{38.62,45,10302,0}},["lvl"]="20-21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164419]=nil end
pfDB["units"]["data"][164420]={["coords"]={{57.57,16.17,10302,0},{57.4,16.67,10302,0},{57.26,16.3,10302,0},{56.33,17.54,10302,0},{56.11,17.56,10302,0},{55.47,19.95,10302,0},{55.38,20.16,10302,0}},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164420]=nil end
pfDB["units"]["data"][164421]={["coords"]={{68.62,24.48,10302,0}},["fac"]="AH",["lvl"]="53",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164421]=nil end
pfDB["units"]["data"][164422]={["coords"]={{68.55,24.44,10302,0}},["fac"]="AH",["lvl"]="56",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164422]=nil end
pfDB["units"]["data"][164423]={["coords"]={{64.96,25.6,10302,0}},["fac"]="AH",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164423]=nil end
pfDB["units"]["data"][164424]={["coords"]={{57.06,37.93,10302,0},{56.27,37.13,10302,0},{57.34,35.19,10302,0},{56.81,33.8,10302,0},{57.15,29.83,10302,0},{57.9,31.07,10302,0},{75.55,26.76,10302,0},{72.43,30.35,10302,0},{74.42,22.43,10302,0},{73.14,19.33,10302,0},{66.03,35.01,10302,0},{66.79,33.83,10302,0},{59.01,36.42,10302,0},{58.29,36.03,10302,0},{58.49,37.18,10302,0},{59.05,38.48,10302,0},{59.25,30.41,10302,0},{57.6,27.62,10302,0},{60.24,27.59,10302,0},{58.35,37.51,10302,0},{57.66,38.04,10302,0},{58.9,35.77,10302,0},{59.04,34.74,10302,0},{59.04,37.84,10302,0},{57.94,37.01,10302,0},{58.08,38.46,10302,0},{58.63,36.6,10302,0},{58.35,35.36,10302,0},{57.52,38.87,10302,0},{58.49,39.28,10302,0}},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164424]=nil end
pfDB["units"]["data"][164429]={["coords"]={{9.72,60.64,10302,0},{8.41,66.88,10302,0},{9.24,67.17,10302,0},{8.19,63.98,10302,0},{8.4,64.92,10302,0},{8.97,67.56,10302,0},{8.56,62.23,10302,0},{8.69,62.13,10302,0},{9.32,65.87,10302,0},{9.05,66.55,10302,0},{9.49,66.57,10302,0},{8.25,66.3,10302,0},{8.08,65.91,10302,0},{10.51,59.82,10302,0},{8.98,62.4,10302,0},{9.12,63.77,10302,0},{8.22,63.21,10302,0},{9.09,64.04,10302,0},{8.43,64.52,10302,0},{8.53,64.09,10302,0},{9.12,65.37,10302,0},{9.11,64.79,10302,0}},["lvl"]="27-28"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164429]=nil end
pfDB["units"]["data"][164430]={["coords"]={{8.37,67.76,10302,0},{8.73,63.29,10302,0},{9.06,63.12,10302,0},{8.81,65.58,10302,0}},["lvl"]="27-28"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164430]=nil end
pfDB["units"]["data"][164431]={["coords"]={{61.92,37.26,10302,0},{62.68,38.78,10302,0},{61.32,38.98,10302,0},{61.66,39.73,10302,0},{60.4,39.73,10302,0},{60.26,40.09,10302,0},{60.51,40.81,10302,0},{61.61,41.24,10302,0},{62.61,37.39,10302,0},{63.37,36.87,10302,0},{61.38,37.65,10302,0},{61.4,40.02,10302,0},{62.34,37.22,10302,0},{62.45,37.55,10302,0},{62.01,37.55,10302,0},{62.67,38.21,10302,0},{63.11,38.54,10302,0},{62.89,39.03,10302,0},{63.22,37.88,10302,0},{61.13,38.21,10302,0},{61.24,38.7,10302,0},{61.68,39.36,10302,0},{61.57,40.19,10302,0},{59.36,40.73,10302,0},{60.03,40.36,10302,0},{60.69,40.85,10302,0},{61.35,40.69,10302,0},{59.7,40.52,10302,0},{61.68,41.51,10302,0}},["lvl"]="23-24"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164431]=nil end
pfDB["units"]["data"][164432]={["coords"]={{62.75,38.89,10302,0}},["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164432]=nil end
pfDB["units"]["data"][164433]={["coords"]={{50.2,36.31,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164433]=nil end
pfDB["units"]["data"][164436]={["coords"]={{49.82,35.57,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164436]=nil end
pfDB["units"]["data"][164438]={["coords"]={{54.61,33.43,10302,0},{53.35,34.53,10302,0},{54.51,34.34,10302,0},{55.59,32.28,10302,0},{54.49,32.15,10302,0},{51.77,35.09,10302,0},{49.92,31.56,10302,0},{49.05,30.24,10302,0},{52.49,33.43,10302,0},{53.91,33.49,10302,0},{50.21,33.47,10302,0},{51.13,32.67,10302,0},{49.84,34.42,10302,0},{51.2,36,10302,0},{50.77,37.39,10302,0},{50.68,36.5,10302,0},{49.77,36.65,10302,0},{49.17,36.31,10302,0},{50.98,34.84,10302,0},{51.08,33.94,10302,0},{50.22,34.43,10302,0},{50.31,35.59,10302,0},{50.1,35.63,10302,0}},["lvl"]="25-26"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164438]=nil end
pfDB["units"]["data"][164441]={["coords"]={{49.03,28.22,10302,0}},["lvl"]="26"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164441]=nil end
pfDB["units"]["data"][164442]={["coords"]={{42.36,28.71,10302,0}},["fac"]="AH",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164442]=nil end
pfDB["units"]["data"][164443]={["coords"]={{39.1,26.53,10302,0},{40.81,27.64,10302,0},{40.5,26.79,10302,0},{41.42,26.79,10302,0},{41.5,29.05,10302,0},{41.34,29.32,10302,0}},["lvl"]="24-25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164443]=nil end
pfDB["units"]["data"][164447]={["coords"]={{37.53,27.48,10302,0},{37.52,28.39,10302,0},{37.4,26.14,10302,0},{36.12,25.78,10302,0},{42.07,27.07,10302,0},{41.18,27.44,10302,0},{40.9,27.21,10302,0},{40.5,27.17,10302,0},{40.87,28.96,10302,0},{40.32,26.48,10302,0}},["lvl"]="24-25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164447]=nil end
pfDB["units"]["data"][164448]={["coords"]={{33.74,25.15,10302,0}},["fac"]="AH",["lvl"]="45",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164448]=nil end
pfDB["units"]["data"][164449]={["coords"]={{37.93,27.45,10302,0},{38.06,28.59,10302,0},{38.11,29.69,10302,0},{37.39,26.83,10302,0},{34.22,26.32,10302,0},{34.39,28.11,10302,0},{35.96,30.48,10302,0},{36.3,25.38,10302,0},{36.54,27.73,10302,0},{36.63,26.16,10302,0},{34.88,30.41,10302,0}},["lvl"]="24-25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164449]=nil end
pfDB["units"]["data"][164450]={["coords"]={{50.45,26.89,10302,0}},["fac"]="AH",["lvl"]="40",["rnk"]="2"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164450]=nil end
pfDB["units"]["data"][164453]={["coords"]={{73.46,13.6,10302,0}},["fac"]="AH",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164453]=nil end
pfDB["units"]["data"][164454]={["coords"]={{73.61,14.03,10302,0}},["fac"]="AH",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164454]=nil end
pfDB["units"]["data"][164455]={["coords"]={{73.33,13.99,10302,0}},["fac"]="AH",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164455]=nil end
pfDB["units"]["data"][164459]={["coords"]={{72.24,10.2,10302,0},{72.45,9.45,10302,0},{71.46,10.72,10302,0},{71.46,11.74,10302,0},{71.78,8.93,10302,0},{71.01,8.14,10302,0},{69.9,9.61,10302,0},{69.7,8.48,10302,0},{68.33,9.5,10302,0},{70.93,9.46,10302,0},{68.62,8.51,10302,0},{68.95,8.84,10302,0},{68.84,9.34,10302,0},{70.49,11.16,10302,0},{70.85,9.42,10302,0},{71.37,11.98,10302,0},{72.26,12.31,10302,0},{72.37,11.16,10302,0},{67.93,10.17,10302,0},{67.88,11.07,10302,0},{68.21,11.65,10302,0},{67.55,12.15,10302,0},{68.1,12.81,10302,0},{67.77,12.64,10302,0}},["lvl"]="24-25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164459]=nil end
pfDB["units"]["data"][164460]={["coords"]={{66.09,24.58,10302,0}},["fac"]="AH",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164460]=nil end
pfDB["units"]["data"][164461]={["coords"]={{66.84,22.14,10302,0},{66.13,17.69,10302,0},{66.74,18.76,10302,0},{64.87,19.63,10302,0},{68.07,22.39,10302,0},{68.18,21.32,10302,0},{67.82,20.04,10302,0},{66.93,26.95,10302,0},{68.81,28.06,10302,0},{70.46,25.26,10302,0},{65.86,15.54,10302,0}},["lvl"]="24-25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164461]=nil end
pfDB["units"]["data"][164462]={["coords"]={{64.85,17.4,10302,0}},["fac"]="AH",["lvl"]="40"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164462]=nil end
pfDB["units"]["data"][164464]={["coords"]={{75.97,5.95,10302,0}},["fac"]="AH",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164464]=nil end
pfDB["units"]["data"][164466]={["coords"]={{83.21,6.03,10302,0}},["fac"]="A",["lvl"]="31"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164466]=nil end
pfDB["units"]["data"][164469]={["coords"]={{82.55,10.66,10302,0},{82.61,11.4,10302,0},{83.32,10.37,10302,0},{83.32,11.49,10302,0},{83.82,11.82,10302,0},{84.24,12.06,10302,0},{84.59,11.61,10302,0},{84.7,12.23,10302,0},{83.27,12.64,10302,0},{83.82,13.06,10302,0},{84.37,13.47,10302,0},{83.54,13.88,10302,0},{82.86,14.09,10302,0},{82.44,10.99,10302,0},{82.17,12.06,10302,0},{84.65,13.06,10302,0},{83.54,14.5,10302,0}},["lvl"]="27"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164469]=nil end
pfDB["units"]["data"][164470]={["coords"]={{80.64,17.45,10302,0},{80.02,16.98,10302,0},{81.2,16.57,10302,0},{81.48,16.36,10302,0},{81.75,17.19,10302,0},{79.83,18.01,10302,0},{80.1,19.04,10302,0},{80.79,19.46,10302,0},{81.89,18.63,10302,0},{81.75,15.95,10302,0}},["lvl"]="26-27"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164470]=nil end
pfDB["units"]["data"][164472]={["coords"]={{82.72,4.8,10302,0}},["fac"]="AH",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164472]=nil end
pfDB["units"]["data"][164473]={["coords"]={{76.52,16.26,10302,0},{75.97,15.74,10302,0},{75.28,15.12,10302,0},{75.84,14.5,10302,0},{75.28,13.88,10302,0},{76.39,14.09,10302,0},{76.52,14.91,10302,0},{76.88,15.74,10302,0},{74.6,15.33,10302,0},{75.97,13.68,10302,0},{73.49,13.06,10302,0},{73.08,12.44,10302,0},{72.26,11.82,10302,0},{71.79,10.78,10302,0},{72.59,10.17,10302,0},{71.29,9.96,10302,0},{72.26,9.55,10302,0},{71.84,8.31,10302,0},{72.81,8.1,10302,0},{71.93,9.42,10302,0},{71.57,8.22,10302,0},{73.49,10.58,10302,0},{73.63,9.34,10302,0},{71.59,11.49,10302,0}},["lvl"]="27-28"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164473]=nil end
pfDB["units"]["data"][164474]={["coords"]={{71.7,8.95,10302,0}},["lvl"]="29"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164474]=nil end
pfDB["units"]["data"][164475]={["coords"]={{79.11,36.6,10302,0}},["fac"]="AH",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164475]=nil end
pfDB["units"]["data"][164476]={["coords"]={{78.39,28.93,10302,0},{78.73,28.42,10302,0},{78.81,27.84,10302,0},{79,29.25,10302,0},{78.86,29.74,10302,0},{79.14,29.99,10302,0},{79.19,28.71,10302,0},{78.59,28.34,10302,0},{78.81,30.32,10302,0}},["lvl"]="27-28"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164476]=nil end
pfDB["units"]["data"][164477]={["coords"]={{79.5,42.19,10302,0},{79.73,41.72,10302,0},{79.98,41.35,10302,0},{79.63,42.59,10302,0},{79.69,43,10302,0},{79.69,43.41,10302,0},{80.19,43.21,10302,0},{80.41,43.54,10302,0}},["lvl"]="26-27"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164477]=nil end
pfDB["units"]["data"][164478]={["coords"]={{81.8,32.54,10302,0}},["lvl"]="29"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164478]=nil end
pfDB["units"]["data"][164494]={["coords"]={{12.8,39.39,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164494]=nil end
pfDB["units"]["data"][164495]={["coords"]={{20.86,71.01,10302,0},{22.42,72.58,10302,0},{23.12,72.07,10302,0}},["lvl"]="21-22",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164495]=nil end
pfDB["units"]["data"][164496]={["coords"]={{20.92,70.85,10302,0},{23.56,72.19,10302,0},{22.56,72.27,10302,0}},["lvl"]="21-22",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164496]=nil end
pfDB["units"]["data"][164501]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164501]=nil end
pfDB["units"]["data"][164503]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164503]=nil end
pfDB["units"]["data"][164505]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164505]=nil end
pfDB["units"]["data"][164506]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164506]=nil end
pfDB["units"]["data"][164507]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164507]=nil end
pfDB["units"]["data"][164508]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164508]=nil end
pfDB["units"]["data"][164509]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164509]=nil end
pfDB["units"]["data"][164511]={["coords"]={{33.79,65.68,10302,0},{36.49,65.36,10302,0},{38.52,65.27,10302,0},{39.02,65.68,10302,0},{40.63,66.18,10302,0}},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164511]=nil end
pfDB["units"]["data"][164513]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164513]=nil end
pfDB["units"]["data"][164515]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164515]=nil end
pfDB["units"]["data"][164516]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164516]=nil end
pfDB["units"]["data"][164519]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164519]=nil end
pfDB["units"]["data"][164520]={["coords"]={{63.21,88.69,10302,0},{63.64,87.29,10302,0},{62.22,86.79,10302,0},{61.16,83.74,10302,0},{62.52,85.27,10302,0}},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164520]=nil end
pfDB["units"]["data"][164521]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164521]=nil end
pfDB["units"]["data"][164524]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164524]=nil end
pfDB["units"]["data"][164525]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164525]=nil end
pfDB["units"]["data"][164526]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164526]=nil end
pfDB["units"]["data"][164530]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164530]=nil end
pfDB["units"]["data"][164533]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164533]=nil end
pfDB["units"]["data"][164534]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164534]=nil end
pfDB["units"]["data"][164556]={["coords"]={{13.48,37.46,10302,0}},["fac"]="A",["lvl"]="42"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164556]=nil end
pfDB["units"]["data"][164557]={["coords"]={{74.15,68.92,10302,0},{77.28,78.07,10302,0},{76.55,59.46,10302,0},{75.1,56.21,10302,0},{75.65,77.46,10302,0},{72.92,73.51,10302,0},{72.1,72.04,10302,0},{72.44,74.17,10302,0},{72.39,69.05,10302,0},{75.04,58.68,10302,0},{77.63,81.41,10302,0},{77.95,81.74,10302,0}},["lvl"]="22-23"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164557]=nil end
pfDB["units"]["data"][164567]={["coords"]={{43.43,26.38,10302,0},{40.76,27.35,10302,0},{40.21,27.92,10302,0},{40.59,28.63,10302,0},{41.69,27.59,10302,0},{41.09,27.43,10302,0},{40.04,27.72,10302,0}},["lvl"]="24-25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164567]=nil end
pfDB["units"]["data"][164589]={["coords"]={{42.69,61.33,10302,0}},["fac"]="AH",["lvl"]="20"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164589]=nil end
pfDB["units"]["data"][164593]={["coords"]={{28.04,66.34,10302,0}},["fac"]="AH",["lvl"]="47"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164593]=nil end
pfDB["units"]["data"][164594]={["coords"]={{46.61,67.09,10302,0}},["fac"]="AH",["lvl"]="51"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164594]=nil end
pfDB["units"]["data"][164595]={["coords"]={{34.03,47.94,10302,0}},["fac"]="AH",["lvl"]="21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164595]=nil end
pfDB["units"]["data"][164596]={["coords"]={{33.96,48.28,10302,0}},["fac"]="AH",["lvl"]="21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164596]=nil end
pfDB["units"]["data"][164597]={["coords"]={{30.7,50.8,10302,0}},["fac"]="AH",["lvl"]="20"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164597]=nil end
pfDB["units"]["data"][164598]={["coords"]={{14.8,37.52,10302,0}},["lvl"]="22"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164598]=nil end
pfDB["units"]["data"][164599]={["coords"]={{33.2,21.57,10302,0},{33.59,21.96,10302,0},{32.06,19.46,10302,0},{32.88,19.66,10302,0},{32.19,20.08,10302,0},{33.71,20.49,10302,0},{32.06,20.7,10302,0},{32.11,21.4,10302,0},{32.06,22.14,10302,0},{33.71,22.35,10302,0},{33.1,22.14,10302,0},{27.93,21.07,10302,0},{27.93,21.65,10302,0},{27.65,21.98,10302,0}},["lvl"]="24-25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164599]=nil end
pfDB["units"]["data"][164638]={["coords"]={{69.99,22.14,10302,0}},["fac"]="AH",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164638]=nil end
pfDB["units"]["data"][164806]={["coords"]={{30.5,17.67,10302,0}},["fac"]="AH",["lvl"]="1",["rnk"]="3"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164806]=nil end
pfDB["units"]["data"][164897]={["coords"]={{22.41,62.85,10302,0},{21.8,65.92,10302,0},{22.17,69.41,10302,0},{25.57,71.37,10302,0},{24.81,71.36,10302,0},{24.78,72.99,10302,0},{27.8,73.69,10302,0},{30.73,72.09,10302,0},{31.49,75.21,10302,0}},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164897]=nil end
pfDB["units"]["data"][164898]={["coords"]={{25.73,71.46,10302,0},{24.83,71.38,10302,0},{26.65,74.54,10302,0},{24.94,73.11,10302,0},{30.75,72.16,10302,0},{30.06,74.25,10302,0},{31.54,70.35,10302,0}},["fac"]="AH",["lvl"]="29"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164898]=nil end
pfDB["units"]["data"][164910]={["coords"]={{65.33,68.28,1519,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164910]=nil end
pfDB["units"]["data"][164911]={["coords"]={{60.85,32.98,1519,0}},["fac"]="A",["lvl"]="17"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164911]=nil end
pfDB["units"]["data"][164916]={["coords"]={{30.68,18.84,10302,0}},["lvl"]="26"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164916]=nil end
pfDB["units"]["data"][164943]={["coords"]={{32.76,45.16,10302,0}},["fac"]="AH",["lvl"]="32"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164943]=nil end
pfDB["units"]["data"][164944]={["coords"]={{81.04,25.17,1519,0},{42.64,72.54,10302,0},{38.61,73.75,10302,0},{38.46,71.96,10302,0},{45.28,73.61,10302,0},{38.24,67.47,10302,0},{35.69,59.59,10302,0},{34.93,59.25,10302,0},{35.51,64.89,10302,0},{31.89,64.26,10302,0},{23.64,50.72,10302,0},{25.86,43.01,10302,0},{35.93,75.16,10302,0},{42.98,72.81,10302,0},{33.65,70.19,10302,0},{42.51,63.04,10302,0},{54.48,78.37,10302,0},{50.2,78.38,10302,0},{17.42,71.72,10302,0},{18.02,71.83,10302,0},{17.37,71.67,10302,0},{21.62,70.85,10302,0},{17.82,70.98,10302,0},{26.75,68.54,10302,0},{29.21,64.03,10302,0},{23.78,61.41,10302,0},{28.9,59.18,10302,0},{26.41,52.88,10302,0},{27.72,50.67,10302,0},{27.45,50.21,10302,0},{18.93,51.8,10302,0},{22.61,47.08,10302,0},{29.95,41.81,10302,0},{33.27,57.23,10302,0},{38.79,53.92,10302,0},{34.37,49.42,10302,0},{34.84,47.64,10302,0},{33.64,49.02,10302,0},{31.61,46.03,10302,0},{42.24,40.99,10302,0},{52.08,50.34,10302,0},{71.15,64.65,10302,0},{16.14,64.12,10302,0},{70.93,90.59,10302,0},{43.31,72.51,10302,0},{46.8,35.46,10302,0},{31.3,44.63,10302,0},{16.83,33.96,10302,0},{31.49,54.72,10302,0},{13.76,39.6,10302,0},{31.2,65.37,10302,0},{31.86,48.52,10302,0},{25.05,69.11,10302,0},{28.29,66.91,10302,0},{39.6,72.35,10302,0},{40,73.22,10302,0},{28.64,65.86,10302,0},{41.85,59.99,10302,0},{47.13,40.93,10302,0},{76.33,57.91,10302,0},{28.93,66.18,10302,0},{33.62,45.89,10302,0},{20.61,51.92,10302,0},{18.96,51.13,10302,0},{32.34,47.84,10302,0},{30.69,49.83,10302,0},{34.8,58.95,10302,0},{33.08,47.45,10302,0},{42.83,48.96,10302,0},{25.68,51,10302,0},{35.69,44.94,10302,0},{33.99,47.15,10302,0},{27.52,40.3,10302,0},{15.55,35.3,10302,0},{35.05,46.4,10302,0},{19.46,51.93,10302,0},{20.06,49.7,10302,0},{43,71.81,10302,0},{46.05,75.08,10302,0},{70.25,48.54,10302,0}},["fac"]="AH",["lvl"]="18-21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164944]=nil end
pfDB["units"]["data"][164949]={["coords"]={{65.06,88.31,10302,0}},["fac"]="AH",["lvl"]="1",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164949]=nil end
pfDB["units"]["data"][164976]={["coords"]={{67.54,19.54,10302,0}},["fac"]="AH",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164976]=nil end
pfDB["units"]["data"][164979]={["coords"]={{26.4,51.24,10302,0}},["fac"]="A",["lvl"]="23"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164979]=nil end
pfDB["units"]["data"][164980]={["coords"]={{61.93,30.25,1519,0}},["fac"]="A",["lvl"]="27"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164980]=nil end
pfDB["units"]["data"][164981]={["coords"]={{62.25,30.21,1519,0}},["fac"]="A",["lvl"]="16"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164981]=nil end
pfDB["units"]["data"][164994]={["coords"]={{12.12,38.61,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164994]=nil end
pfDB["units"]["data"][164995]={["coords"]={{15.43,35.15,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164995]=nil end
pfDB["units"]["data"][164996]={["coords"]={{13.44,39.17,10302,0}},["fac"]="A",["lvl"]="25"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164996]=nil end
pfDB["units"]["data"][164997]={["coords"]={{14.94,36.51,10302,0},{14.49,36.98,10302,0},{14.64,35.09,10302,0},{14.1,35.76,10302,0},{14.82,36.19,10302,0},{15.58,35.7,10302,0},{15.87,36.86,10302,0},{14.18,35.7,10302,0}},["lvl"]="20-21"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164997]=nil end
pfDB["units"]["data"][164998]={["coords"]={{65.01,25.84,10302,0}},["fac"]="AH",["lvl"]="33"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][164998]=nil end
pfDB["units"]["data"][165502]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][165502]=nil end
pfDB["units"]["data"][165503]={["coords"]={{57.56,16.43,10302,0},{57.35,16.22,10302,0},{57.25,16.69,10302,0},{57.36,16.77,10302,0},{56.26,17.41,10302,0},{56.27,17.72,10302,0},{56.16,17.43,10302,0},{55.47,20.06,10302,0},{55.29,20.08,10302,0},{55.38,19.81,10302,0}},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][165503]=nil end
pfDB["units"]["data"][165513]={["coords"]={{64.69,25.73,10302,0}},["fac"]="AH",["lvl"]="30"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][165513]=nil end
pfDB["units"]["data"][165516]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][165516]=nil end
pfDB["units"]["data"][165517]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][165517]=nil end
pfDB["units"]["data"][165518]={["coords"]={{81.58,44.21,10302,0}},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][165518]=nil end
pfDB["units"]["data"][262704]={["coords"]={},["lvl"]="60",["rnk"]="3"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][262704]=nil end
pfDB["units"]["data"][362704]={["coords"]={},["lvl"]="60",["rnk"]="3"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][362704]=nil end
pfDB["units"]["data"][445303]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][445303]=nil end
pfDB["units"]["data"][445304]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][445304]=nil end
pfDB["units"]["data"][776785]={["coords"]={{55.88,53.87,40,0}},["fac"]="A",["lvl"]="11"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][776785]=nil end
pfDB["units"]["data"][9312001]={["coords"]={{37.79,3.28,33,0}},["fac"]="A",["lvl"]="40"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][9312001]=nil end
pfDB["units"]["data"][9312002]={["coords"]={{32.2,27.59,33,0}},["fac"]="H",["lvl"]="40"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][9312002]=nil end
pfDB["units"]["data"][9312003]={["coords"]={{43.2,19.21,33,0}},["lvl"]="37"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][9312003]=nil end
pfDB["units"]["data"][9916113]={["coords"]={{22.08,53.12,12,0}},["fac"]="AH",["lvl"]="60"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][9916113]=nil end
pfDB["units"]["data"][9916114]={["coords"]={{68.84,28.81,1637,0}},["fac"]="AH",["lvl"]="60"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][9916114]=nil end
pfDB["units"]["data"][9916222]={["coords"]={{78.24,51.41,47,0}},["lvl"]="60",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][9916222]=nil end
pfDB["units"]["data"][9916223]={["coords"]={{50.3,33.29,357,0}},["lvl"]="60",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][9916223]=nil end
pfDB["units"]["data"][9916224]={["coords"]={{65.71,90.86,16,0}},["lvl"]="60",["rnk"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][9916224]=nil end
pfDB["units"]["data"][9920210]={["coords"]={},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][9920210]=nil end
pfDB["units"]["data"][9920211]={["coords"]={{43.84,59.76,10302,0}},["fac"]="AH",["lvl"]="1"}; if pfDB["units"]["data-tbc"] then pfDB["units"]["data-tbc"][9920211]=nil end

-- New & updated CoA Objects (coords)
pfDB["objects"]["data"][422000]={["coords"]={}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][422000]=nil end
pfDB["objects"]["data"][1804480]={["coords"]={{62.41,37.86,17,0},{28.1,75.3,33,0},{51.7,28.7,440,0},{61.2,38.2,618,0},{32.8,64.4,3523,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][1804480]=nil end
pfDB["objects"]["data"][2300631]={["coords"]={{39.6,74.1,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300631]=nil end
pfDB["objects"]["data"][2300632]={["coords"]={{38.55,73.67,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300632]=nil end
pfDB["objects"]["data"][2300633]={["coords"]={{32.85,31.58,10302,0},{31.56,30.71,10302,0},{33.89,30.92,10302,0},{35.76,32.67,10302,0},{34.4,32.72,10302,0},{34.67,26.73,10302,0},{35.72,22.06,10302,0},{36.57,23.11,10302,0},{38.43,25.28,10302,0},{37.4,24.62,10302,0},{37.51,20.74,10302,0},{38.97,24.81,10302,0},{38.55,22.56,10302,0},{32.06,31.31,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300633]=nil end
pfDB["objects"]["data"][2300635]={["coords"]={{38.44,78.21,10302,0},{39.27,78.38,10302,0},{39.24,77.29,10302,0},{39.13,76.64,10302,0},{39.72,76.66,10302,0},{38.51,76.35,10302,0},{38.61,76.98,10302,0},{38.08,76.7,10302,0},{36.98,75.66,10302,0},{37.12,76.08,10302,0},{38.23,74.99,10302,0},{38.4,74.68,10302,0},{38.22,74.13,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300635]=nil end
pfDB["objects"]["data"][2300636]={["coords"]={}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300636]=nil end
pfDB["objects"]["data"][2300640]={["coords"]={{45.54,74.11,10302,0},{45.49,74.05,10302,0},{45.43,73.99,10302,0},{45.37,73.93,10302,0},{45.32,73.87,10302,0},{45.26,73.81,10302,0},{45.21,73.75,10302,0},{45.15,73.69,10302,0},{45.58,74.03,10302,0},{45.53,73.97,10302,0},{45.47,73.91,10302,0},{45.41,73.85,10302,0},{45.36,73.79,10302,0},{45.3,73.73,10302,0},{45.25,73.66,10302,0},{45.19,73.6,10302,0},{45.62,73.95,10302,0},{45.57,73.89,10302,0},{45.51,73.83,10302,0},{45.45,73.77,10302,0},{45.4,73.71,10302,0},{45.34,73.64,10302,0},{45.29,73.58,10302,0},{45.23,73.52,10302,0},{45.66,73.87,10302,0},{45.61,73.81,10302,0},{45.55,73.75,10302,0},{45.49,73.69,10302,0},{45.44,73.63,10302,0},{45.38,73.56,10302,0},{45.33,73.5,10302,0},{45.27,73.44,10302,0},{45.7,73.79,10302,0},{45.65,73.73,10302,0},{45.59,73.67,10302,0},{45.53,73.61,10302,0},{45.48,73.54,10302,0},{45.42,73.48,10302,0},{45.37,73.42,10302,0},{45.31,73.36,10302,0},{45.74,73.71,10302,0},{45.69,73.65,10302,0},{45.63,73.59,10302,0},{45.58,73.53,10302,0},{45.52,73.46,10302,0},{45.46,73.4,10302,0},{45.41,73.34,10302,0},{45.35,73.28,10302,0},{45.78,73.63,10302,0},{45.73,73.57,10302,0},{45.67,73.51,10302,0},{45.62,73.44,10302,0},{45.56,73.38,10302,0},{45.5,73.32,10302,0},{45.45,73.26,10302,0},{45.39,73.19,10302,0},{45.82,73.55,10302,0},{45.77,73.49,10302,0},{45.71,73.43,10302,0},{45.66,73.36,10302,0},{45.6,73.3,10302,0},{45.54,73.24,10302,0},{45.49,73.17,10302,0},{45.43,73.11,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300640]=nil end
pfDB["objects"]["data"][2300642]={["coords"]={{45.94,74.72,10302,0},{45.98,74.78,10302,0},{46.03,74.83,10302,0},{45.91,74.78,10302,0},{45.99,74.88,10302,0},{45.88,74.83,10302,0},{45.91,74.88,10302,0},{45.95,74.92,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300642]=nil end
pfDB["objects"]["data"][2300643]={["coords"]={{44.47,72.99,10302,0},{44.47,72.98,10302,0},{44.46,72.99,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300643]=nil end
pfDB["objects"]["data"][2300644]={["coords"]={{47.26,74.26,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300644]=nil end
pfDB["objects"]["data"][2300656]={["coords"]={{43.29,58.16,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300656]=nil end
pfDB["objects"]["data"][2300657]={["coords"]={{28.97,64.21,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300657]=nil end
pfDB["objects"]["data"][2300659]={["coords"]={{24.21,66.35,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300659]=nil end
pfDB["objects"]["data"][2300660]={["coords"]={{26.55,63.3,10302,0},{28.3,62.88,10302,0},{23.48,60.38,10302,0},{25.32,61.5,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300660]=nil end
pfDB["objects"]["data"][2300661]={["coords"]={{36.47,40.75,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300661]=nil end
pfDB["objects"]["data"][2300663]={["coords"]={{38.53,42.59,10302,0},{41.82,42.35,10302,0},{39.89,41.57,10302,0},{38.5,41.43,10302,0},{38.79,41.04,10302,0},{39.88,40.79,10302,0},{41,40.64,10302,0},{41.46,40.53,10302,0},{41.08,40.11,10302,0},{41.78,39.93,10302,0},{38.98,39.8,10302,0},{40.3,39.75,10302,0},{39.66,39.71,10302,0},{40.62,39.41,10302,0},{40.1,39.36,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300663]=nil end
pfDB["objects"]["data"][2300664]={["coords"]={{53.7,41.27,10302,0},{53.77,41.18,10302,0},{53.85,42.27,10302,0},{53.75,41.39,10302,0},{53.84,41.51,10302,0},{53.79,41.81,10302,0},{53.8,41.22,10302,0},{53.77,41.69,10302,0},{53.81,41.42,10302,0},{54.05,41.86,10302,0},{53.75,42.03,10302,0},{53.87,41.27,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300664]=nil end
pfDB["objects"]["data"][2300665]={["coords"]={{53.65,41.49,10302,0},{53.68,41.6,10302,0},{53.67,41.57,10302,0},{53.7,41.77,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300665]=nil end
pfDB["objects"]["data"][2300666]={["coords"]={{53.84,41.83,10302,0},{53.93,42.18,10302,0},{54,42.13,10302,0},{53.93,41.31,10302,0},{53.82,41.99,10302,0},{53.88,41.68,10302,0},{53.95,41.99,10302,0},{53.64,41.59,10302,0},{53.82,41.36,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300666]=nil end
pfDB["objects"]["data"][2300669]={["coords"]={{49.47,51.14,10302,0},{49.66,51.84,10302,0},{49.33,51.63,10302,0},{50.09,51.55,10302,0},{50.23,51,10302,0},{50.1,52.14,10302,0},{49.99,52.25,10302,0},{50.43,51.21,10302,0},{50.45,51.19,10302,0},{48.92,51.69,10302,0},{50.44,51.99,10302,0},{49.11,50.12,10302,0},{48.07,50.45,10302,0},{48.22,53.05,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300669]=nil end
pfDB["objects"]["data"][2300670]={["coords"]={{49.1,50.27,10302,0},{48.93,50.52,10302,0},{49.39,50.76,10302,0},{48.98,51.05,10302,0},{49.55,51.96,10302,0},{48.89,52.13,10302,0},{50.09,52.54,10302,0},{50.38,52.25,10302,0},{50.5,51.76,10302,0},{50.57,51.38,10302,0},{50.5,51.05,10302,0},{50.17,50.52,10302,0},{49.46,50.39,10302,0},{48.77,51.34,10302,0},{49.22,51.88,10302,0},{50.31,50.91,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300670]=nil end
pfDB["objects"]["data"][2300683]={["coords"]={{61.16,70.71,10302,0},{61.27,70.55,10302,0},{61.32,70.38,10302,0},{60.99,70.46,10302,0},{60.94,70.13,10302,0},{60.83,69.8,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300683]=nil end
pfDB["objects"]["data"][2300684]={["coords"]={{74.42,63.04,10302,0},{72.81,63.65,10302,0},{74.32,64.27,10302,0},{72.53,65.1,10302,0},{72.86,65.84,10302,0},{72.67,67.37,10302,0},{73.69,64.19,10302,0},{75.15,62.82,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300684]=nil end
pfDB["objects"]["data"][2300686]={["coords"]={{59.93,59.64,10302,0},{59.91,59.93,10302,0},{59.91,60.22,10302,0},{60.28,59.64,10302,0},{60.2,59.89,10302,0},{60.21,60.14,10302,0},{60.11,60.39,10302,0},{60.07,60.88,10302,0},{59.81,59.23,10302,0},{60.14,59.23,10302,0},{60.48,59.23,10302,0},{59.45,58.98,10302,0},{60.86,58.98,10302,0},{59.33,58.73,10302,0},{60.73,59.4,10302,0},{60.11,60.59,10302,0},{60.35,59.85,10302,0},{60.36,60.16,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300686]=nil end
pfDB["objects"]["data"][2300687]={["coords"]={{57.14,47.09,10302,0},{59.39,50.26,10302,0},{59.71,50.06,10302,0},{59.15,49.36,10302,0},{57.26,49.38,10302,0},{56.7,50.92,10302,0},{57.68,50.43,10302,0},{57.05,52.07,10302,0},{56.43,52.61,10302,0},{58.43,48.93,10302,0},{59.26,49.67,10302,0},{58.41,50.68,10302,0},{57.13,48.78,10302,0},{58.38,52.66,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300687]=nil end
pfDB["objects"]["data"][2300689]={["coords"]={{27.69,69.37,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300689]=nil end
pfDB["objects"]["data"][2300690]={["coords"]={{60.91,57.68,10302,0},{60.82,60.72,10302,0},{60.88,59.09,10302,0},{60.03,61.11,10302,0},{59.76,62.46,10302,0},{59.7,57.88,10302,0},{59.6,59.7,10302,0},{59.04,61.1,10302,0},{58.95,58.96,10302,0},{58.43,57.37,10302,0},{58.11,59.48,10302,0},{58.13,55.65,10302,0},{57.99,61.58,10302,0},{57.02,57.34,10302,0},{56.81,61.25,10302,0},{56.81,54.96,10302,0},{56.61,59.56,10302,0},{55.89,58.34,10302,0},{55.89,55.83,10302,0},{55.73,60.94,10302,0},{55.07,56.91,10302,0},{54.9,59.3,10302,0},{54.62,61.88,10302,0},{54.22,57.84,10302,0},{53.66,60.41,10302,0},{53.07,58.51,10302,0},{52.2,62.24,10302,0},{51.13,62.97,10302,0},{50.91,61.37,10302,0},{50.07,63.23,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300690]=nil end
pfDB["objects"]["data"][2300691]={["coords"]={{26.47,65.21,10302,0},{26.25,65.98,10302,0},{26.23,65.63,10302,0},{26.05,65.99,10302,0},{25.75,65.99,10302,0},{25.94,65.57,10302,0},{25.7,65.57,10302,0},{25.57,65.34,10302,0},{26.19,65.18,10302,0},{26.07,65.18,10302,0},{25.45,65.5,10302,0},{25.54,65.76,10302,0},{25.04,65.55,10302,0},{24.91,65.48,10302,0},{25.38,65.08,10302,0},{25.14,65.02,10302,0},{25.17,65.34,10302,0},{25.3,65.26,10302,0},{26.12,65.84,10302,0},{25.6,68.36,10302,0},{26.22,65.41,10302,0},{24.98,65.32,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300691]=nil end
pfDB["objects"]["data"][2300693]={["coords"]={{36.03,68.09,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300693]=nil end
pfDB["objects"]["data"][2300695]={["coords"]={{27.66,78.87,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300695]=nil end
pfDB["objects"]["data"][2300699]={["coords"]={{62.85,35.75,10302,0},{62.52,34.87,10302,0},{62.41,34.94,10302,0},{63.34,34.95,10302,0},{63.02,35.25,10302,0},{64.38,35.28,10302,0},{64.13,35.44,10302,0},{63.89,35.11,10302,0},{63.64,35.28,10302,0},{63.39,35.44,10302,0},{63.17,35.11,10302,0},{62.78,35.44,10302,0},{62.56,35.11,10302,0},{62.32,35.28,10302,0},{62.07,35.44,10302,0},{61.82,35.11,10302,0},{61.6,35.28,10302,0},{63.72,35.61,10302,0},{63.5,34.95,10302,0},{62.95,35.61,10302,0},{62.73,34.95,10302,0},{62.21,35.61,10302,0},{62.01,34.95,10302,0},{64,35.28,10302,0},{62.62,35.28,10302,0},{64.27,35.61,10302,0},{64.22,34.95,10302,0},{61.96,35.28,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300699]=nil end
pfDB["objects"]["data"][2300700]={["coords"]={{67.72,43.72,10302,0},{63.2,41.02,10302,0},{63.17,41.55,10302,0},{66.47,46.3,10302,0},{70.6,46.76,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300700]=nil end
pfDB["objects"]["data"][2300701]={["coords"]={{66.95,43.84,10302,0},{67.29,41.01,10302,0},{69.94,47.87,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300701]=nil end
pfDB["objects"]["data"][2300702]={["coords"]={{64.62,44.55,10302,0},{70.33,48.16,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300702]=nil end
pfDB["objects"]["data"][2300703]={["coords"]={{65.4,41.07,10302,0},{62.58,41.28,10302,0},{67.27,47.25,10302,0},{67.85,46.01,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300703]=nil end
pfDB["objects"]["data"][2300704]={["coords"]={{65.81,43.96,10302,0},{65.33,43.56,10302,0},{64.71,43.49,10302,0},{65.37,44.03,10302,0},{68.13,41.97,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300704]=nil end
pfDB["objects"]["data"][2300705]={["coords"]={{65.64,43.68,10302,0},{70.36,47.75,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300705]=nil end
pfDB["objects"]["data"][2300706]={["coords"]={{64.41,40.93,10302,0},{70.71,47.29,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300706]=nil end
pfDB["objects"]["data"][2300708]={["coords"]={{50.39,34.74,10302,0},{50.04,34.66,10302,0},{49.95,35.15,10302,0},{50.17,35.73,10302,0},{50.59,35.85,10302,0},{49.73,35.73,10302,0},{49.82,35.85,10302,0},{50.48,36.21,10302,0},{50.5,36.23,10302,0},{49.95,36.35,10302,0},{50.97,36.64,10302,0},{49.43,36.27,10302,0},{49.15,35.98,10302,0},{50.64,37.13,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300708]=nil end
pfDB["objects"]["data"][2300709]={["coords"]={{41.76,28.44,10302,0},{41.54,29.28,10302,0},{40.51,27.99,10302,0},{41.03,26.44,10302,0},{40.45,27.1,10302,0},{40.62,26.87,10302,0},{40.61,27.53,10302,0},{41.24,26.5,10302,0},{41.43,26.93,10302,0},{41.43,27.33,10302,0},{39.39,26.27,10302,0},{39.3,26.15,10302,0},{38.98,26.52,10302,0},{41.89,28.17,10302,0},{41.47,28.96,10302,0},{41.73,28.73,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300709]=nil end
pfDB["objects"]["data"][2300710]={["coords"]={{73.18,13.7,10302,0},{73.77,13.72,10302,0},{73.23,13.92,10302,0},{73.65,13.88,10302,0},{73.12,14.19,10302,0},{73.76,14.23,10302,0},{73.27,14.4,10302,0},{73.59,14.4,10302,0},{73.45,14.58,10302,0},{73.36,14.75,10302,0},{73.56,14.96,10302,0},{73.32,15.14,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300710]=nil end
pfDB["objects"]["data"][2300711]={["coords"]={{73.36,13.45,10302,0},{73.58,13.45,10302,0},{73.22,14.5,10302,0},{73.69,14.5,10302,0},{73.22,14.67,10302,0},{73.69,14.67,10302,0},{73.22,14.83,10302,0},{73.69,14.83,10302,0},{73.15,13.82,10302,0},{73.71,13.9,10302,0},{73.45,15.06,10302,0},{73.4,14.32,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300711]=nil end
pfDB["objects"]["data"][2300712]={["coords"]={{73.18,13.7,10302,0},{73.77,13.72,10302,0},{73.23,13.92,10302,0},{73.65,13.88,10302,0},{73.12,14.19,10302,0},{73.76,14.23,10302,0},{73.27,14.4,10302,0},{73.59,14.4,10302,0},{73.45,14.58,10302,0},{73.36,14.75,10302,0},{73.56,14.96,10302,0},{73.32,15.14,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300712]=nil end
pfDB["objects"]["data"][2300713]={["coords"]={{73.36,13.45,10302,0},{73.58,13.45,10302,0},{73.22,14.5,10302,0},{73.69,14.5,10302,0},{73.22,14.67,10302,0},{73.69,14.67,10302,0},{73.22,14.83,10302,0},{73.69,14.83,10302,0},{73.15,13.82,10302,0},{73.71,13.9,10302,0},{73.45,15.06,10302,0},{73.4,14.32,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300713]=nil end
pfDB["objects"]["data"][2300714]={["coords"]={{66.91,21,10302,0},{66.99,21.29,10302,0},{67.23,20.86,10302,0},{67.27,20.96,10302,0},{67.13,21.07,10302,0},{67.24,21.01,10302,0},{66.89,20.74,10302,0},{66.8,21.19,10302,0},{67.13,21.48,10302,0},{67.35,21.27,10302,0},{67.35,20.74,10302,0},{67.11,20.61,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300714]=nil end
pfDB["objects"]["data"][2300715]={["coords"]={{42.71,61.19,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300715]=nil end
pfDB["objects"]["data"][2300716]={["coords"]={{34.05,47.05,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300716]=nil end
pfDB["objects"]["data"][2300717]={["coords"]={{50.59,27.31,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300717]=nil end
pfDB["objects"]["data"][2300718]={["coords"]={{50.59,27.58,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300718]=nil end
pfDB["objects"]["data"][2300807]={["coords"]={{54.12,41.98,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2300807]=nil end
pfDB["objects"]["data"][2301662]={["coords"]={{66.25,37.18,10302,0},{66.61,37.63,10302,0},{66.56,37.13,10302,0},{66.2,37.71,10302,0},{65.95,34.82,10302,0},{65.98,34.37,10302,0},{65.54,35.03,10302,0},{62.48,39.57,10302,0},{62.78,40.19,10302,0},{62.78,39.74,10302,0},{62.43,40.23,10302,0},{60.2,34.99,10302,0},{59.87,35.48,10302,0},{59.87,34.99,10302,0},{60.2,35.48,10302,0},{58.6,35.36,10302,0},{58.21,35.94,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2301662]=nil end
pfDB["objects"]["data"][2301663]={["coords"]={{62.23,35.85,10302,0},{62.23,34.12,10302,0},{63.72,35.94,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2301663]=nil end
pfDB["objects"]["data"][2302000]={["coords"]={{71.76,8.72,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2302000]=nil end
pfDB["objects"]["data"][2302001]={["coords"]={{74.87,8.1,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2302001]=nil end
pfDB["objects"]["data"][2302002]={["coords"]={{73.85,9.75,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2302002]=nil end
pfDB["objects"]["data"][2302003]={["coords"]={{72.81,11.61,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2302003]=nil end
pfDB["objects"]["data"][2302004]={["coords"]={{75.01,15.53,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2302004]=nil end
pfDB["objects"]["data"][2302005]={["coords"]={{72.53,7.89,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2302005]=nil end
pfDB["objects"]["data"][2302010]={["coords"]={{75.73,36.35,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2302010]=nil end
pfDB["objects"]["data"][2302011]={["coords"]={{62.23,2.63,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2302011]=nil end
pfDB["objects"]["data"][2310423]={["coords"]={{34.55,48.23,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2310423]=nil end
pfDB["objects"]["data"][2310431]={["coords"]={{59.97,38.24,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2310431]=nil end
pfDB["objects"]["data"][2310432]={["coords"]={{64.27,39.61,10302,0},{61.9,39.47,10302,0},{61.33,37.63,10302,0},{60.38,38.49,10302,0},{60.45,35.52,10302,0},{59.84,37.49,10302,0},{60.37,33.93,10302,0},{60.03,32.02,10302,0},{65.31,39.64,10302,0},{66.4,36.77,10302,0},{64.43,34.4,10302,0},{59.87,36.8,10302,0},{60.14,37.42,10302,0},{60.55,38.04,10302,0},{61.1,38.75,10302,0},{61.66,38.87,10302,0},{62.34,38.25,10302,0},{63.17,37.84,10302,0},{63.72,38.46,10302,0},{63.03,39.08,10302,0},{60.28,36.18,10302,0},{60.14,35.36,10302,0},{60,34.53,10302,0},{59.45,33.91,10302,0},{60.28,33.29,10302,0},{64.41,37.22,10302,0},{64.82,36.6,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2310432]=nil end
pfDB["objects"]["data"][2310433]={["coords"]={{34.47,69.35,10302,0},{34.51,69.43,10302,0},{34,69.45,10302,0},{34.51,69.6,10302,0},{34.36,69.72,10302,0},{34.08,69.89,10302,0},{33.96,69.93,10302,0},{34.01,70.18,10302,0},{33.57,70.26,10302,0},{33.9,70.07,10302,0},{33.94,70.4,10302,0},{34.24,69.56,10302,0},{33.89,70.2,10302,0},{34.29,69.27,10302,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][2310433]=nil end
pfDB["objects"]["data"][9312001]={["coords"]={{42.42,18.63,33,0},{42.71,18.41,33,0},{43.82,18.11,33,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][9312001]=nil end
pfDB["objects"]["data"][9312002]={["coords"]={{44.8,22.68,33,0},{44.67,22.15,33,0},{46.29,21.42,33,0}}}; if pfDB["objects"]["data-tbc"] then pfDB["objects"]["data-tbc"][9312002]=nil end

-- New & updated CoA Items (mob drops, object drops, vendors)
patchItemSources(3985,{[1493]=-1},nil,nil)
patchItemSources(19018,{[14435]=-1},nil,nil)
patchItemSources(19802,{[14834]=-1},nil,nil)
patchItemSources(21071,nil,{[180656]=-1,[180663]=-1},nil)
patchItemSources(21220,{[15339]=-1},nil,nil)
patchItemSources(21221,{[15727]=-1},nil,nil)
patchItemSources(23445,nil,{[181800]=-1,[181802]=-1,[181804]=-1},nil)
patchItemSources(28457,nil,{[183813]=-1,[183814]=-1},nil)
patchItemSources(32385,{[17257]=-1},nil,nil)
pfDB["items"]["data"][559850]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559850]=nil end
pfDB["items"]["data"][559851]={["O"]={[2300632]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559851]=nil end
pfDB["items"]["data"][559852]={["U"]={[164004]=-1,[164495]=-1,[164496]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559852]=nil end
pfDB["items"]["data"][559853]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559853]=nil end
pfDB["items"]["data"][559854]={["U"]={[164206]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559854]=nil end
pfDB["items"]["data"][559855]={["O"]={[2300635]=-1},["U"]={[164020]=-1,[164021]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559855]=nil end
pfDB["items"]["data"][559856]={["O"]={[2300636]=-1},["U"]={[164023]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559856]=nil end
pfDB["items"]["data"][559857]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559857]=nil end
pfDB["items"]["data"][559858]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559858]=nil end
pfDB["items"]["data"][559859]={["U"]={[164223]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559859]=nil end
pfDB["items"]["data"][559860]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559860]=nil end
pfDB["items"]["data"][559861]={["O"]={[2300640]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559861]=nil end
pfDB["items"]["data"][559862]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559862]=nil end
pfDB["items"]["data"][559863]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559863]=nil end
pfCoA.containers[559863]={164036}
pfDB["items"]["data"][559864]={["O"]={[2300643]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559864]=nil end
pfDB["items"]["data"][559865]={["O"]={[2300642]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559865]=nil end
pfDB["items"]["data"][559870]={["O"]={[2300644]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559870]=nil end
pfDB["items"]["data"][559871]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559871]=nil end
pfDB["items"]["data"][559872]={["U"]={[164039]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559872]=nil end
pfDB["items"]["data"][559873]={["U"]={[164048]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559873]=nil end
pfDB["items"]["data"][559874]={["U"]={[164049]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559874]=nil end
pfDB["items"]["data"][559875]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559875]=nil end
pfDB["items"]["data"][559876]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559876]=nil end
pfDB["items"]["data"][559877]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559877]=nil end
pfDB["items"]["data"][559878]={["O"]={[2300661]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559878]=nil end
pfDB["items"]["data"][559879]={["O"]={[2300663]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559879]=nil end
pfDB["items"]["data"][559880]={["U"]={[164062]=-1,[164063]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559880]=nil end
pfDB["items"]["data"][559881]={["U"]={[164066]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559881]=nil end
pfDB["items"]["data"][559883]={["O"]={[2300664]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559883]=nil end
pfDB["items"]["data"][559884]={["O"]={[2300665]=-1,[2300807]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559884]=nil end
pfDB["items"]["data"][559885]={["O"]={[2300666]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559885]=nil end
pfDB["items"]["data"][559886]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559886]=nil end
pfDB["items"]["data"][559887]={["U"]={[164075]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559887]=nil end
pfDB["items"]["data"][559888]={["U"]={[164033]=-1,[164081]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559888]=nil end
pfDB["items"]["data"][559889]={["U"]={[164077]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559889]=nil end
pfDB["items"]["data"][559890]={["U"]={[164078]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559890]=nil end
pfDB["items"]["data"][559891]={["O"]={[2300670]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559891]=nil end
pfDB["items"]["data"][559892]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559892]=nil end
pfDB["items"]["data"][559893]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559893]=nil end
pfDB["items"]["data"][559894]={["O"]={[2300683]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559894]=nil end
pfDB["items"]["data"][559895]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559895]=nil end
pfDB["items"]["data"][559896]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559896]=nil end
pfDB["items"]["data"][559897]={["U"]={[164249]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559897]=nil end
pfDB["items"]["data"][559898]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559898]=nil end
pfDB["items"]["data"][559903]={["O"]={[2300686]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559903]=nil end
pfDB["items"]["data"][559904]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559904]=nil end
pfDB["items"]["data"][559905]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559905]=nil end
pfDB["items"]["data"][559906]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559906]=nil end
pfDB["items"]["data"][559907]={["O"]={[2300690]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559907]=nil end
pfDB["items"]["data"][559908]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559908]=nil end
pfDB["items"]["data"][559909]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559909]=nil end
pfDB["items"]["data"][559910]={["O"]={[2300691]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559910]=nil end
pfDB["items"]["data"][559911]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559911]=nil end
pfDB["items"]["data"][559913]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559913]=nil end
pfDB["items"]["data"][559914]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559914]=nil end
pfDB["items"]["data"][559915]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559915]=nil end
pfDB["items"]["data"][559916]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559916]=nil end
pfDB["items"]["data"][559917]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559917]=nil end
pfDB["items"]["data"][559918]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559918]=nil end
pfDB["items"]["data"][559919]={["O"]={[2300695]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559919]=nil end
pfDB["items"]["data"][559920]={["U"]={[164429]=-1,[164430]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559920]=nil end
pfDB["items"]["data"][559921]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559921]=nil end
pfDB["items"]["data"][559924]={["O"]={[2300700]=-1,[2300701]=-1,[2300702]=-1,[2300703]=-1,[2300704]=-1,[2300705]=-1,[2300706]=-1},["U"]={[164398]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559924]=nil end
pfDB["items"]["data"][559925]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559925]=nil end
pfDB["items"]["data"][559926]={["U"]={[164267]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559926]=nil end
pfDB["items"]["data"][559927]={["O"]={[2300708]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559927]=nil end
pfDB["items"]["data"][559928]={["U"]={[164441]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559928]=nil end
pfDB["items"]["data"][559929]={["U"]={[164447]=-1,[164567]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559929]=nil end
pfDB["items"]["data"][559930]={["O"]={[2300714]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559930]=nil end
pfDB["items"]["data"][559931]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559931]=nil end
pfDB["items"]["data"][559932]={["U"]={[164424]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559932]=nil end
pfDB["items"]["data"][559935]={["U"]={[164474]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559935]=nil end
pfDB["items"]["data"][559936]={["O"]={[2302000]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559936]=nil end
pfDB["items"]["data"][559937]={["O"]={[2302001]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559937]=nil end
pfDB["items"]["data"][559938]={["O"]={[2302002]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559938]=nil end
pfDB["items"]["data"][559939]={["O"]={[2302003]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559939]=nil end
pfDB["items"]["data"][559940]={["O"]={[2302004]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559940]=nil end
pfDB["items"]["data"][559941]={["O"]={[2302005]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559941]=nil end
pfDB["items"]["data"][559942]={["O"]={[2301662]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559942]=nil end
pfDB["items"]["data"][559943]={["O"]={[2301663]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559943]=nil end
pfDB["items"]["data"][559944]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559944]=nil end
pfDB["items"]["data"][559953]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559953]=nil end
pfDB["items"]["data"][559954]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559954]=nil end
pfDB["items"]["data"][559955]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559955]=nil end
pfDB["items"]["data"][559956]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559956]=nil end
pfDB["items"]["data"][559957]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559957]=nil end
pfDB["items"]["data"][559958]={["U"]={[164470]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559958]=nil end
pfDB["items"]["data"][559961]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559961]=nil end
pfDB["items"]["data"][559962]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][559962]=nil end
pfDB["items"]["data"][560337]={["U"]={[164083]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560337]=nil end
pfDB["items"]["data"][560338]={["U"]={[164039]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560338]=nil end
pfDB["items"]["data"][560339]={["U"]={[164944]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560339]=nil end
pfDB["items"]["data"][560340]={["U"]={[164083]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560340]=nil end
pfDB["items"]["data"][560341]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560341]=nil end
pfDB["items"]["data"][560342]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560342]=nil end
pfDB["items"]["data"][560343]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560343]=nil end
pfDB["items"]["data"][560344]={["U"]={[164061]=-1,[164073]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560344]=nil end
pfDB["items"]["data"][560345]={["U"]={[164062]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560345]=nil end
pfDB["items"]["data"][560346]={["U"]={[164418]=-1,[164419]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560346]=nil end
pfDB["items"]["data"][560347]={["U"]={[164087]=-1,[164091]=-1,[164897]=-1,[164898]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560347]=nil end
pfDB["items"]["data"][560348]={["O"]={[2310433]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560348]=nil end
pfDB["items"]["data"][560349]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560349]=nil end
pfDB["items"]["data"][560350]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560350]=nil end
pfDB["items"]["data"][560351]={["U"]={[164085]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560351]=nil end
pfDB["items"]["data"][560352]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560352]=nil end
pfDB["items"]["data"][560353]={["O"]={[2310432]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560353]=nil end
pfDB["items"]["data"][560354]={["U"]={[164557]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560354]=nil end
pfDB["items"]["data"][560355]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560355]=nil end
pfDB["items"]["data"][560356]={["U"]={[164029]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560356]=nil end
pfDB["items"]["data"][560357]={["U"]={[164029]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][560357]=nil end
pfDB["items"]["data"][568525]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][568525]=nil end
pfDB["items"]["data"][1009302]={["U"]={[9916222]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][1009302]=nil end
pfDB["items"]["data"][1009303]={["U"]={[9916223]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][1009303]=nil end
pfDB["items"]["data"][1009304]={["U"]={[9916224]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][1009304]=nil end
pfDB["items"]["data"][9707001]={["O"]={[9312001]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][9707001]=nil end
pfDB["items"]["data"][9707002]={["U"]={[921]=-1,[1094]=-1,[1095]=-1,[1096]=-1,[1097]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][9707002]=nil end
pfDB["items"]["data"][9707003]={["U"]={[4260]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][9707003]=nil end
pfDB["items"]["data"][9707004]={["O"]={[9312002]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][9707004]=nil end
pfDB["items"]["data"][9707005]={["U"]={[9312003]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][9707005]=nil end
pfDB["items"]["data"][9707006]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][9707006]=nil end
pfDB["items"]["data"][9707007]={["U"]={[921]=-1,[1094]=-1,[1095]=-1,[1096]=-1,[1097]=-1}}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][9707007]=nil end
pfDB["items"]["data"][9707008]={}; if pfDB["items"]["data-tbc"] then pfDB["items"]["data-tbc"][9707008]=nil end
