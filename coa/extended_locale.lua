-- Unified 50-quest (Ascension ExtendedQuestLog / COAQLOG) bridge & zero-taint Chinese localization.
--
-- WoW 3.3.5a's C++ quest log holds 25 native slots (1-25). Ascension extends the
-- cap to 50 via FrameXML\ExtendedQuestLog.lua over the COAQLOG addon channel
-- (slots 26-50). This module:
--   1. Passively mirrors COAQLOG SLOT/INFO packets (zero extra network traffic)
--      into pfCoA.extendedSlots / pfCoA.extendedByID / pfCoA.extendedInfo so
--      pfQuest's quest tracker, map pins, tooltips, and Show/Hide buttons treat
--      all 50 quests as first-class citizens.
--   2. Uses hooksecurefunc ONLY (never overwriting global QuestInfo_Display) so
--      WorldMapFrame and QuestLogFrame are never tainted.
--   3. Translates extended quest titles, zone headers, objectives, details, and
--      records untranslated quests in pfQuest_CNMissing.

pfCoA = pfCoA or {}
pfQuest_CNMissing = pfQuest_CNMissing or {}
pfQuest_CNExtIds = pfQuest_CNExtIds or {}   -- [English title] = quest id, learned in game

local PREFIX = "COAQLOG"
local QUEST_STATE_COMPLETE = 1
local QUEST_STATE_FAIL = 2
local LEADERBOARD_TYPES = { c = "monster", t = "monster", g = "object", i = "item", p = "player" }

local extendedSlots = {}   -- [slot] = { slot, questId, state, complete, failed, counters }
local extendedByID = {}    -- [questId] = slotData
local extendedInfo = {}    -- [questId] = { level, title, objectives, zone, details, entries }
local infoParts = {}       -- [questId][index] = chunk
local selectedExtSlot = nil
local selectedExtQuestID = nil

pfCoA.extendedSlots = extendedSlots
pfCoA.extendedByID = extendedByID
pfCoA.extendedInfo = extendedInfo

-- Fallback translations keyed by English title if a quest ID is temporarily unavailable.
local byTitle = {
  ["Hallow Wind Hanging Abbey"] = {
    T = "圣风悬空修道院",
    O = "向圣风悬空修道院的阿姆罗德神父报到。",
    D = "这里的每个人都把国王大道说得像是本省的命脉一样。他们错了。早在灰空城的第一块基石铺下之前，教会就已经在苍白边境扎下了根。$B$B圣风悬空修道院是教会在此地最早的产业，也是本省最古老、最崇高的建筑。然而，战争把一切都打乱了。现在我担心，这座城市的当权者已经忽视了他们对修道院应尽的职责。$B$B去吧，去向阿姆罗德神父报到，告诉他灰空城依然记得自己的誓言。教会绝不能倒下。",
  },
}

local function SplitPipe(text)
  local fields = {}
  local pos = 1
  local len = string.len(text)
  while true do
    local s = string.find(text, "|", pos, true)
    if not s then
      fields[#fields + 1] = string.sub(text, pos, len)
      break
    end
    fields[#fields + 1] = string.sub(text, pos, s - 1)
    pos = s + 1
  end
  return fields
end

local function HasState(state, flag)
  if not state then return false end
  if bit and bit.band then
    return bit.band(state, flag) ~= 0
  end
  return (math.floor(state / flag) % 2) == 1
end

local function ZhFor(id, enTitle)
  local zh = pfDB and pfDB["quests"] and pfDB["quests"]["zhCN"]
  if id and zh and zh[id] then return zh[id] end
  if enTitle then
    if byTitle[enTitle] then return byTitle[enTitle] end
    local known = pfQuest_CNExtIds and pfQuest_CNExtIds[enTitle]
    if known and zh and zh[known] then return zh[known] end
  end
  return nil
end

local function FormatText(text)
  if type(text) ~= "string" then return text end
  if pfDatabase and pfDatabase.FormatQuestText then
    return pfDatabase:FormatQuestText(text)
  end
  return (string.gsub(text, "%$[Bb]", "\n"))
end

local function IsExtendedSelected()
  return type(ExtendedQuestLog_IsSelected) == "function" and ExtendedQuestLog_IsSelected()
end

local function RebuildExtendedByID()
  for k in pairs(extendedByID) do
    extendedByID[k] = nil
  end
  for _, slotData in pairs(extendedSlots) do
    if slotData.questId and slotData.questId > 0 then
      extendedByID[slotData.questId] = slotData
    end
  end
end

local function ParseExtendedInfo(questId, data)
  local fields = SplitPipe(data)
  local info = {
    level = tonumber(fields[1]) or 0,
    title = fields[2] or "",
    objectives = fields[3] or "",
    zone = fields[4] or "",
    details = fields[5] or "",
    suggestedPlayers = tonumber(fields[6]) or 0,
    entries = {},
  }
  local position = 13
  local numEntries = tonumber(fields[12]) or 0
  for _ = 1, numEntries do
    info.entries[#info.entries + 1] = {
      type = fields[position] or "",
      index = tonumber(fields[position + 1]) or 0,
      id = tonumber(fields[position + 2]) or 0,
      required = tonumber(fields[position + 3]) or 0,
      text = fields[position + 4] or "",
    }
    position = position + 5
  end
  extendedInfo[questId] = info
  if info.title ~= "" then
    pfQuest_CNExtIds = pfQuest_CNExtIds or {}
    pfQuest_CNExtIds[info.title] = questId
  end
end

-- Public query API for quest.lua / database.lua / map.lua
function pfCoA.GetExtendedQuest(questId)
  questId = tonumber(questId)
  if not questId then return nil end
  local slotData = extendedByID[questId]
  if not slotData then return nil end
  local info = extendedInfo[questId]
  return {
    slot = slotData.slot,
    questId = questId,
    state = slotData.state,
    complete = slotData.complete,
    failed = slotData.failed,
    counters = slotData.counters,
    level = info and info.level or 0,
    title = info and info.title or nil,
    zone = info and info.zone or nil,
    entries = info and info.entries or nil,
  }
end

function pfCoA.GetExtendedSelectedQuestID()
  if not IsExtendedSelected() then return nil end
  if selectedExtSlot and extendedSlots[selectedExtSlot] then
    return extendedSlots[selectedExtSlot].questId
  end
  return selectedExtQuestID
end

function pfCoA.GetExtendedSelectedTitle()
  local id = pfCoA.GetExtendedSelectedQuestID()
  if not id then return nil end
  local zh = ZhFor(id, extendedInfo[id] and extendedInfo[id].title)
  return (zh and zh.T) or (extendedInfo[id] and extendedInfo[id].title) or nil
end

function pfCoA.GetExtendedObjectiveProgress(slotData, entry)
  if not slotData or not entry then return 0, 0, false end
  local have
  if entry.type == "i" then
    have = GetItemCount and GetItemCount(entry.id) or 0
  else
    have = (slotData.counters and slotData.counters[entry.index]) or 0
  end
  local req = entry.required or 0
  if req > 0 and have > req then have = req end
  local done = (req > 0 and have >= req) or false
  return have, req, done, LEADERBOARD_TYPES[entry.type] or "monster"
end

function pfCoA.GetExtendedQuestStateString(slotData)
  if not slotData then return "" end
  local state = slotData.complete and "C" or "A"
  local info = extendedInfo[slotData.questId]
  if info and info.entries then
    for i = 1, #info.entries do
      local _, _, done = pfCoA.GetExtendedObjectiveProgress(slotData, info.entries[i])
      state = state .. i .. (done and "done" or "todo")
    end
  end
  return state
end

-- Passive read-only listener for Ascension's COAQLOG addon channel.
local syncFrame = CreateFrame("Frame")
syncFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
syncFrame:RegisterEvent("CHAT_MSG_ADDON")
syncFrame:RegisterEvent("BAG_UPDATE")
syncFrame:SetScript("OnEvent", function(self, event, prefix, message, channel, sender)
  if event == "PLAYER_ENTERING_WORLD" then
    for k in pairs(extendedSlots) do extendedSlots[k] = nil end
    for k in pairs(extendedByID) do extendedByID[k] = nil end
    for k in pairs(infoParts) do infoParts[k] = nil end
    selectedExtSlot = nil
    selectedExtQuestID = nil
    if pfCoA then
      pfCoA.extendedSelectedQuestID = nil
      pfCoA.extendedSelectedTitle = nil
    end
    return
  elseif event == "BAG_UPDATE" then
    -- Only wake pfQuest if at least one extended quest tracks an item objective.
    for questId in pairs(extendedByID) do
      local info = extendedInfo[questId]
      if info and info.entries then
        for i = 1, #info.entries do
          if info.entries[i].type == "i" then
            if pfQuest then pfQuest.updateQuestLog = true end
            return
          end
        end
      end
    end
    return
  elseif event ~= "CHAT_MSG_ADDON" then
    return
  end

  if prefix ~= PREFIX or sender ~= UnitName("player") or type(message) ~= "string" then
    return
  end

  local slot, questId, state, c0, c1, c2, c3 =
    string.match(message, "^SLOT|(%d+)|(%d+)|(%d+)|(%d+)|(%d+)|(%d+)|(%d+)|%d+$")
  if slot then
    slot = tonumber(slot)
    questId = tonumber(questId)
    state = tonumber(state) or 0
    if questId == 0 then
      extendedSlots[slot] = nil
      if selectedExtSlot == slot then
        selectedExtSlot = nil
        selectedExtQuestID = nil
      end
    else
      extendedSlots[slot] = {
        slot = slot,
        questId = questId,
        state = state,
        complete = HasState(state, QUEST_STATE_COMPLETE) and not HasState(state, QUEST_STATE_FAIL),
        failed = HasState(state, QUEST_STATE_FAIL),
        counters = {
          [0] = tonumber(c0) or 0,
          [1] = tonumber(c1) or 0,
          [2] = tonumber(c2) or 0,
          [3] = tonumber(c3) or 0,
        },
      }
      if selectedExtSlot == slot then
        selectedExtQuestID = questId
      end
    end
    RebuildExtendedByID()
    if pfQuest then pfQuest.updateQuestLog = true end
    return
  end

  local infoQuest, index, total, data = string.match(message, "^INFO|(%d+)|(%d+)|(%d+)|(.*)$")
  if infoQuest then
    infoQuest = tonumber(infoQuest)
    index = tonumber(index)
    total = tonumber(total)
    infoParts[infoQuest] = infoParts[infoQuest] or {}
    infoParts[infoQuest][index] = data
    for i = 1, total do
      if not infoParts[infoQuest][i] then return end
    end
    ParseExtendedInfo(infoQuest, table.concat(infoParts[infoQuest], "", 1, total))
    infoParts[infoQuest] = nil
    if pfQuest then pfQuest.updateQuestLog = true end
    return
  end

  if string.match(message, "^READY|") then
    if pfQuest then pfQuest.updateQuestLog = true end
  end
end)

-- Track selected extended slot synchronously via hooksecurefunc (zero taint).
if type(ExtendedQuestLog_TitleButtonOnClick) == "function" then
  hooksecurefunc("ExtendedQuestLog_TitleButtonOnClick", function(button)
    local entry = button and button.extendedEntry
    if entry and entry.slot and not entry.header then
      selectedExtSlot = entry.slot
      local slotData = extendedSlots[entry.slot]
      selectedExtQuestID = slotData and slotData.questId or nil
      pfCoA.extendedSelectedQuestID = selectedExtQuestID
      pfCoA.extendedSelectedTitle = pfCoA.GetExtendedSelectedTitle()
    end
  end)
end

if type(ExtendedQuestLog_ClearSelection) == "function" then
  hooksecurefunc("ExtendedQuestLog_ClearSelection", function()
    selectedExtSlot = nil
    selectedExtQuestID = nil
    pfCoA.extendedSelectedQuestID = nil
    pfCoA.extendedSelectedTitle = nil
  end)
end

-- 1: Details pane translation via hooksecurefunc("QuestInfo_Display") ONLY.
-- Never replaces global QuestInfo_Display so WorldMapFrame is never tainted.
local function TranslateExtendedQuestDetails(template, parentFrame)
  if template ~= QUEST_TEMPLATE_LOG then return end
  if not IsExtendedSelected() or GetQuestLogSelection() ~= 0 then
    pfCoA.extendedSelectedQuestID = nil
    pfCoA.extendedSelectedTitle = nil
    return
  end

  local rawTitle, _, _, _, _, _, _, _, rawID = GetQuestLogTitle()
  local enTitle = rawTitle or (QuestInfoTitleHeader and QuestInfoTitleHeader:GetText())
  local id = tonumber(rawID) or pfCoA.GetExtendedSelectedQuestID()
  if not id and enTitle and pfQuest_CNExtIds then
    id = pfQuest_CNExtIds[enTitle]
  end
  if id and id > 0 then
    selectedExtQuestID = id
    local sd = extendedByID[id]
    if sd then selectedExtSlot = sd.slot end
  end

  local info = id and extendedInfo[id] or nil
  local zh = ZhFor(id, (info and info.title) or enTitle)

  pfCoA.extendedSelectedQuestID = id
  pfCoA.extendedSelectedTitle = (zh and zh.T) or (info and info.title) or enTitle

  if not zh and id and info and info.title ~= "" then
    pfQuest_CNMissing = pfQuest_CNMissing or {}
    if not pfQuest_CNMissing[id] and DEFAULT_CHAT_FRAME then
      DEFAULT_CHAT_FRAME:AddMessage("|cff33ffccpfQuest|r 已记录未汉化任务：" .. info.title .. " (" .. id .. ")，/reload 后保存")
    end
    pfQuest_CNMissing[id] = { info.title, info.objectives or "", info.details or "" }
  end

  local lang = pfQuest_config and pfQuest_config.translate
  local showChinese = (not lang) or (lang == "zhCN")
  if zh and showChinese then
    if zh.T and QuestInfoTitleHeader then QuestInfoTitleHeader:SetText(FormatText(zh.T)) end
    if zh.O and QuestInfoObjectivesText then QuestInfoObjectivesText:SetText(FormatText(zh.O)) end
    if zh.D and QuestInfoDescriptionText then QuestInfoDescriptionText:SetText(FormatText(zh.D)) end
  end

  -- Translate individual objective lines (QuestInfoObjective1..MAX_OBJECTIVES)
  if showChinese and pfCoA and type(pfCoA.TranslateObjective) == "function" then
    local totalHeight = 0
    local maxObj = MAX_OBJECTIVES or 10
    for i = 1, maxObj do
      local objFS = _G["QuestInfoObjective" .. i]
      if objFS and objFS:IsShown() then
        local text = objFS:GetText()
        if text then
          local translated = pfCoA.TranslateObjective(text)
          if translated and translated ~= text then
            objFS:SetText(translated)
          end
        end
        totalHeight = totalHeight + (objFS:GetHeight() or 0) + 2
      end
    end
    if totalHeight > 0 and QuestInfoObjectivesFrame then
      QuestInfoObjectivesFrame:SetHeight(totalHeight + 10)
    end
  end

  if QuestLogDetailScrollFrame and QuestLogDetailScrollFrame.UpdateScrollChildRect then
    QuestLogDetailScrollFrame:UpdateScrollChildRect()
  end
end

if type(QuestInfo_Display) == "function" then
  hooksecurefunc("QuestInfo_Display", TranslateExtendedQuestDetails)
end

-- 2: Extended quest list titles & zone headers (resolving exact questId via extendedSlots).
local function TranslateZoneHeader(zoneName)
  if not zoneName or zoneName == "" then return nil end
  if pfCoA and pfCoA.TranslateZone then
    local z = pfCoA.TranslateZone(zoneName)
    if z and z ~= zoneName then return z end
  end
  local enZones = pfDB and pfDB["zones"] and pfDB["zones"]["enUS"]
  local zhZones = pfDB and pfDB["zones"] and pfDB["zones"]["zhCN"]
  if enZones and zhZones then
    for zid, name in pairs(enZones) do
      if name == zoneName and zhZones[zid] then
        return zhZones[zid]
      end
    end
  end
  return nil
end

if type(ExtendedQuestLog_UpdateTitleButton) == "function" then
  hooksecurefunc("ExtendedQuestLog_UpdateTitleButton", function(button, entry)
    if not button or not entry then return end
    if entry.header then
      local zhHeader = TranslateZoneHeader(entry.header)
      if zhHeader then
        button:SetText(zhHeader)
      end
      return
    end

    local slotData = entry.slot and extendedSlots[entry.slot]
    local qid = slotData and slotData.questId or tonumber(entry.questID or entry.id)
    local info = qid and extendedInfo[qid]
    local text = button:GetText()
    if not text then return end
    local prefix, rest = string.match(text, "^(%s*%[%d+%+?%] )(.*)$")
    if not prefix then prefix, rest = string.match(text, "^(%s*)(.*)$") end

    local zh = ZhFor(qid, (info and info.title) or rest)
    local cn = zh and zh.T
    if not cn and HM_pfQuest and type(HM_pfQuest.QuestToCN) == "function" then
      local translated = HM_pfQuest:QuestToCN(rest)
      if translated and translated ~= rest then cn = translated end
    end
    if cn then
      button:SetText(prefix .. cn)
      if QuestLogTitleButton_Resize then
        QuestLogTitleButton_Resize(button)
      end
    end
  end)
end

-- A quest counts as translated once its zhCN entry has both a title and an objective.
local function IsTranslated(entry)
  return type(entry) == "table" and entry.T ~= nil and entry.O ~= nil
end

local cleanup = CreateFrame("Frame")
cleanup:RegisterEvent("PLAYER_LOGIN")
cleanup:SetScript("OnEvent", function(self)
  self:UnregisterAllEvents()
  local zh = pfDB and pfDB["quests"] and pfDB["quests"]["zhCN"]
  if not zh or type(pfQuest_CNMissing) ~= "table" then return end
  local left = 0
  for id, data in pairs(pfQuest_CNMissing) do
    if IsTranslated(zh[id]) or IsTranslated(ZhFor(nil, data[1])) then
      pfQuest_CNMissing[id] = nil
    else
      left = left + 1
    end
  end
  if left > 0 and DEFAULT_CHAT_FRAME then
    DEFAULT_CHAT_FRAME:AddMessage("|cff33ffccpfQuest|r 还有 " .. left .. " 个已记录的任务等待汉化")
  end
end)

local scanner = CreateFrame("Frame")
scanner:Hide()
local scanDelay
local announced = 0

local function ScanQuestLog()
  local zh = pfDB and pfDB["quests"] and pfDB["quests"]["zhCN"]
  if not zh or type(GetNumQuestLogEntries) ~= "function" then return end
  pfQuest_CNMissing = pfQuest_CNMissing or {}
  local getTitle = (pfQuestCompat and pfQuestCompat.GetQuestLogTitle) or GetQuestLogTitle
  local getText = (pfCoA and pfCoA.GetQuestLogQuestTextEN) or GetQuestLogQuestText
  local selection = GetQuestLogSelection and GetQuestLogSelection()
  local added = 0
  for index = 1, GetNumQuestLogEntries() do
    local title, _, _, header = getTitle(index)
    local id = tonumber((select(9, GetQuestLogTitle(index))))
    if title and not header and id and id > 0
        and not IsTranslated(zh[id]) and not IsTranslated(ZhFor(nil, title))
        and not pfQuest_CNMissing[id] then
      SelectQuestLogEntry(index)
      local desc, obj = getText()
      pfQuest_CNMissing[id] = { title, obj or "", desc or "" }
      added = added + 1
    end
  end
  if selection and selection > 0 then SelectQuestLogEntry(selection) end

  -- Also scan extended quests (slots 26-50)
  for questId in pairs(extendedByID) do
    local info = extendedInfo[questId]
    if info and info.title ~= ""
        and not IsTranslated(zh[questId]) and not IsTranslated(ZhFor(nil, info.title))
        and not pfQuest_CNMissing[questId] then
      pfQuest_CNMissing[questId] = { info.title, info.objectives or "", info.details or "" }
      added = added + 1
    end
  end

  if added > 0 then
    announced = announced + added
    if DEFAULT_CHAT_FRAME then
      DEFAULT_CHAT_FRAME:AddMessage("|cff33ffccpfQuest|r 已记录 " .. added .. " 个未汉化任务（本次共 " .. announced .. " 个），/reload 后保存")
    end
  end
end

pcall(scanner.RegisterEvent, scanner, "QUEST_ACCEPTED")
scanner:SetScript("OnEvent", function(self)
  scanDelay = 2
  self:Show()
end)

SLASH_PFCOASCAN1 = "/pfcoascan"
SlashCmdList = SlashCmdList or {}
SlashCmdList.PFCOASCAN = function()
  local before = announced
  ScanQuestLog()
  if announced == before and DEFAULT_CHAT_FRAME then
    DEFAULT_CHAT_FRAME:AddMessage("|cff33ffccpfQuest|r 任务日志里没有新的未汉化任务")
  end
end
scanner:SetScript("OnUpdate", function(self, elapsed)
  if not scanDelay then self:Hide() return end
  scanDelay = scanDelay - (elapsed or arg1 or 0)
  if scanDelay > 0 then return end
  scanDelay = nil
  self:Hide()
  ScanQuestLog()
end)
