-- Native Blizzard UI display localization for English Ascension servers.
-- Display text only: pfQuest keeps using its cached English APIs for matching.

local function chineseName(kind, id)
  id = tonumber(id)
  if not id or not pfDB or not pfDB[kind] then return nil end
  local value = pfDB[kind].zhCN and pfDB[kind].zhCN[id]
  if kind == "quests" then
    return type(value) == "table" and value.T or nil
  end
  return type(value) == "string" and value or nil
end

local function translateName(kind, name)
  if type(name) ~= "string" or name == "" or not HM_pfQuest then return name end
  local method = kind == "quests" and "QuestToCN" or (kind == "units" and "UnitToCN" or "ItemToCN")
  if type(HM_pfQuest[method]) ~= "function" then return name end
  return HM_pfQuest[method](HM_pfQuest, name) or name
end

local function setDisplayText(fontString, text)
  if not fontString or type(text) ~= "string" or text == "" then return end
  if type(fontString.GetText) ~= "function" or type(fontString.SetText) ~= "function" then return end
  local old = fontString:GetText()
  if not old or old == "" or old == text then return end
  local color = string.match(old, "^(|c%x%x%x%x%x%x%x%x)")
  fontString:SetText(color and (color .. text .. "|r") or text)
end

-- Untranslated getter, captured before the hooks below; used to read quest IDs.
local rawGetQuestLogTitle = GetQuestLogTitle

-- Quest log titles: use the real server quest ID, never a title-to-one-ID guess.
-- Zero-table implementation (avoids creating a pack() table on every call).
if type(GetQuestLogTitle) == "function" then
  local original = GetQuestLogTitle
  GetQuestLogTitle = function(index)
    local title, level, questTag, suggestedGroup, isHeader, isCollapsed, isComplete, isDaily, questID, r10 = original(index)
    local id = tonumber(questID)
    if id and not isHeader then
      title = chineseName("quests", id) or title
    end
    return title, level, questTag, suggestedGroup, isHeader, isCollapsed, isComplete, isDaily, questID, r10
  end
end

-- Quest text helpers (defined before GetQuestLogLeaderBoard so counter-less
-- completion/log objective lines can fall back to the quest's zhCN objective).
local function formatQuestText(text)
  if type(text) ~= "string" then return text end
  if pfDatabase and pfDatabase.FormatQuestText then
    return pfDatabase:FormatQuestText(text)
  end
  return (string.gsub(text, "%$[Bb]", "\n"))
end

-- Latin text with no CJK (U+4E00..U+9FFF, UTF-8 0xE4..0xE9) characters, i.e. not yet localized.
-- Note: do NOT reject 0x80..0xFF broadly, because English quest text often contains UTF-8 curly
-- apostrophes/dashes (e.g. "Hive’Zora" = \226\128\153).
local function isStillEnglish(text)
  return type(text) == "string" and text:find("%a") ~= nil and not text:find("[\228-\233][\128-\191][\128-\191]")
end

local function zhQuest(questID)
  local zh = questID and pfDB and pfDB.quests and pfDB.quests.zhCN and pfDB.quests.zhCN[questID]
  return type(zh) == "table" and zh or nil
end

-- Objectives retain counters and all non-name text.
if type(GetQuestLogLeaderBoard) == "function" then
  local original = GetQuestLogLeaderBoard
  pfCoA.GetQuestLogLeaderBoardRaw = original
  GetQuestLogLeaderBoard = function(objIndex, questIndex)
    local text, objType, finished = original(objIndex, questIndex)
    if text and pfCoA and type(pfCoA.TranslateObjective) == "function" then
      local translated = pfCoA.TranslateObjective(text)
      if translated and translated ~= text then
        text = translated
      else
        local body, suffix = string.match(text, "^(.-)(%s*%([^()]+%)%s*)$")
        body, suffix = body or text, suffix or ""
        local hasCounter = string.find(body, ":%s*%d+%s*/%s*%d+") or string.find(body, "\239\188\154%s*%d+%s*/%s*%d+")
        if not hasCounter and isStillEnglish(body) then
          local logIndex = tonumber(questIndex) or (GetQuestLogSelection and GetQuestLogSelection())
          local questID = logIndex and logIndex > 0 and type(rawGetQuestLogTitle) == "function"
            and tonumber((select(9, rawGetQuestLogTitle(logIndex)))) or nil
          local zh = zhQuest(questID)
          if zh and zh.O then
            text = formatQuestText(zh.O) .. suffix
          end
        end
      end
    end
    return text, objType, finished
  end
end

if type(GetQuestLogQuestText) == "function" then
  local original = GetQuestLogQuestText
  pfCoA.GetQuestLogQuestTextEN = original

  GetQuestLogQuestText = function(index, ...)
    local desc, obj = original(index, ...)
    local logIndex = tonumber(index) or (GetQuestLogSelection and GetQuestLogSelection())
    if logIndex and logIndex > 0 and type(rawGetQuestLogTitle) == "function" then
      local questID = tonumber((select(9, rawGetQuestLogTitle(logIndex))))
      local zh = zhQuest(questID)
      if zh then
        -- Only replace text that is still English. Text another translation layer
        -- (HM) already localized is kept: COAQuestButton links quest items to quests
        -- by finding the item's client name in this text, and pfQuest's wording of
        -- item names can differ, which unlinked items and showed them at any range.
        if zh.D and isStillEnglish(desc) then desc = formatQuestText(zh.D) end
        if zh.O and isStillEnglish(obj) then obj = formatQuestText(zh.O) end
      end
    end
    return desc, obj
  end
end

-- Completion / turn-in line used by World Map quest list (DragonUI / Blizzard)
-- and Objective Tracker (e.g. "Report to Lieutenant Frieren", "Return to ...").
local function translateCompletionText(questID, text)
  if not isStillEnglish(text) then return text end
  local trimmed = string.match(text, "^%s*(.-)%s*$") or text
  local lower = string.lower(string.gsub(trimmed, "%.+$", ""))
  if pfCoA and pfCoA.textZh and pfCoA.textZh[lower] then
    return pfCoA.textZh[lower]
  end

  local qdata = questID and pfDB and pfDB.quests and pfDB.quests.data and pfDB.quests.data[questID]
  local zh = zhQuest(questID)
  -- For pure talk/delivery quests (no kill/collect/object objectives), zh.O is the exact turn-in line.
  local hasObj = qdata and qdata["obj"] and (
    (qdata["obj"]["U"] and next(qdata["obj"]["U"])) or
    (qdata["obj"]["O"] and next(qdata["obj"]["O"])) or
    (qdata["obj"]["I"] and next(qdata["obj"]["I"])) or
    (qdata["obj"]["A"] and next(qdata["obj"]["A"]))
  )
  if zh and zh.O and not hasObj then
    return formatQuestText(zh.O)
  end

  -- Otherwise resolve the quest ender NPC/Object Chinese name from pfDB.
  local enderName
  if qdata and qdata["end"] then
    if qdata["end"]["U"] and qdata["end"]["U"][1] then
      enderName = chineseName("units", qdata["end"]["U"][1])
    elseif qdata["end"]["O"] and qdata["end"]["O"][1] then
      enderName = chineseName("objects", qdata["end"]["O"][1])
    end
  end
  if not enderName then
    local who = string.match(trimmed, "^[Rr]eport to ([^%.,]+)")
      or string.match(trimmed, "^[Rr]eturn to ([^%.,]+)")
      or string.match(trimmed, "^[Ss]peak with ([^%.,]+)")
      or string.match(trimmed, "^[Tt]alk to ([^%.,]+)")
      or string.match(trimmed, "^[Pp]resent yourself before ([^%.,]+)")
    if who then
      who = string.gsub(who, "%s+in%s+.*$", "")
      who = string.gsub(who, "%s+at%s+.*$", "")
      local tr = translateName("units", who)
      if tr and tr ~= who then enderName = tr end
    end
  end
  if enderName then
    if string.find(lower, "^report to ") or string.find(lower, "^present yourself ") then
      return "向" .. enderName .. "报到。"
    elseif string.find(lower, "^speak with ") or string.find(lower, "^talk to ") then
      return "与" .. enderName .. "交谈。"
    else
      return "返回" .. enderName .. "处交付任务。"
    end
  end
  if zh and zh.O then return formatQuestText(zh.O) end
  return text
end

if type(GetQuestLogCompletionText) == "function" then
  local original = GetQuestLogCompletionText
  GetQuestLogCompletionText = function(index)
    local text = original(index)
    if text and text ~= "" and isStillEnglish(text) then
      local logIndex = tonumber(index) or (GetQuestLogSelection and GetQuestLogSelection())
      local questID = logIndex and logIndex > 0 and type(rawGetQuestLogTitle) == "function"
        and tonumber((select(9, rawGetQuestLogTitle(logIndex)))) or nil
      text = translateCompletionText(questID, text)
    end
    return text
  end
end

-- Objective tracker: for quests without counter objectives it shows a server line
-- such as "Report to ... in Tanaris." that no getter translates (the quest text
-- API is already Chinese here, yet this line is a different, English sentence).
-- The tracker draws each quest's title line, then its objective lines: under a
-- tracked quest's title, replace lines that are still pure English with that
-- quest's zhCN objective. Chinese lines are left alone.
local function normalizeLine(text)
  if type(text) ~= "string" then return nil end
  text = text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
  text = text:gsub("^[%s%-]+", ""):gsub("%s+$", ""):gsub("%s+", " ")
  return text
end


local watchByTitle = {}
local function translateWatchLines()
  local lines = _G.WATCHFRAME_QUESTLINES
  if type(lines) ~= "table" then return end
  if type(GetNumQuestWatches) ~= "function" or type(GetQuestIndexForWatch) ~= "function" then return end

  -- Displayed (translated) title -> zhCN objective, or false when the quest has
  -- none. Every tracked title is kept so it ends the previous quest's lines.
  for k in pairs(watchByTitle) do watchByTitle[k] = nil end
  local any = false
  for w = 1, (GetNumQuestWatches() or 0) do
    local index = GetQuestIndexForWatch(w)
    if index and index > 0 then
      local zh = zhQuest(tonumber((select(9, rawGetQuestLogTitle(index)))))
      local shownTitle = normalizeLine((GetQuestLogTitle(index)))
      if shownTitle and shownTitle ~= "" then
        if zh and zh.O then
          watchByTitle[shownTitle] = formatQuestText(zh.O)
          any = true
        elseif watchByTitle[shownTitle] == nil then
          watchByTitle[shownTitle] = false
        end
      end
    end
  end
  if not any then return end

  local current -- zhCN objective of the quest whose lines we are walking
  for _, line in ipairs(lines) do
    if line and (not line.IsShown or line:IsShown()) then
      local fs = line.text
      local text = fs and fs.GetText and fs:GetText()
      if text and text ~= "" then
        local key = normalizeLine(text)
        if watchByTitle[key] ~= nil then
          current = watchByTitle[key] or nil
        elseif current and isStillEnglish(key) then
          local replacement
          if string.find(key, "%d+%s*/%s*%d+") then
            local tr = pfCoA and type(pfCoA.TranslateObjective) == "function" and pfCoA.TranslateObjective(key)
            if tr and tr ~= key then replacement = tr end
          else
            replacement = current
          end
          if replacement then
            local color = string.match(text, "^(|c%x%x%x%x%x%x%x%x)")
            fs:SetText(color and (color .. replacement .. "|r") or replacement)
            if line.SetHeight and fs.GetHeight then
              local h = fs:GetHeight()
              if h and h > 0 then
                line:SetHeight(math.max(h + 2, 14))
              end
            end
          end
        end
      end
    end
  end
end

if type(WatchFrame_Update) == "function" then
  hooksecurefunc("WatchFrame_Update", translateWatchLines)
end

-- /pfcoatrack: print what the tracker shows vs. what the translation expects.
SLASH_PFCOATRACK1 = "/pfcoatrack"
SlashCmdList = SlashCmdList or {}
SlashCmdList.PFCOATRACK = function()
  local p = function(msg) DEFAULT_CHAT_FRAME:AddMessage("|cff33ffccpfTrack|r " .. tostring(msg)) end
  p("WatchFrame_Update=" .. type(WatchFrame_Update) .. " lines=" .. type(_G.WATCHFRAME_QUESTLINES)
    .. " n=" .. tostring(type(_G.WATCHFRAME_QUESTLINES) == "table" and #_G.WATCHFRAME_QUESTLINES or "-")
    .. " watches=" .. tostring(GetNumQuestWatches and GetNumQuestWatches()))
  local getEN = pfCoA.GetQuestLogQuestTextEN
  local selection = GetQuestLogSelection and GetQuestLogSelection()
  for w = 1, (GetNumQuestWatches and GetNumQuestWatches() or 0) do
    local index = GetQuestIndexForWatch(w)
    local title, _, _, _, _, _, _, _, id = rawGetQuestLogTitle(index or 0)
    local zh = zhQuest(tonumber(id))
    local en
    if index and getEN then SelectQuestLogEntry(index); local _, o = getEN(); en = o end
    p(string.format("watch %d: idx=%s id=%s zhO=%s title=%s en=[%s]", w, tostring(index), tostring(id),
      tostring(zh and zh.O ~= nil), tostring(title), tostring(normalizeLine(en))))
  end
  if selection and selection > 0 then SelectQuestLogEntry(selection) end
  if type(_G.WATCHFRAME_QUESTLINES) == "table" then
    for i, line in ipairs(_G.WATCHFRAME_QUESTLINES) do
      local text = line and line.text and line.text:GetText()
      if text and text ~= "" and line:IsShown() then
        p(string.format("line %d: [%s]", i, normalizeLine(text)))
      end
    end
  end
end

-- These APIs return the displayed name as their first value. Preserve all other returns
-- without allocating a temporary pack() table on every call.
local function replaceFirst(kind, first, ...)
  if first then first = translateName(kind, first) end
  return first, ...
end

local function hookFirstName(apiName, kind)
  local original = _G[apiName]
  if type(original) ~= "function" then return end
  _G[apiName] = function(...)
    return replaceFirst(kind, original(...))
  end
end

local WINTER_VEIL_GW_NPCS = {
  ["Kaymard Copperpinch"] = true, ["凯玛德·考伯宾奇"] = true,
  ["Nardstrum Copperpinch"] = true, ["纳德斯特鲁姆·考伯宾奇"] = true,
  ["Whulwert Copperpinch"] = true, ["乌尔沃特·考伯宾奇"] = true,
  ["Great-father Winter"] = true, ["冬天爷爷"] = true,
  ["Greatfather Winter"] = true,
}

local function isWinterVeilGwNpc()
  local npcRaw = UnitName and UnitName("npc")
  if not npcRaw then return false end
  if WINTER_VEIL_GW_NPCS[npcRaw] then return true end
  local npcZh = translateName("units", npcRaw)
  return npcZh and WINTER_VEIL_GW_NPCS[npcZh] or false
end

local function translateGossipTitle(title)
  if type(title) ~= "string" or title == "" then return title end
  if title == "暂无内容" and isWinterVeilGwNpc() then
    return "冬天爷爷来了！"
  end
  return translateName("quests", title)
end

local rawGetTitleText = GetTitleText

local function currentDetailQuestZh()
  local qid = type(GetQuestID) == "function" and tonumber(GetQuestID()) or nil
  local zh = qid and zhQuest(qid)
  if zh then return zh end
  local enTitle = type(rawGetTitleText) == "function" and rawGetTitleText() or nil
  if type(enTitle) == "string" and enTitle ~= "" and pfDatabase and type(pfDatabase.GetIDByName) == "function" then
    local matches = pfDatabase:GetIDByName(enTitle, "quests")
    if type(matches) == "table" then
      for id in pairs(matches) do
        local z = zhQuest(id)
        if z then return z end
      end
    end
  end
  return nil
end

local function formatDetailText(text)
  local out = formatQuestText(text)
  if type(out) == "string" and type(UnitName) == "function" then
    local player = UnitName("player")
    if player and player ~= "" then
      out = string.gsub(out, "%$[Nn]", player)
    end
  end
  return out
end

hookFirstName("GetTitleText", "quests")
hookFirstName("GetActiveTitle", "quests")
hookFirstName("GetAvailableTitle", "quests")
hookFirstName("GetAbandonQuestName", "quests")
hookFirstName("GetQuestLogChoiceInfo", "items")
hookFirstName("GetQuestLogRewardInfo", "items")
hookFirstName("GetQuestItemInfo", "items")

if type(GetQuestText) == "function" then
  local origGetQuestText = GetQuestText
  GetQuestText = function(...)
    local text = origGetQuestText(...)
    if isStillEnglish(text) then
      local zh = currentDetailQuestZh()
      if zh and type(zh.D) == "string" and zh.D ~= "" then
        return formatDetailText(zh.D)
      end
    end
    return text
  end
end

if type(GetObjectiveText) == "function" then
  local origGetObjectiveText = GetObjectiveText
  GetObjectiveText = function(...)
    local text = origGetObjectiveText(...)
    if isStillEnglish(text) then
      local zh = currentDetailQuestZh()
      if zh and type(zh.O) == "string" and zh.O ~= "" then
        return formatDetailText(zh.O)
      end
    end
    return text
  end
end

local function translateGossipArgs(...)
  local n = select("#", ...)
  if n == 0 then return end
  local res = { ... }
  for i = 1, n do
    if type(res[i]) == "string" then
      res[i] = translateGossipTitle(res[i])
    end
  end
  return unpack(res, 1, n)
end

local function hookGossipQuestList(apiName)
  local original = _G[apiName]
  if type(original) ~= "function" then return end
  _G[apiName] = function(...)
    return translateGossipArgs(original(...))
  end
end

hookGossipQuestList("GetGossipAvailableQuests")
hookGossipQuestList("GetGossipActiveQuests")

local function itemIDFromLink(link)
  if type(link) == "number" then return link end
  if type(link) ~= "string" then return nil end
  return tonumber(string.match(link, "item:(%d+):") or string.match(link, "^item:(%d+)$") or string.match(link, "^(%d+)$"))
end

local function unitChineseName(unit, fallback)
  if unit and type(UnitIsPlayer) == "function" and UnitIsPlayer(unit) then return nil end
  if unit and type(GetCreatureIDFromUnit) == "function" then
    local ok, id = pcall(GetCreatureIDFromUnit, unit)
    if ok and id then
      local translated = chineseName("units", id)
      if translated then return translated end
    end
  end
  local name = fallback
  if not name and unit and type(UnitName) == "function" then name = UnitName(unit) end
  if not name then return nil end
  local translated = translateName("units", name)
  return translated ~= name and translated or nil
end

local function translateItemTooltip(tooltip)
  if not tooltip or type(tooltip.GetItem) ~= "function" then return end
  local _, link = tooltip:GetItem()
  local translated = chineseName("items", itemIDFromLink(link))
  if not translated then return end
  local name = tooltip:GetName()
  if name then setDisplayText(_G[name .. "TextLeft1"], translated) end
end

local function translateUnitTooltip(tooltip)
  if not tooltip or type(tooltip.GetUnit) ~= "function" then return end
  local _, unit = tooltip:GetUnit()
  local translated = unitChineseName(unit)
  if not translated then return end
  local name = tooltip:GetName()
  if name then setDisplayText(_G[name .. "TextLeft1"], translated) end
end

local WRAP_PUNCT = {
  ["。"] = true, ["！"] = true, ["？"] = true, ["，"] = true,
  ["；"] = true, ["、"] = true, ["："] = true, [" "] = true,
}

local function wrapTooltipParagraph(para, maxUnits)
  if type(para) ~= "string" or #para <= maxUnits then return para end
  local out = {}
  local lineStart = 1
  local lastBreak, unitsAfterBreak = nil, 0
  local units = 0
  local i, len = 1, #para
  while i <= len do
    local b = string.byte(para, i)
    local step, w
    if b < 128 then
      step, w = 1, 1
    elseif b < 224 then
      step, w = 2, 1
    elseif b < 240 then
      step, w = 3, 2
    else
      step, w = 4, 2
    end
    local ch = string.sub(para, i, i + step - 1)
    units = units + w
    if lastBreak then unitsAfterBreak = unitsAfterBreak + w end
    if WRAP_PUNCT[ch] then
      lastBreak = i + step - 1
      unitsAfterBreak = 0
    end
    if units >= maxUnits and i + step <= len then
      if lastBreak and lastBreak >= lineStart and (units - unitsAfterBreak) >= (maxUnits * 0.5) then
        out[#out + 1] = string.sub(para, lineStart, lastBreak)
        lineStart = lastBreak + 1
        units = unitsAfterBreak
      else
        out[#out + 1] = string.sub(para, lineStart, i + step - 1)
        lineStart = i + step
        units = 0
      end
      lastBreak = nil
      unitsAfterBreak = 0
    end
    i = i + step
  end
  if lineStart <= len then
    out[#out + 1] = string.sub(para, lineStart, len)
  end
  return table.concat(out, "\n")
end

local function wrapTooltipText(text, maxUnits)
  if type(text) ~= "string" or text == "" then return text end
  maxUnits = maxUnits or 52
  if not string.find(text, "\n", 1, true) then
    return wrapTooltipParagraph(text, maxUnits)
  end
  local parts = {}
  local pos = 1
  while true do
    local nl = string.find(text, "\n", pos, true)
    if not nl then
      parts[#parts + 1] = wrapTooltipParagraph(string.sub(text, pos), maxUnits)
      break
    end
    parts[#parts + 1] = wrapTooltipParagraph(string.sub(text, pos, nl - 1), maxUnits)
    pos = nl + 1
  end
  return table.concat(parts, "\n")
end

local function setTooltipWrappedText(fs, text, maxUnits)
  if not fs or type(text) ~= "string" or text == "" then return end
  if type(fs.SetNonSpaceWrap) == "function" then
    fs:SetNonSpaceWrap(true)
  end
  setDisplayText(fs, wrapTooltipText(text, maxUnits or 52))
end

local function translateQuestTooltip(tooltip, link)
  if not tooltip or type(link) ~= "string" then return end
  local qid = tonumber(string.match(link, "quest:(%d+)"))
  if not qid then return end
  local name = tooltip.GetName and tooltip:GetName()
  if not name then return end
  local zh = zhQuest(qid)
  local numLines = tooltip.NumLines and tooltip:NumLines() or 0
  local replacedBody = false
  for i = 1, numLines do
    local fs = _G[name .. "TextLeft" .. i]
    local text = fs and fs.GetText and fs:GetText()
    if text and text ~= "" then
      if i == 1 and zh and zh.T and isStillEnglish(text) then
        setDisplayText(fs, zh.T)
      elseif i > 1 then
        local bullet, rest = string.match(text, "^(%s*%-%s*)(.+)$")
        if bullet and rest then
          local tr = pfCoA and type(pfCoA.TranslateObjective) == "function" and pfCoA.TranslateObjective(rest)
          if tr and tr ~= rest then
            setTooltipWrappedText(fs, bullet .. tr, 52)
          elseif isStillEnglish(rest) and not replacedBody and zh and zh.O
              and not string.find(rest, "\195\151%s*%d+")
              and not string.find(rest, "%d+%s*/%s*%d+") then
            setTooltipWrappedText(fs, bullet .. formatQuestText(zh.O), 52)
          end
        elseif isStillEnglish(text) and not replacedBody and zh and zh.O then
          setTooltipWrappedText(fs, formatQuestText(zh.O), 52)
          replacedBody = true
        elseif string.find(text, "[\228-\233][\128-\191][\128-\191]") and #text > 72 and not string.find(text, "\n", 1, true) then
          setTooltipWrappedText(fs, text, 52)
        end
      end
    end
  end
  if tooltip.Show then tooltip:Show() end
end

for _, name in ipairs({"GameTooltip", "ItemRefTooltip", "ShoppingTooltip1", "ShoppingTooltip2", "ShoppingTooltip3"}) do
  local tooltip = _G[name]
  if tooltip and type(tooltip.HookScript) == "function" then
    tooltip:HookScript("OnTooltipSetItem", translateItemTooltip)
    if name == "GameTooltip" then tooltip:HookScript("OnTooltipSetUnit", translateUnitTooltip) end
  end
  if tooltip and type(hooksecurefunc) == "function" and (name == "GameTooltip" or name == "ItemRefTooltip") then
    hooksecurefunc(tooltip, "SetHyperlink", translateQuestTooltip)
  end
end

local UNIT_FRAME_TOKENS = {
  target = true,
  focus = true,
  targettarget = true,
  focustarget = true,
  boss1 = true,
  boss2 = true,
  boss3 = true,
  boss4 = true,
}

local function translateUnitFrameObject(unit, fontString)
  if not unit or not fontString then return end
  if type(UnitExists) == "function" and not UnitExists(unit) then return end
  local translated = unitChineseName(unit)
  if translated then setDisplayText(fontString, translated) end
end

local function translateUnitFrame(unit, fontStringName, fallbackName)
  local fs = _G[fontStringName] or (fallbackName and _G[fallbackName])
  if fs then translateUnitFrameObject(unit, fs) end
end

local function translateQuestChoiceText(text)
  if type(text) ~= "string" or text == "" then return nil end
  local lead, body = string.match(text, "^(|c%x%x%x%x%x%x%x%x)(.*)$")
  if not lead then
    lead, body = "", text
  end
  local trimmed = string.match(body, "^%s*(.-)%s*$") or body
  local statusTail = ""
  while true do
    local b, t = string.match(trimmed, "^(.-)(%s*|r)$")
    if not b then b, t = string.match(trimmed, "^(.-)(%s*|c%x%x%x%x%x%x%x%x)$") end
    if not b then b, t = string.match(trimmed, "^(.-)(%s*%([^()]+%))$") end
    if not b then b, t = string.match(trimmed, "^(.-)(%s*（[^（）]+）)$") end
    if not b or b == "" then break end
    trimmed = b
    statusTail = t .. statusTail
  end
  if trimmed == "暂无内容" and isWinterVeilGwNpc() then
    return lead .. "冬天爷爷来了！" .. statusTail
  end
  local cn = translateName("quests", trimmed)
  if cn and cn ~= trimmed then
    return lead .. cn .. statusTail
  end
  return nil
end

local function translateGossipAndGreeting()
  if _G.GossipFrame and _G.GossipFrame:IsShown() then
    for i = 1, 32 do
      local btn = _G["GossipTitleButton" .. i]
      if btn and btn:IsShown() and (btn.type == "Available" or btn.type == "Active") then
        local cn = translateQuestChoiceText(btn:GetText())
        if cn then
          setDisplayText(btn, cn)
        end
      end
    end
  end
  if _G.QuestFrameGreetingPanel and _G.QuestFrameGreetingPanel:IsShown() then
    for i = 1, 32 do
      local btn = _G["QuestTitleButton" .. i]
      if btn and btn:IsShown() then
        local cn = translateQuestChoiceText(btn:GetText())
        if cn then
          setDisplayText(btn, cn)
        end
      end
    end
  end
end

local function translateCallBoardRewardTooltip()
  local tooltip = _G.GameTooltip
  if not tooltip or not tooltip:IsShown() then return end
  local numLines = tooltip.NumLines and tooltip:NumLines() or 0
  if numLines <= 1 then return end
  local changed = false
  for i = 2, numLines do
    local fs = _G["GameTooltipTextLeft" .. i]
    local text = fs and fs.GetText and fs:GetText()
    if text and text ~= "" then
      local bullet, rest = string.match(text, "^(%s*%-%s*)(.+)$")
      if bullet and rest and isStillEnglish(rest) then
        local tr = pfCoA and type(pfCoA.TranslateObjective) == "function" and pfCoA.TranslateObjective(rest)
        if not tr or tr == rest then
          tr = translateName("items", rest)
        end
        if tr and tr ~= rest then
          setDisplayText(fs, bullet .. tr)
          changed = true
        end
      end
    end
  end
  if changed and tooltip.Show then tooltip:Show() end
end

local function translateCallBoardButton(btn)
  if not btn then return end
  if not btn._pfCoAHooked then
    btn._pfCoAHooked = true
    if type(btn.SetQuest) == "function" then
      hooksecurefunc(btn, "SetQuest", translateCallBoardButton)
    end
    if type(btn.HookScript) == "function" then
      btn:HookScript("OnEnter", translateCallBoardRewardTooltip)
    end
  end
  if not btn.fontString then return end
  local cn = btn.ID and chineseName("quests", btn.ID)
  if not cn and type(btn.fontString.GetText) == "function" then
    cn = translateName("quests", btn.fontString:GetText())
  end
  if cn then
    setDisplayText(btn.fontString, cn)
  end
end

local function translateCallBoardDetails(frame)
  if not frame or type(frame.SetQuest) ~= "function" then return end
  if not frame._pfCoAHooked then
    frame._pfCoAHooked = true
    hooksecurefunc(frame, "SetQuest", function(self, questID)
      local zh = questID and pfDB and pfDB.quests and pfDB.quests.zhCN and pfDB.quests.zhCN[questID]
      if not zh then return end
      if zh.T then setDisplayText(self.fontString, zh.T) end
      if zh.D then setDisplayText(self.questDescription, zh.D) end
      if zh.O then setDisplayText(self.questDetails, zh.O) end
    end)
  end
end

local function hookCallBoard()
  local ui = _G.CallBoardUI
  if not ui then return end
  if not ui._pfCoAOnShowHooked and type(ui.HookScript) == "function" then
    ui._pfCoAOnShowHooked = true
    ui:HookScript("OnShow", hookCallBoard)
  end
  local content = ui.content
  if not content then return end

  local cat = content.ExtraSlotsCategorized
  if cat then
    if not cat._pfCoAHooked then
      cat._pfCoAHooked = true
      if type(cat.LoadQuests) == "function" then
        hooksecurefunc(cat, "LoadQuests", hookCallBoard)
      end
      if type(cat.RefreshLayout) == "function" then
        hooksecurefunc(cat, "RefreshLayout", hookCallBoard)
      end
    end
    if type(cat.buttons) == "table" then
      for _, section in ipairs(cat.buttons) do
        if type(section.questPool) == "table" then
          for _, qbtn in ipairs(section.questPool) do
            translateCallBoardButton(qbtn)
          end
        end
      end
    end
  end

  local extra = content.ExtraSlots
  if extra then
    if not extra._pfCoAHooked and type(extra.LoadQuests) == "function" then
      extra._pfCoAHooked = true
      hooksecurefunc(extra, "LoadQuests", hookCallBoard)
    end
    if extra.Scroll and type(extra.Scroll.buttons) == "table" then
      for _, qbtn in ipairs(extra.Scroll.buttons) do
        translateCallBoardButton(qbtn)
      end
    end
  end

  if content.questDetails then
    translateCallBoardDetails(content.questDetails)
  end
end

local function updateUnitFrames()
  translateUnitFrame("target", "TargetFrameTextureFrameName", "TargetFrameTextureFrameNameText")
  translateUnitFrame("focus", "FocusFrameTextureFrameName", "FocusFrameTextureFrameNameText")
  translateUnitFrame("targettarget", "TargetFrameToTTextureFrameName", "TargetFrameToTTextureFrameNameText")
  translateUnitFrame("focustarget", "FocusFrameToTTextureFrameName", "FocusFrameToTTextureFrameNameText")
  for i = 1, 4 do
    translateUnitFrame("boss" .. i, "Boss" .. i .. "TargetFrameTextureFrameName")
  end
end

local function updateNpcAndGossip()
  local npcName = unitChineseName("npc")
  if npcName then
    setDisplayText(_G.QuestFrameNpcNameText, npcName)
    setDisplayText(_G.GossipFrameNpcNameText, npcName)
  end
  translateGossipAndGreeting()
end

local function updateNativeNames()
  updateUnitFrames()
  updateNpcAndGossip()
  hookCallBoard()
end

if type(_G.GossipFrameUpdate) == "function" then
  hooksecurefunc("GossipFrameUpdate", translateGossipAndGreeting)
end
if type(_G.QuestFrameGreetingPanel_OnShow) == "function" then
  hooksecurefunc("QuestFrameGreetingPanel_OnShow", translateGossipAndGreeting)
end

-- Safe post-hook: only updates FontString display text (never protected frame state).
if type(hooksecurefunc) == "function" and type(UnitFrame_Update) == "function" then
  hooksecurefunc("UnitFrame_Update", function(self)
    if type(self) ~= "table" or not self.unit or not self.name then return end
    if not UNIT_FRAME_TOKENS[self.unit] then return end
    translateUnitFrameObject(self.unit, self.name)
  end)
end

local dirtyUnits, dirtyNpc, dirtyCallBoard = false, false, false

local timer = CreateFrame("Frame")
timer:Hide()
timer:SetScript("OnUpdate", function(self, elapsed)
  self.elapsed = (self.elapsed or 0) + (elapsed or arg1 or 0)
  if self.elapsed < 0.02 then return end
  self:Hide()
  self.elapsed = 0
  if dirtyUnits then dirtyUnits = false; updateUnitFrames() end
  if dirtyNpc then dirtyNpc = false; updateNpcAndGossip() end
  if dirtyCallBoard then dirtyCallBoard = false; hookCallBoard() end
end)

local function queueNativeUpdate(units, npc, callBoard)
  if units then dirtyUnits = true end
  if npc then dirtyNpc = true end
  if callBoard then dirtyCallBoard = true end
  timer.elapsed = 0
  timer:Show()
end

local UNIT_EVENT_FILTER = {
  target = true, focus = true, targettarget = true, focustarget = true,
  boss1 = true, boss2 = true, boss3 = true, boss4 = true, player = true,
}

local events = CreateFrame("Frame")
for _, event in ipairs({
  "PLAYER_LOGIN", "ADDON_LOADED", "CALLBOARD_VIEW_UPDATED",
  "PLAYER_TARGET_CHANGED", "PLAYER_FOCUS_CHANGED", "UNIT_TARGET", "UNIT_NAME_UPDATE",
  "INSTANCE_ENCOUNTER_ENGAGE_UNIT",
  "QUEST_GREETING", "QUEST_DETAIL", "QUEST_PROGRESS", "QUEST_COMPLETE", "GOSSIP_SHOW"
}) do
  events:RegisterEvent(event)
end
events:SetScript("OnEvent", function(self, ev, unit)
  if ev == "UNIT_TARGET" or ev == "UNIT_NAME_UPDATE" then
    if not unit or not UNIT_EVENT_FILTER[unit] then return end
    queueNativeUpdate(true, false, false)
  elseif ev == "PLAYER_TARGET_CHANGED" or ev == "PLAYER_FOCUS_CHANGED" or ev == "INSTANCE_ENCOUNTER_ENGAGE_UNIT" then
    queueNativeUpdate(true, false, false)
  elseif ev == "QUEST_GREETING" or ev == "QUEST_DETAIL" or ev == "QUEST_PROGRESS" or ev == "QUEST_COMPLETE" or ev == "GOSSIP_SHOW" then
    queueNativeUpdate(false, true, false)
  elseif ev == "CALLBOARD_VIEW_UPDATED" then
    queueNativeUpdate(false, false, true)
  elseif ev == "PLAYER_LOGIN" then
    self:UnregisterEvent("PLAYER_LOGIN")
    queueNativeUpdate(true, false, true)
  elseif ev == "ADDON_LOADED" then
    if _G.CallBoardUI and not _G.CallBoardUI._pfCoAOnShowHooked then
      queueNativeUpdate(false, false, true)
    end
  end
end)

pfCoA.nativeLocale = {
  version = 2,
  update = updateNativeNames,
  unitChineseName = unitChineseName,
}
SLASH_PFCOANATIVECN1 = "/pfcoacn"
SlashCmdList = SlashCmdList or {}
SlashCmdList.PFCOANATIVECN = function()
  updateNativeNames()
  print("pfQuest 原生界面汉化已加载：任务标题、任务目标、任务奖励、物品提示和 NPC 名称。")
end
