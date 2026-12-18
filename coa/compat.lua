-- pfQuest CoA database bridge. Lua 5.1 / WoW 3.3.5 compatible.
-- Display strings may be Chinese; matching accepts both server English and Chinese.
local originalGetID = pfDatabase.GetIDByName
-- Capture raw GetQuestLogTitle before native_locale.lua hooks it (zero-table fast path).
local rawGetQuestLogTitle = GetQuestLogTitle

local INDEX_KINDS = { "quests", "units", "objects", "items" }
local INDEX_LOCALES = { "enUS", "zhCN" }
local OBJ_KINDS = { "objects", "units", "items" }

-- Compact reverse index: maps name -> single numeric id (98%+ of entries) or
-- { [id] = true, ... } only on collisions. Avoids ~250,000+ redundant subtables
-- that otherwise bloat Lua 5.1 GC sweeps. lowerIndex is built lazily on demand.
local nameIndex, lowerIndex = {}, {}
local objCache, objCacheCount = {}, 0

local function addIndexEntry(tbl, key, id)
  local existing = tbl[key]
  if not existing then
    tbl[key] = id
  elseif existing == id then
    return
  elseif type(existing) == "number" then
    tbl[key] = { [existing] = true, [id] = true }
  else
    existing[id] = true
  end
end

local function indexNames()
  nameIndex, lowerIndex = {}, {}
  objCache, objCacheCount = {}, 0
  for k = 1, #INDEX_KINDS do
    local kind = INDEX_KINDS[k]
    local idx = {}
    nameIndex[kind] = idx
    for l = 1, #INDEX_LOCALES do
      local locale = INDEX_LOCALES[l]
      local tbl = pfDB[kind] and pfDB[kind][locale]
      if tbl then
        if kind == "quests" then
          for id, value in pairs(tbl) do
            local name = type(value) == "table" and value.T
            if type(name) == "string" then addIndexEntry(idx, name, id) end
          end
        else
          for id, name in pairs(tbl) do
            if type(name) == "string" then addIndexEntry(idx, name, id) end
          end
        end
      end
    end
    local extra = kind == "quests" and pfCoA.questAliases or (kind == "units" and pfCoA.npcAliases or nil)
    if extra then
      for id, names in pairs(extra) do
        for n = 1, #names do
          addIndexEntry(idx, names[n], id)
        end
      end
    end
  end
end

local function getLowerIndex(kind)
  local lidx = lowerIndex[kind]
  if lidx then return lidx end
  local src = nameIndex[kind]
  if not src then return nil end
  lidx = {}
  for name, entry in pairs(src) do
    local lower = string.lower(name)
    if type(entry) == "number" then
      addIndexEntry(lidx, lower, entry)
    else
      for id in pairs(entry) do addIndexEntry(lidx, lower, id) end
    end
  end
  lowerIndex[kind] = lidx
  return lidx
end

function pfDatabase:GetIDByName(name, db, partial, server)
  local index = partial == "LOWER" and getLowerIndex(db) or (not partial and nameIndex[db])
  if index and name then
    local matches = index[partial == "LOWER" and string.lower(name) or name]
    if matches then
      local result = {}
      local dbTable = pfDB[db]
      local serverDB = server and pfQuest_server and pfQuest_server[db]
      if type(matches) == "number" then
        local id = matches
        if not server or (serverDB and serverDB[id]) then
          local value = dbTable.loc[id] or dbTable.enUS[id] or dbTable.zhCN[id]
          if value then result[id] = db == "quests" and value.T or value end
        end
      else
        for id in pairs(matches) do
          if not server or (serverDB and serverDB[id]) then
            local value = dbTable.loc[id] or dbTable.enUS[id] or dbTable.zhCN[id]
            if value then result[id] = db == "quests" and value.T or value end
          end
        end
      end
      return result
    end
    -- Server scans may add new names after the static aliases were indexed;
    -- skip the expensive O(N) full-table scan unless custom server data exists.
    if pfCoA.chineseApplied and not server then
      local sdb = pfQuest_server and pfQuest_server[db]
      if not sdb or not next(sdb) then
        return {}
      end
    end
    return originalGetID(self, name, db, partial, server)
  end
  local result = originalGetID(self, name, db, partial, server) or {}
  if not name or not pfDB[db] then return result end
  local lowerName = partial and string.lower(name) or nil
  local serverDB = server and pfQuest_server and pfQuest_server[db]
  for l = 1, #INDEX_LOCALES do
    local locale = INDEX_LOCALES[l]
    for id, value in pairs(pfDB[db][locale] or {}) do
      local text = db == "quests" and value.T or value
      if type(text) == "string" and (not server or (serverDB and serverDB[id])) then
        if text == name or (partial == "LOWER" and string.lower(text) == lowerName)
          or (partial == true and string.find(string.lower(text), lowerName, 1, true)) then
          local current = pfDB[db].loc[id] or value
          result[id] = db == "quests" and current.T or current
        end
      end
    end
  end
  return result
end

function pfCoA.TitleMatches(id, title)
  local q = pfDB.quests
  if (q.loc[id] and q.loc[id].T == title)
    or (q.enUS[id] and q.enUS[id].T == title)
    or (q.zhCN[id] and q.zhCN[id].T == title) then return true end
  local aliases = pfCoA.questAliases and pfCoA.questAliases[id]
  if aliases then
    for i = 1, #aliases do
      if aliases[i] == title then return true end
    end
  end
  return false
end

-- Identity always comes from the server when available, never a title-to-one-ID table.
function pfCoA.GetLogQuestID(index)
  if type(index) ~= "number" or index < 1 then return nil end
  if GetQuestLink then
    local link = GetQuestLink(index)
    if type(link) == "string" then
      local id = tonumber(string.match(link, "|Hquest:(%d+):"))
      if id and id > 0 then return id end
    end
  end
  if rawGetQuestLogTitle then
    local title, _, _, _, header, _, _, _, id = rawGetQuestLogTitle(index)
    id = tonumber(id)
    if title and not header and id and id > 0 and id % 1 == 0 then return id end
  end
end

function pfCoA.QuestMatchText(id, title)
  local db = pfDB.quests
  if db.enUS[id] and db.enUS[id].T == title then return db.enUS[id] end
  if db.zhCN[id] and db.zhCN[id].T == title then return db.zhCN[id] end
  -- English aliases use the preserved server-language text for scoring.
  if string.find(title or "", "[A-Za-z]") then return db.enUS[id] or db.loc[id] end
  return db.zhCN[id] or db.loc[id]
end

function pfCoA.TooltipQuestMatches(meta, index, title)
  local exact = pfCoA.GetLogQuestID(index)
  if exact and type(meta.questid) == "number" then return meta.questid == exact end
  return meta.quest == title or pfCoA.TitleMatches(meta.questid, title)
end

function pfCoA.EntityMatches(kind, id, name)
  local db = pfDB[kind]
  if db and ((db.loc[id] == name) or (db.enUS[id] == name) or (db.zhCN[id] == name)) then return true end
  if kind == "units" then
    local aliases = pfCoA.npcAliases and pfCoA.npcAliases[id]
    if aliases then
      for i = 1, #aliases do
        if aliases[i] == name then return true end
      end
    end
  end
  return false
end

local OBJ_DIFF_ZH = {
  ["normal"] = "普通",
  ["heroic"] = "英雄",
  ["mythic"] = "史诗",
  ["mythic+"] = "史诗钥石",
  ["ascended"] = "飞升",
  ["random"] = "随机",
  ["lfg"] = "随机",
  ["classic"] = "经典旧世",
  ["tbc"] = "燃烧的远征",
  ["wotlk"] = "巫妖王之怒",
  ["normal lfg"] = "普通随机",
  ["heroic lfg"] = "英雄随机",
  ["mythic lfg"] = "史诗随机",
  ["mythic+ lfg"] = "史诗钥石随机",
  ["random normal"] = "随机普通",
  ["random heroic"] = "随机英雄",
  ["random mythic"] = "随机史诗",
}

local function lookupEntityZh(name)
  if not name or name == "" then return nil end
  for k = 1, #OBJ_KINDS do
    local kind = OBJ_KINDS[k]
    local idx = nameIndex[kind]
    local matches = idx and idx[name]
    if matches then
      local zhTbl = pfDB[kind].zhCN
      if type(matches) == "number" then
        local cn = zhTbl[matches]
        if cn then return cn end
      else
        for id in pairs(matches) do
          local cn = zhTbl[id]
          if cn then return cn end
        end
      end
    end
  end
  return nil
end

local function translateObjectivePattern(trimmed)
  local lower = string.gsub(string.lower(trimmed), "[%.!]+$", "")
  if lower == "complete any lfg dungeon" or lower == "complete a lfg dungeon" or lower == "complete an lfg dungeon" then
    return "完成任意随机地下城"
  end
  if lower == "complete any dungeon" or lower == "complete a dungeon" then
    return "完成任意地下城"
  end
  local diff = string.match(lower, "^complete any (.+) lfg dungeon$")
    or string.match(lower, "^complete a (.+) lfg dungeon$")
    or string.match(lower, "^complete an (.+) lfg dungeon$")
  if diff and OBJ_DIFF_ZH[diff] then
    return "完成任意" .. OBJ_DIFF_ZH[diff] .. "随机地下城"
  end
  diff = string.match(lower, "^complete any (.+) dungeon$")
    or string.match(lower, "^complete a (.+) dungeon$")
    or string.match(lower, "^complete an (.+) dungeon$")
  if diff and OBJ_DIFF_ZH[diff] then
    return "完成任意" .. OBJ_DIFF_ZH[diff] .. "地下城"
  end
  diff = string.match(lower, "^complete any (.+) raid$")
    or string.match(lower, "^complete a (.+) raid$")
    or string.match(lower, "^complete an (.+) raid$")
  if diff and OBJ_DIFF_ZH[diff] then
    return "完成任意" .. OBJ_DIFF_ZH[diff] .. "团队副本"
  end
  diff = string.match(lower, "^win any (.+) battleground$")
    or string.match(lower, "^win a (.+) battleground$")
    or string.match(lower, "^complete any (.+) battleground$")
  if diff and OBJ_DIFF_ZH[diff] then
    return "赢得任意" .. OBJ_DIFF_ZH[diff] .. "战场"
  end
  local target = string.match(trimmed, "^[Dd]efeat (.+)$")
  if target then
    local cn = lookupEntityZh(target)
    if cn then return "击败" .. cn end
  end
  target = string.match(trimmed, "^[Ss]lay (.+)$") or string.match(trimmed, "^[Kk]ill (.+)$")
  if target then
    local cn = lookupEntityZh(target)
    if cn then return "击杀" .. cn end
  end
  target = string.match(trimmed, "^[Tt]alk to (.+)$")
    or string.match(trimmed, "^[Ss]peak to (.+)$")
    or string.match(trimmed, "^[Ss]peak with (.+)$")
  if target then
    local cn = lookupEntityZh(target)
    if cn then return "与" .. cn .. "交谈" end
  end
  target = string.match(trimmed, "^[Dd]elivery to (.+)$")
  if target then
    local cn = lookupEntityZh(target)
    if cn then return "向" .. cn .. "送货" end
  end
  target = string.match(trimmed, "^[Ff]ind (.+)$")
  if target then
    local cn = lookupEntityZh(target)
    if cn then return "找到" .. cn end
  end
  target = string.match(trimmed, "^(.+) [Dd]efeated$")
  if target then
    local cn = lookupEntityZh(target)
    if cn then return "已击败" .. cn end
  end
  target = string.match(trimmed, "^(.+) [Kk]illed$")
  if target then
    local cn = lookupEntityZh(target)
    if cn then return "已击杀" .. cn end
  end
  return nil
end

local function withPrefix(prefix, res)
  if prefix ~= "" and string.sub(res, 1, #prefix) == prefix then
    return res
  end
  return prefix .. res
end

function pfCoA.TranslateObjective(text)
  if not text or text == "" then return text end
  local cached = objCache[text]
  if cached ~= nil then return cached end

  -- Match ASCII ":" or UTF-8 full-width "：" (\239\188\154) with optional suffix (e.g. " (完成)"),
  -- or tooltip multiplier format "×15" (\195\151).
  local stem, count = string.match(text, "^(.-)(:%s*%d+%s*/%s*%d+.*)$")
  if not stem then
    stem, count = string.match(text, "^(.-)(\239\188\154%s*%d+%s*/%s*%d+.*)$")
  end
  if not stem then
    stem, count = string.match(text, "^(.-)(%s*\195\151%s*%d+.*)$")
  end
  if not stem then
    stem, count = string.match(text, "^(.-)(%s+[xX]%s*%d+.*)$")
  end
  stem, count = stem or text, count or ""
  local trimmed = string.match(stem, "^%s*(.-)%s*$") or stem
  local prefix, body = string.match(trimmed, "^(已击杀)%s*(.+)$")
  if not body then
    prefix, body = string.match(trimmed, "^(击杀)%s*(.+)$")
  end
  prefix = prefix or ""
  body = body or trimmed

  local out = text
  local directFull = pfCoA.textZh and pfCoA.textZh[string.lower(trimmed)]
  local directBody = not directFull and body ~= trimmed and pfCoA.textZh and pfCoA.textZh[string.lower(body)]
  if directFull then
    out = directFull .. count
  elseif directBody then
    out = withPrefix(prefix, directBody) .. count
  else
    local raw = string.gsub(body, "%s+[Ss]lain$", "")
    local cn = lookupEntityZh(body) or (raw ~= body and lookupEntityZh(raw))
    if cn then
      out = withPrefix(prefix, cn) .. count
    else
      local dyn = translateObjectivePattern(body)
      if dyn then out = withPrefix(prefix, dyn) .. count end
    end
  end

  if objCacheCount >= 512 then
    objCache = {}
    objCacheCount = 0
  end
  objCache[text] = out
  objCacheCount = objCacheCount + 1
  return out
end

function pfCoA.DropSuffix(rate)
  if rate == nil then return " |cff777777[掉率未知]|r" end
  return " |cff777777[" .. rate .. "%]|r"
end

-- Cache skill ranks and faction values for 1 second so SearchQuests (iterating
-- ~10,000 quests) does not call GetSkillLineInfo / GetFactionInfo thousands of times.
local skillCache, skillCacheTime = {}, 0
local factionCache, factionCacheTime = {}, 0

local function getSkillRank(localizedName)
  local now = GetTime()
  if now - skillCacheTime > 1 then
    skillCacheTime = now
    for k in pairs(skillCache) do skillCache[k] = nil end
    if GetNumSkillLines then
      for i = 1, GetNumSkillLines() do
        local name, header, _, rank = GetSkillLineInfo(i)
        if not header and name and rank then skillCache[name] = rank end
      end
    end
  end
  return skillCache[localizedName]
end

local function getFactionValue(targetFactionID)
  local now = GetTime()
  if now - factionCacheTime > 1 then
    factionCacheTime = now
    for k in pairs(factionCache) do factionCache[k] = nil end
    if GetNumFactions then
      for i = 1, GetNumFactions() do
        local _, _, _, _, _, value, _, _, _, _, _, _, _, factionID = GetFactionInfo(i)
        if factionID and value then factionCache[factionID] = value end
      end
    end
  end
  return factionCache[targetFactionID]
end

local baseFilter = pfDatabase.QuestFilter
function pfDatabase:QuestFilter(id, level, class, race)
  if pfCoA.hidden[id] then return end
  local e = pfCoA.extra[id]
  if e then
    if e[12] then
      for _, prerequisite in pairs(e[12]) do
        if not pfQuest_history[prerequisite] then return end
      end
    end
    if e[16] then
      for _, excluded in pairs(e[16]) do
        if pfQuest_history[excluded] or pfQuest.questlog[excluded] then return end
      end
    end
    if e[22] and (pfQuest_history[e[22]] or pfQuest.questlog[e[22]]) then return end
    if e[25] and not pfQuest.questlog[e[25]] then return end
    if e[30] and level > e[30] then return end
    if e[28] and IsSpellKnown and not IsSpellKnown(e[28]) then return end
    if e[18] and (e[18][2] or 0) > 0 and GetNumSkillLines then
      local localized = pfDB.professions.loc[e[18][1]]
      local rank = localized and getSkillRank(localized)
      if not rank or rank < e[18][2] then return end
    end
    if e[19] and GetNumFactions then
      local value = getFactionValue(e[19][1])
      if value and value < e[19][2] then return end
    end
    if e[20] and GetNumFactions then
      local value = getFactionValue(e[20][1])
      if value and value >= e[20][2] then return end
    end
  end
  return baseFilter(self, id, level, class, race)
end

-- Follow item containers without making up drop percentages; guard circular sources.
local baseItemSearch = pfDatabase.SearchItemID
local visiting = {}
function pfDatabase:SearchItemID(id, meta, maps, allowedTypes)
  if visiting[id] then return maps end
  visiting[id] = true
  maps = baseItemSearch(self, id, meta, maps, allowedTypes)
  local list = pfCoA.containers[id]
  if list then
    for _, container in pairs(list) do
      maps = self:SearchItemID(container, meta, maps, allowedTypes)
    end
  end
  visiting[id] = nil
  return maps
end

-- Source map rectangles are retained in their own coordinate space.
local baseMapID = pfMap.GetMapID
function pfMap:GetMapID(cid, mid)
  if GetCurrentMapAreaID and (not cid or cid == GetCurrentMapContinent())
    and (not mid or mid == GetCurrentMapZone()) then
    local area = GetCurrentMapAreaID()
    local floor = GetCurrentMapDungeonLevel and GetCurrentMapDungeonLevel() or 0
    local zone = pfCoA.clientMaps[area + floor / 10] or pfCoA.clientMaps[area]
    if zone then return zone end
  end
  return baseMapID(self, cid, mid)
end

local baseSetMap = pfMap.SetMapByID
function pfMap:SetMapByID(zone)
  local map = pfCoA.zoneMaps[zone]
  if map and SetMapByID then
    SetMapByID(math.floor(map) - 1)
    if SetDungeonMapLevel then SetDungeonMapLevel(math.floor((map % 1) * 10 + 0.5)) end
    return
  end
  return baseSetMap(self, zone)
end

-- Apply Chinese display after pfQuest finishes detecting an English server.
-- A locale may alias the English database; detach it before changing display strings.
function pfCoA.ApplyChinese()
  for k = 1, #INDEX_KINDS do
    local kind = INDEX_KINDS[k]
    local db = pfDB[kind]
    local target = db.loc
    if target == db.enUS or target == db.zhCN then
      target = {}
      for id, value in pairs(db.loc) do target[id] = value end
      db.loc = target
    end
    for id, cn in pairs(db.zhCN or {}) do
      if kind == "quests" then
        local en = db.enUS[id]
        if en and cn.T then
          local row = {}
          for rk, rv in pairs(en) do row[rk] = rv end
          row.T = cn.T
          if (pfCoA.imported[id] or (pfCoA.friendText or {})[id]) and cn.O then row.O = cn.O end
          if (pfCoA.friendText or {})[id] and cn.D then row.D = cn.D end
          target[id] = row
        end
      elseif type(cn) == "string" then
        target[id] = cn
      end
    end
  end
  indexNames()
  pfCoA.chineseApplied = true
end

-- Keep English titles for tracker clicks / quest-log matching; translate display only.
local baseButtonEvent = tracker and tracker.ButtonEvent
if baseButtonEvent then
  tracker.ButtonEvent = function(self)
    local button = self or this
    baseButtonEvent(self)
    local id = button and button.questid
    local q = id and pfDB.quests.loc[id]
    if q and button.text and button.title and button.title ~= q.T then
      local shown = button.text:GetText()
      if shown then
        local from = string.find(shown, button.title, 1, true)
        if from then button.text:SetText(string.sub(shown, 1, from - 1) .. q.T .. string.sub(shown, from + string.len(button.title))) end
      end
    end
  end
end

-- Preserve the helper API exposed by the user's original HM_pfQuest file.
HM_pfQuest = HM_pfQuest or {}
local function chineseName(kind, id)
  local value = pfDB[kind].zhCN[id]
  if kind == "quests" then return value and value.T end
  return value
end
function HM_pfQuest:GetQuestCN(id) return chineseName("quests", id) end
function HM_pfQuest:GetUnitCN(id) return chineseName("units", id) end
function HM_pfQuest:GetItemCN(id) return chineseName("items", id) end
local function translateName(kind, name)
  local idx = nameIndex[kind]
  local matches = idx and name and idx[name]
  if matches then
    if type(matches) == "number" then
      return chineseName(kind, matches) or name
    end
    for id in pairs(matches) do
      local cn = chineseName(kind, id)
      if cn then return cn end
    end
  end
  return name
end
function HM_pfQuest:QuestToCN(name) return translateName("quests", name) end
function HM_pfQuest:UnitToCN(name) return translateName("units", name) end
function HM_pfQuest:ItemToCN(name) return translateName("items", name) end
function HM_pfQuest:TranslateQuestTitle(name) return self:QuestToCN(name) end

local frame = CreateFrame("Frame")
frame:SetScript("OnUpdate", function(self)
  local current = self or this
  if pfDatabase.localized then
    pfCoA.ApplyChinese()
    for key, ids in pairs(pfQuest_questcache or {}) do
      if type(ids) == "table" then
        local id = ids[1]
        local row = type(id) == "number" and pfDB.quests.enUS[id]
        local candidates = row and nameIndex.quests[row.T]
        if type(id) ~= "number" or type(candidates) == "table" then
          pfQuest_questcache[key] = nil
        end
      end
    end
    HM_pfQuest.ready = true
    if pfQuest and pfQuest.ResetAll then
      pfQuest:ResetAll()
    else
      pfQuest.updateQuestGivers = true
      pfQuest.updateQuestLog = true
    end
    current:SetScript("OnUpdate", nil)
    current:Hide()
  end
end)
