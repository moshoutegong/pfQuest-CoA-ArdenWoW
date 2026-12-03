-- Generated locale overrides by e:\\AGENT\\ANTI\\arden_db\\scripts\\build_pfquest.ps1
pfCoA = pfCoA or {}; pfCoA.imported = pfCoA.imported or {}; pfCoA.friendText = pfCoA.friendText or {}
local function upsertQuestLoc(loc, id, t, o, d)
  local q = pfDB["quests"][loc][id]
  if not q then q = {}; pfDB["quests"][loc][id] = q end
  if t and t ~= "" then q["T"] = t end
  if o and o ~= "" then q["O"] = o end
  if d and d ~= "" then q["D"] = d end
  if pfDB["quests"][loc .. "-tbc"] then pfDB["quests"][loc .. "-tbc"][id] = nil end
end

