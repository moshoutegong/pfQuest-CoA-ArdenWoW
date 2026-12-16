-- Chinese display for quests in Ascension's extended quest log (server-side
-- slots 26-50, drawn by FrameXML\ExtendedQuestLog.lua). Those quests are not
-- in the native quest log, so pfQuest's translation (quest.lua) and HM's
-- collector never see them. This file:
--   1. swaps in zhCN title/objective/description while their details render
--   2. translates their English titles in the quest list
--   3. records untranslated ones (id + English text) in pfQuest_CNMissing
--      (account SavedVariables) so they can be translated later.

pfQuest_CNMissing = pfQuest_CNMissing or {}
pfQuest_CNExtIds = pfQuest_CNExtIds or {}   -- [English title] = quest id, learned in game

-- Translations for extended quests whose quest ID is not known yet, keyed by
-- the English title the server sends. Prefer adding by ID in zhcn_fill.lua.
local byTitle = {
  ["Hallow Wind Hanging Abbey"] = {
    T = "圣风悬空修道院",
    -- objective inferred from the description; the server sends no English objective
    O = "向圣风悬空修道院的阿姆罗德神父报到。",
    D = "这里的每个人都把国王大道说得像是本省的命脉一样。他们错了。早在灰空城的第一块基石铺下之前，教会就已经在苍白边境扎下了根。$B$B圣风悬空修道院是教会在此地最早的产业，也是本省最古老、最崇高的建筑。然而，战争把一切都打乱了。现在我担心，这座城市的当权者已经忽视了他们对修道院应尽的职责。$B$B去吧，去向阿姆罗德神父报到，告诉他灰空城依然记得自己的誓言。教会绝不能倒下。",
  },
}

-- SavedVariables are assigned after this file runs, so always read the globals
-- at call time instead of caching the tables in locals.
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

local function Format(text)
  if type(text) ~= "string" then return text end
  if pfDatabase and pfDatabase.FormatQuestText then
    return pfDatabase:FormatQuestText(text)
  end
  return (string.gsub(text, "%$[Bb]", "\n"))
end

local function IsExtendedSelected()
  return type(ExtendedQuestLog_IsSelected) == "function" and ExtendedQuestLog_IsSelected()
end

-- 1 + 3: details pane. ExtendedQuestLog_DisplayDetails temporarily replaces the
-- global quest-log getters and then calls QuestInfo_Display; wrapping it lets us
-- swap the texts before layout, so element positions stay correct.
if type(QuestInfo_Display) == "function" then
  local original = QuestInfo_Display
  QuestInfo_Display = function(template, parentFrame, ...)
    if template ~= QUEST_TEMPLATE_LOG or not IsExtendedSelected() or GetQuestLogSelection() ~= 0 then
      return original(template, parentFrame, ...)
    end

    local values = { GetQuestLogTitle() }
    local enTitle, id = values[1], tonumber(values[9])
    if enTitle and id then
      pfQuest_CNExtIds = pfQuest_CNExtIds or {}
      pfQuest_CNExtIds[enTitle] = id
    end

    local zh = ZhFor(id, enTitle)
    if not zh then
      if id and enTitle then
        local desc, obj = GetQuestLogQuestText()
        pfQuest_CNMissing = pfQuest_CNMissing or {}
        if not pfQuest_CNMissing[id] and DEFAULT_CHAT_FRAME then
          DEFAULT_CHAT_FRAME:AddMessage("|cff33ffccpfQuest|r 已记录未汉化任务：" .. enTitle .. " (" .. id .. ")，/reload 后保存")
        end
        pfQuest_CNMissing[id] = { enTitle, obj or "", desc or "" }
      end
      return original(template, parentFrame, ...)
    end

    local getTitle, getText = GetQuestLogTitle, GetQuestLogQuestText
    local function swapFirstTitle(newT, oldT, ...)
      return newT or oldT, ...
    end
    GetQuestLogTitle = function(...)
      return swapFirstTitle(zh.T, getTitle(...))
    end
    GetQuestLogQuestText = function(...)
      local desc, obj = getText(...)
      return zh.D and Format(zh.D) or desc, zh.O and Format(zh.O) or obj
    end
    local ok, err = pcall(original, template, parentFrame, ...)
    GetQuestLogTitle, GetQuestLogQuestText = getTitle, getText
    if not ok then geterrorhandler()(err) return end

    -- Another translation addon (HM, loaded from outside AddOns) post-hooks
    -- QuestInfo_Display and rewrites the title/objective text with its own,
    -- sometimes wrong, data. Re-apply ours last so it wins.
    if zh.T and QuestInfoTitleHeader then QuestInfoTitleHeader:SetText(zh.T) end
    if zh.O and QuestInfoObjectivesText then QuestInfoObjectivesText:SetText(Format(zh.O)) end
    if zh.D and QuestInfoDescriptionText then QuestInfoDescriptionText:SetText(Format(zh.D)) end
    if QuestLogDetailScrollFrame and QuestLogDetailScrollFrame.UpdateScrollChildRect then
      QuestLogDetailScrollFrame:UpdateScrollChildRect()
    end
  end
end

-- 2: list titles of extended quests
if type(ExtendedQuestLog_UpdateTitleButton) == "function" then
  hooksecurefunc("ExtendedQuestLog_UpdateTitleButton", function(button, entry)
    if not entry or entry.header then return end
    local text = button:GetText()
    if not text then return end
    local prefix, rest = string.match(text, "^(%s*%[%d+%] )(.*)$")
    if not prefix then prefix, rest = string.match(text, "^(%s*)(.*)$") end
    local qid = tonumber(entry.questID or entry.id)
    local zh = ZhFor(qid, rest)
    local cn = zh and zh.T
    if not cn and HM_pfQuest and type(HM_pfQuest.QuestToCN) == "function" then
      local translated = HM_pfQuest:QuestToCN(rest)
      if translated and translated ~= rest then cn = translated end
    end
    if cn then button:SetText(prefix .. cn) end
  end)
end

-- A quest counts as translated once its zhCN entry has both a title and an objective.
local function IsTranslated(entry)
  return type(entry) == "table" and entry.T ~= nil and entry.O ~= nil
end

-- Drop recorded quests that have been translated since, so the list only
-- holds what still needs work. Saved variables are loaded by PLAYER_LOGIN.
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

-- Record every quest in the normal quest log whose zhCN entry is missing or lacks
-- the title / objective (the extended-log path above only sees opened extended
-- quests). Same record format: { English title, objective, description }.
local scanner = CreateFrame("Frame")
scanner:Hide()
local scanDelay
local announced = 0

local function ScanQuestLog()
  local zh = pfDB and pfDB["quests"] and pfDB["quests"]["zhCN"]
  if not zh or type(GetNumQuestLogEntries) ~= "function" then return end
  pfQuest_CNMissing = pfQuest_CNMissing or {}
  -- English getters: pfQuestCompat captured GetQuestLogTitle before the zhCN hooks.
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
  if added > 0 then
    announced = announced + added
    if DEFAULT_CHAT_FRAME then
      DEFAULT_CHAT_FRAME:AddMessage("|cff33ffccpfQuest|r 已记录 " .. added .. " 个未汉化任务（本次共 " .. announced .. " 个），/reload 后保存")
    end
  end
end

-- Only when a quest is accepted (whether a quest is translated depends on which
-- quests you have, not on their progress). The short delay lets the new entry's
-- text arrive in the log first. Quests already in the log: /pfcoascan.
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
