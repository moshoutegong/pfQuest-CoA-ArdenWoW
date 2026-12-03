-- Inclusive timings for pfQuest operations. Disabled by default to avoid
-- runtime overhead; enable on demand with /pfperf on.
local clock = debugprofilestop
if type(clock) ~= "function" then return end
local enabled = false
local statistics = {}
local installed = {}
local records = {}

local function record(name, milliseconds)
  local row = statistics[name]
  if not row then
    row = { count = 0, total = 0, maximum = 0 }
    statistics[name] = row
  end
  row.count = row.count + 1
  row.total = row.total + milliseconds
  if milliseconds > row.maximum then row.maximum = milliseconds end
  if milliseconds >= 50 then
    table.insert(records, { name = name, ms = milliseconds, time = GetTime() })
    if #records > 20 then table.remove(records, 1) end
    if milliseconds >= 100 then
      DEFAULT_CHAT_FRAME:AddMessage(string.format("|cffff9900pfQuest性能|r %s %.0f毫秒", name, milliseconds))
    end
  end
end

-- Zero-table tail-return helper (no pack() table allocation per call).
local function finish(name, start, ...)
  record(name, clock() - start)
  return ...
end

local function instrument(owner, method, name)
  if not owner or type(owner[method]) ~= "function" or installed[name] then return end
  installed[name] = true
  local original = owner[method]
  owner[method] = function(...)
    if not enabled then return original(...) end
    return finish(name, clock(), original(...))
  end
end

local function install()
  for _, method in ipairs({ "SearchQuests", "SearchQuestID", "GetQuestIDs", "GetIDByName" }) do
    instrument(pfDatabase, method, "pfDatabase." .. method)
  end
  for _, method in ipairs({ "UpdateNodes", "UpdateMinimap" }) do
    instrument(pfMap, method, "pfMap." .. method)
  end
  instrument(pfQuest, "UpdateQuestlog", "pfQuest.UpdateQuestlog")
  instrument(pfCoA, "ApplyChinese", "pfCoA.ApplyChinese")
end

local frame = CreateFrame("Frame")
frame:Hide()
local gapCount, maximumGap = 0, 0
frame:SetScript("OnUpdate", function(self, elapsed)
  elapsed = elapsed or arg1 or 0
  if enabled and elapsed >= 0.1 then
    gapCount = gapCount + 1
    if elapsed > maximumGap then maximumGap = elapsed end
  end
end)

SLASH_PFQUESTPERFORMANCE1 = "/pfperf"
SlashCmdList.PFQUESTPERFORMANCE = function(command)
  command = string.lower(command or "")
  if command == "off" then
    enabled = false
    frame:Hide()
    print("pfQuest性能记录已暂停")
    return
  end
  if command == "on" then
    enabled = true
    install()
    frame:Show()
    print("pfQuest性能记录已开启")
    return
  end
  if command == "clear" then
    statistics, records = {}, {}
    gapCount, maximumGap = 0, 0
    print("pfQuest性能记录已清空")
    return
  end
  local memMB = collectgarbage("count") / 1024
  print(string.format("pfQuest性能（%s）：总Lua内存 %.1f MB，长帧%d次，最长%.0f毫秒",
    enabled and "监控中" or "已关闭，输入 /pfperf on 开启", memMB, gapCount, maximumGap * 1000))
  local sorted = {}
  for name, row in pairs(statistics) do table.insert(sorted, { name = name, row = row }) end
  table.sort(sorted, function(a, b) return a.row.maximum > b.row.maximum end)
  for index = 1, math.min(8, #sorted) do
    local entry = sorted[index]
    print(string.format("%s 最长%.1f毫秒，平均%.2f毫秒，共%d次", entry.name,
      entry.row.maximum, entry.row.total / entry.row.count, entry.row.count))
  end
  for _, row in ipairs(records) do
    print(string.format("游戏时间%.1f秒 %s %.1f毫秒", row.time, row.name, row.ms))
  end
end
