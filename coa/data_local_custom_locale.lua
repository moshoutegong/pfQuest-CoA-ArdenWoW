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

upsertQuestLoc("enUS",18065,"Gorilla Warfare","","The Gorillas at Fungal Rock have grown increasingly aggressive, posing a threat to explorers and researchers seeking to understand the mysteries of Un'Goro Crater. Their sudden belligerence not only jeopardizes our operations but has also disturbed the delicate balance of this prehistoric land. Hero, venture to Fungal Rock and reduce their numbers. We must ensure safety for those venturing into the Crater and restore equilibrium to this sacred place.")
upsertQuestLoc("zhCN",18065,"猩猩游击战","前往蘑菇石，击杀安戈洛大猩猩、安戈洛猩猩与安戈洛巨猩猩，削减当地的猩猩数量。","蘑菇石一带的猩猩近来变得愈发具有攻击性，严重威胁着前来探索安戈洛环形山奥秘的探险者与研究人员。它们突如其来的暴躁不仅危及我们的行动，也打破了这片史前土地脆弱的生态平衡。英雄，前往蘑菇石削减它们的数量吧。我们必须确保深入环形山之人的安全，并让这片圣地重归平衡。")
pfCoA.imported[18065]=true; pfCoA.friendText[18065]=true
upsertQuestLoc("enUS",77877,"Hero's Call: Ruins of Ahn'Qiraj","","For many years the old ruins of Ahn'Qiraj laid deserted and dormant. The Cenarion Circle always kept a close eye on those ruins but outside of a few oversized bugs here and there it was quite a silent duty.$B$BOnly very recently have we received messages from the Cenarion Circle about high activity within the Walls. They are currently preparing an expedition to investigate.$B$BJoin the Cenarion forces and investigate the ruins. Slay any bugs and other hostile creatures that you find there.")
upsertQuestLoc("zhCN",77877,"英雄的召唤：安其拉废墟","阻止安其拉的入侵。","多年来，古老的安其拉废墟一直荒废沉寂。塞纳里奥议会始终严密监视着那里，但除了零星几只体型庞大的虫子之外，这项警戒任务一向风平浪静。$B$B直到最近，我们收到了塞纳里奥议会传来的紧急消息：甲虫之墙内的活动突然骤增。他们目前正在筹备一支远征队前去调查。$B$B加入塞纳里奥部队，深入废墟展开调查，消灭你在那里发现的一切虫族与其他敌对生物。")
pfCoA.imported[77877]=true; pfCoA.friendText[77877]=true
upsertQuestLoc("enUS",80954,"Prestige: Battlegrounds","","This quest will give you and everyone currently prestiging in your party in your party bonus experience in Battlegrounds. This quests will only grant the bonus experience while doing that content. Reach max level and complete the objectives to claim the additional Prestige rewards!")
upsertQuestLoc("zhCN",80954,"声望挑战：战场","在战场中享受额外加成并完成声望挑战。","此任务将为你以及队伍中所有正在进行声望挑战的成员提供战场额外经验加成。该加成仅在进行对应内容时生效。升至满级并完成任务目标，即可领取额外的声望挑战奖励！")
pfCoA.imported[80954]=true; pfCoA.friendText[80954]=true
upsertQuestLoc("enUS",80955,"Prestige: Dungeons","","This quest will give you and everyone currently prestiging in your party bonus experience in Dungeons. This quests will only grant the bonus experience while doing that content. Reach max level and complete the objectives to claim the additional Prestige rewards!")
upsertQuestLoc("zhCN",80955,"声望挑战：地下城","在地下城中享受额外加成并完成声望挑战。","此任务将为你以及队伍中所有正在进行声望挑战的成员提供地下城额外经验加成。该加成仅在进行对应内容时生效。升至满级并完成任务目标，即可领取额外的声望挑战奖励！")
pfCoA.imported[80955]=true; pfCoA.friendText[80955]=true
upsertQuestLoc("enUS",80956,"Prestige: Open World","","This quest will give you and everyone currently prestiging in your party bonus experience in the Open World. This quests will only grant the bonus experience while doing that content. Reach max level and complete the objectives to claim the additional Prestige rewards!")
upsertQuestLoc("zhCN",80956,"声望挑战：野外世界","在野外世界中享受额外加成并完成声望挑战。","此任务将为你以及队伍中所有正在进行声望挑战的成员提供野外世界额外经验加成。该加成仅在进行对应内容时生效。升至满级并完成任务目标，即可领取额外的声望挑战奖励！")
pfCoA.imported[80956]=true; pfCoA.friendText[80956]=true
upsertQuestLoc("enUS",81247,"Dungeon Diving","","The Callboard is offering valuable rewards to those elite adventurers who can complete a Normal dungeon. Head to the dungeon finder and join a group to prove your worth then bring proof of your success to the Callboard to claim your rewards.")
upsertQuestLoc("zhCN",81247,"地下城探险","将你成功通关普通难度地下城的凭证带回任意主城的召唤布告板。","召唤布告板正在向能够攻克普通难度地下城的精英冒险者悬赏丰厚奖品。打开地下城查找器加入一支队伍证明你的实力，然后将胜利的凭证带回召唤布告板领取奖励。")
pfCoA.imported[81247]=true; pfCoA.friendText[81247]=true
upsertQuestLoc("enUS",81248,"Heroic Dungeon Diving","","The Callboard is offering valuable rewards to those elite adventurers who can complete a Heroic dungeon. Head to the dungeon finder and join a group to prove your worth then bring proof of your success to the Callboard to claim your rewards.")
upsertQuestLoc("zhCN",81248,"英雄地下城探险","将你成功通关英雄难度地下城的凭证带回任意主城的召唤布告板。","召唤布告板正在向能够攻克英雄难度地下城的精英冒险者悬赏丰厚奖品。打开地下城查找器加入一支队伍证明你的实力，然后将胜利的凭证带回召唤布告板领取奖励。")
pfCoA.imported[81248]=true; pfCoA.friendText[81248]=true
upsertQuestLoc("enUS",81249,"Mythic Dungeon Diving","","The Callboard is offering valuable rewards to those elite adventurers who can complete a Mythic dungeon. Head to the dungeon finder and join a group to prove your worth then bring proof of your success to the Callboard to claim your rewards.")
upsertQuestLoc("zhCN",81249,"史诗地下城探险","将你成功通关史诗难度地下城的凭证带回任意主城的召唤布告板。","召唤布告板正在向能够攻克史诗难度地下城的精英冒险者悬赏丰厚奖品。打开地下城查找器加入一支队伍证明你的实力，然后将胜利的凭证带回召唤布告板领取奖励。")
pfCoA.imported[81249]=true; pfCoA.friendText[81249]=true
upsertQuestLoc("enUS",81255,"City Siege: Battle for Thunder Bluff","","On top of the steepest pillars in the valley of Mulgore is where the tauren have built their home. Thunder Bluff is a city like no other. Burn it down and slay the leader of the tauren Cairne Bloodhoof.")
upsertQuestLoc("zhCN",81255,"城市攻防：雷霆崖之战","在雷霆崖击杀凯恩·血蹄。","牛头人将家园建在了莫高雷山谷中最陡峭的高崖之巅。雷霆崖是一座举世无双的城池。将它付之一炬，并击杀牛头人的领袖凯恩·血蹄。")
pfCoA.imported[81255]=true; pfCoA.friendText[81255]=true
upsertQuestLoc("enUS",100077,"Lead a Raid!","","The Callboard is looking for commanders. Remain the group leader and defeat the final boss of any raid, then return to the Callboard to claim your reward.")
upsertQuestLoc("zhCN",100077,"率领团队出征！","率领任意团队击败一座团队副本的最终首领。","召唤布告板正在招募指挥官。保持团长身份并击败任意团队副本的最终首领，然后返回召唤布告板领取奖励。")
pfCoA.imported[100077]=true; pfCoA.friendText[100077]=true
upsertQuestLoc("enUS",100078,"Lead a Dungeon!","","The Callboard is looking for commanders. Remain the group leader and defeat the final boss of any non-Mythic+ dungeon, then return to the Callboard to claim your reward.")
upsertQuestLoc("zhCN",100078,"率领小队出征！","率领任意非史诗钥石地下城小队击败最终首领。","召唤布告板正在招募指挥官。保持队长身份并击败任意非史诗钥石地下城的最终首领，然后返回召唤布告板领取奖励。")
pfCoA.imported[100078]=true; pfCoA.friendText[100078]=true
upsertQuestLoc("enUS",100080,"Call to Arms: World Boss","","Hero! Ancient powers walk the world again. Gather your allies and bring down Azuregos, Lord Kazzak or one of the Dragons of Nightmare, then return to the Call Board to claim your reward.")
upsertQuestLoc("zhCN",100080,"战斗的召唤：世界首领","击败一名世界首领：艾索雷葛斯、卡扎克或任意一条梦魇之龙。","英雄！古老的强敌再度现身于世间。召集你的盟友，击败艾索雷葛斯、卡扎克或任意一条梦魇之龙，然后返回召唤布告板领取你的奖励。")
pfCoA.imported[100080]=true; pfCoA.friendText[100080]=true
upsertQuestLoc("enUS",170010,"A Threat to Azeroth: Setis","","Attention all Heroes of Azeroth: the Qiraji have been infesting Azeroth for as long as we can remember.$B$BRecently, we they have begun utilizing the powers of the Anubisath in Silithus. The Abunisath are animated giants of living stone that possess strange powers. One particular incarnation of the Abunisath known as Setis has been causing havoc for the noble members of the Cenarion Circle located in Silithus,$B$BGather your forces to destroy Setis.")
upsertQuestLoc("zhCN",170010,"艾泽拉斯的威胁：瑟提斯","消灭瑟提斯！","艾泽拉斯的各位英雄请注意：自我们有记忆以来，其拉虫人就一直肆虐着艾泽拉斯。$B$B近来，他们开始在希利苏斯驱使阿努比萨斯的力量。阿努比萨斯是以活石塑成、蕴藏奇异魔力的活化巨人。其中一具名为瑟提斯的阿努比萨斯化身，正在对驻守希利苏斯的塞纳里奥议会高洁成员们大肆破坏。$B$B集结你们的力量，彻底消灭瑟提斯。")
pfCoA.imported[170010]=true; pfCoA.friendText[170010]=true
upsertQuestLoc("enUS",170011,"A Threat to Azeroth: Azuregos","","Attention all Heroes of Azeroth:$B$BThe blue dragon Azuregos has claimed the ruins of Azshara and the arcane secrets buried there. He lets no one near them, and those who try are never seen again.$B$BGather your forces at the Shrine of Azuregos in Azshara and bring the dragon down.")
upsertQuestLoc("zhCN",170011,"艾泽拉斯的威胁：艾索雷葛斯","击杀蓝龙艾索雷葛斯！","艾泽拉斯的各位英雄请注意：$B$B蓝龙艾索雷葛斯占据了艾萨拉的废墟以及埋藏其中的奥术秘宝。他绝不允许任何人靠近，凡是试图染指者都再未归来。$B$B在艾萨拉的艾索雷葛斯圣坛集结你们的力量，将这头巨龙斩落。")
pfCoA.imported[170011]=true; pfCoA.friendText[170011]=true
upsertQuestLoc("enUS",170012,"A Threat to Azeroth: Lord Kazzak","","Attention all Heroes of Azeroth:$B$BLord Kazzak, the Doom Lord of the Burning Legion, has raised his throne beyond the Tainted Scar in the Blasted Lands. From there he gathers his demons for a new assault on our world.$B$BGather your forces at the Shrine of Lord Kazzak and end the Doom Lord's reign.")
upsertQuestLoc("zhCN",170012,"艾泽拉斯的威胁：卡扎克","击杀末日领主卡扎克！","艾泽拉斯的各位英雄请注意：$B$B燃烧军团的末日领主卡扎克已经在诅咒之地的腐烂之痕深处筑起了王座。他在那里集结恶魔大军，企图向我们的世界发起新一轮攻势。$B$B在卡扎克圣坛集结你们的力量，终结末日领主的统治。")
pfCoA.imported[170012]=true; pfCoA.friendText[170012]=true
upsertQuestLoc("enUS",170013,"A Threat to Azeroth: Atal'zul","","Attention all Heroes of Azeroth:$B$BAtal'zul, the Soulreaver, stirs beneath Zul'Mashar in the Eastern Plaguelands. The souls of the fallen feed his power, and the Scourge is not the only evil that hungers there.$B$BGather your forces at his shrine by Zul'Mashar and destroy the Soulreaver.")
upsertQuestLoc("zhCN",170013,"艾泽拉斯的威胁：阿塔祖尔","击杀噬魂者阿塔祖尔！","艾泽拉斯的各位英雄请注意：$B$B噬魂者阿塔祖尔正在东瘟疫之地的祖玛沙尔地底蠢蠢欲动。亡者的灵魂不断滋养着他的力量，天灾军团并非那片土地上唯一嗜血饥渴的邪恶存在。$B$B在祖玛沙尔旁的圣坛集结你们的力量，消灭这位噬魂者。")
pfCoA.imported[170013]=true; pfCoA.friendText[170013]=true
upsertQuestLoc("enUS",170014,"A Threat to Azeroth: The Will of Soggoth","","Attention all Heroes of Azeroth:$B$BIn Darkshore, by the Master's Glaive, cultists call upon the Will of Soggoth, a servant of the Old Gods. Each night his whispers reach further across the shore.$B$BGather your forces at the Shrine of Soggoth and destroy him before his masters answer.")
upsertQuestLoc("zhCN",170014,"艾泽拉斯的威胁：索格斯之意志","消灭索格斯之意志！","艾泽拉斯的各位英雄请注意：$B$B在黑海岸的主宰之剑旁，邪教徒们正呼唤着上古之神的仆从——索格斯之意志。每当夜幕降临，他的低语便沿着海岸线蔓延得愈发深远。$B$B在索格斯圣坛集结你们的力量，趁他的主人们尚未回应之前将他彻底毁灭。")
pfCoA.imported[170014]=true; pfCoA.friendText[170014]=true
upsertQuestLoc("enUS",170015,"A Threat to Azeroth: Taerar","","Attention all Heroes of Azeroth:$B$BTaerar perhaps the most affected of Ysera's rogue lieutenants has been scaring the denizens of Azeroth. His interaction with the dark force within the Emerald Dream shattered Taerar's sanity as well as his corporeal form. The dragon now exists as a specter with the ability to split into multiple entities, each of which possesses destructive magical powers. Taerar is a cunning and relentless foe who is intent on turning the madness of his existence into reality for the inhabitants of Azeroth.")
upsertQuestLoc("zhCN",170015,"艾泽拉斯的威胁：泰拉尔","击杀梦魇巨龙泰拉尔！","艾泽拉斯的各位英雄请注意：$B$B在伊瑟拉叛变的诸位部下中，泰拉尔或许是受腐化最深的一位，他一直在恐吓着艾泽拉斯的生灵。在翡翠梦境中与黑暗力量的接触不仅摧毁了泰拉尔的神智，也撕裂了他的血肉之躯。如今这头巨龙化作了幽影般的形态，能够分裂出多个分身，每一个都掌握着毁灭性的魔法力量。泰拉尔狡诈而残酷，一心要将自己疯狂的梦魇化作艾泽拉斯居民的现实。")
pfCoA.imported[170015]=true; pfCoA.friendText[170015]=true
upsertQuestLoc("enUS",580181,"Path to Ascension: Complete an Invasion","","An invasion is a periodic World Event that spawns throughout Azeroth that scales to how many players are near the zone.  To find an invasion, you can look on your World Map or ask in World Chat if one is currently up.  To complete an invasion, you must kill the FInal Boss. Once entering an invasion, a percentage completion counter will appear. Once this counter reaches 100% the final boss will appear.")
upsertQuestLoc("zhCN",580181,"飞升之路：完成一次入侵事件","击败一名入侵首领。","入侵事件是会在艾泽拉斯各地周期性触发的世界事件，其强度会根据区域附近的玩家人数动态调整。要寻找正在进行的入侵事件，你可以查看世界地图，或在世界频道询问当前是否已刷新。要完成入侵事件，你必须击杀最终首领。进入入侵区域后，界面上会出现一个完成进度百分比；当进度达到100%时，最终首领便会现身。")
pfCoA.imported[580181]=true; pfCoA.friendText[580181]=true
upsertQuestLoc("enUS",967368,"Bloody Expedition: Ravencrest Monument","","An expedition has been dispatched to the Ravencrest Monument in Azshara to destroy the Spitelash.")
upsertQuestLoc("zhCN",967368,"血腥远征：拉文凯斯雕像","前往艾萨拉的拉文凯斯雕像，消灭怨怒纳迦。此任务仅可在高风险模式下完成。","一支远征队已被派往艾萨拉的拉文凯斯雕像，前去消灭那里的怨怒纳迦。")
pfCoA.imported[967368]=true; pfCoA.friendText[967368]=true
upsertQuestLoc("enUS",967369,"Bloody Expedition: Lake Mennar","","An expedition has been dispatched to Lake Mennar in Azshara to destroy the Blue Dragonspawn.")
upsertQuestLoc("zhCN",967369,"血腥远征：门纳尔湖","前往艾萨拉的门纳尔湖，消灭蓝色龙人。此任务仅可在高风险模式下完成。","一支远征队已被派往艾萨拉的门纳尔湖，前去消灭那里的蓝色龙人。")
pfCoA.imported[967369]=true; pfCoA.friendText[967369]=true
upsertQuestLoc("enUS",967370,"Bloody Expedition: South Azshara","","Attention all hunters! A bounty has been issued on giants of Azshara!")
upsertQuestLoc("zhCN",967370,"血腥远征：南艾萨拉","前往艾萨拉完成狩猎。此任务仅可在高风险模式下完成。","各位猎人请注意！针对艾萨拉巨人的悬赏令已经发布！")
pfCoA.imported[967370]=true; pfCoA.friendText[967370]=true
upsertQuestLoc("enUS",967373,"Bloody Expedition: Slithering Scar","","An expedition has been dispatched to The Slithering Scar in Un'goro Crater to destroy the Gorishi.")
upsertQuestLoc("zhCN",967373,"血腥远征：巨痕谷","前往安戈洛环形山的巨痕谷，消灭格里什异种虫。此任务仅可在高风险模式下完成。","一支远征队已被派往安戈洛环形山的巨痕谷，前去消灭那里的格里什异种虫。")
pfCoA.imported[967373]=true; pfCoA.friendText[967373]=true
upsertQuestLoc("enUS",967374,"Bloody Expedition: Fungal Rock","","An expedition has been dispatched to the Fungal Rock in Un'goro Crater to destroy the Gorillas.")
upsertQuestLoc("zhCN",967374,"血腥远征：蘑菇石","前往安戈洛环形山的蘑菇石，消灭猩猩。此任务仅可在高风险模式下完成。","一支远征队已被派往安戈洛环形山的蘑菇石，前去消灭那里的猩猩。")
pfCoA.imported[967374]=true; pfCoA.friendText[967374]=true
upsertQuestLoc("enUS",967375,"Bloody Expedition: East Un'goro Crater","","Attention all hunters! Hemit Nesingwary has issued a bounty on the beasts of Un'goro Crater!")
upsertQuestLoc("zhCN",967375,"血腥远征：安戈洛环形山东部","前往安戈洛环形山完成狩猎。此任务仅可在高风险模式下完成。","各位猎人请注意！赫米特·奈辛瓦里已经对安戈洛环形山的野兽发布了悬赏！")
pfCoA.imported[967375]=true; pfCoA.friendText[967375]=true
upsertQuestLoc("enUS",967376,"Bloody Expedition: Silithid Pest Control - Hive'Zora","","An expedition has been dispatched to Hive'Zora in Silithus to destroy the Silithid.")
upsertQuestLoc("zhCN",967376,"血腥远征：清剿异种虫——佐拉虫巢","前往希利苏斯的佐拉虫巢，消灭异种虫。此任务仅可在高风险模式下完成。","一支远征队已被派往希利苏斯的佐拉虫巢，前去消灭那里的异种虫。")
pfCoA.imported[967376]=true; pfCoA.friendText[967376]=true
upsertQuestLoc("enUS",967377,"Bloody Expedition: The Crystal Vale","","An expedition has been dispatched to The Crystal Vale in Silithus to destroy the Elementals.")
upsertQuestLoc("zhCN",967377,"血腥远征：水晶谷","前往希利苏斯的水晶谷，消灭元素生物。此任务仅可在高风险模式下完成。","一支远征队已被派往希利苏斯的水晶谷，前去消灭那里的元素生物。")
pfCoA.imported[967377]=true; pfCoA.friendText[967377]=true
upsertQuestLoc("enUS",967378,"Bloody Expedition: North Silithus","","Attention all hunters! Hemit Nesingwary has issued a bounty on the beasts of Silithus!")
upsertQuestLoc("zhCN",967378,"血腥远征：北希利苏斯","前往希利苏斯完成狩猎。此任务仅可在高风险模式下完成。","各位猎人请注意！赫米特·奈辛瓦里已经对希利苏斯的野兽发布了悬赏！")
pfCoA.imported[967378]=true; pfCoA.friendText[967378]=true
upsertQuestLoc("enUS",967379,"Bloody Expedition: Southwind Village","","An expedition has been dispatched to Southwind Village in Silithus to destroy the Ghosts.")
upsertQuestLoc("zhCN",967379,"血腥远征：南风村","前往希利苏斯的南风村，消灭幽灵。此任务仅可在高风险模式下完成。","一支远征队已被派往希利苏斯的南风村，前去消灭那里的幽灵。")
pfCoA.imported[967379]=true; pfCoA.friendText[967379]=true
upsertQuestLoc("enUS",967380,"Bloody Expedition: Silithid Pest Control - Hive'Regal","","An expedition has been dispatched to Hive'Regal in Silithus to destroy the Silithid.")
upsertQuestLoc("zhCN",967380,"血腥远征：清剿异种虫——雷戈虫巢","前往希利苏斯的雷戈虫巢，消灭异种虫。此任务仅可在高风险模式下完成。","一支远征队已被派往希利苏斯的雷戈虫巢，前去消灭那里的异种虫。")
pfCoA.imported[967380]=true; pfCoA.friendText[967380]=true
upsertQuestLoc("enUS",967381,"Bloody Expedition: East Silithus","","Attention all hunters! Hemit Nesingwary has issued a bounty on the beasts of Silithus!")
upsertQuestLoc("zhCN",967381,"血腥远征：东希利苏斯","前往希利苏斯完成狩猎。此任务仅可在高风险模式下完成。","各位猎人请注意！赫米特·奈辛瓦里已经对希利苏斯的野兽发布了悬赏！")
pfCoA.imported[967381]=true; pfCoA.friendText[967381]=true
upsertQuestLoc("enUS",967382,"Bloody Expedition: Zul'Mashar","","An expedition has been dispatched to Zul'Mashar in Eastern Plaguelands to destroy the Mossflayer Trolls.")
upsertQuestLoc("zhCN",967382,"血腥远征：祖玛沙尔","前往东瘟疫之地的祖玛沙尔，消灭烂苔巨魔。此任务仅可在高风险模式下完成。","一支远征队已被派往东瘟疫之地的祖玛沙尔，前去消灭那里的烂苔巨魔。")
pfCoA.imported[967382]=true; pfCoA.friendText[967382]=true
upsertQuestLoc("enUS",967383,"Bloody Expedition: Plague Woods of Eastern Plaguelands","","Attention all hunters! Hemit Nesingwary has issued a bounty on the beasts of Eastern Plaguelands!")
upsertQuestLoc("zhCN",967383,"血腥远征：东瘟疫之地病木林","前往东瘟疫之地完成狩猎。此任务仅可在高风险模式下完成。","各位猎人请注意！赫米特·奈辛瓦里已经对东瘟疫之地的野兽发布了悬赏！")
pfCoA.imported[967383]=true; pfCoA.friendText[967383]=true
upsertQuestLoc("enUS",967384,"Bloody Expedition: Corin's Crossing","","An expedition has been dispatched to Corin's Crossing in Eastern Plaguelands to destroy the Undead.")
upsertQuestLoc("zhCN",967384,"血腥远征：考林路口","前往东瘟疫之地的考林路口，消灭亡灵。此任务仅可在高风险模式下完成。","一支远征队已被派往东瘟疫之地的考林路口，前去消灭那里的亡灵。")
pfCoA.imported[967384]=true; pfCoA.friendText[967384]=true
upsertQuestLoc("enUS",967385,"Bloody Expedition: Plague Woods of Western Plaguelands","","Attention all hunters! Hemit Nesingwary has issued a bounty on the beasts of Western Plaguelands!")
upsertQuestLoc("zhCN",967385,"血腥远征：西瘟疫之地瘟疫林地","前往西瘟疫之地完成狩猎。此任务仅可在高风险模式下完成。","各位猎人请注意！赫米特·奈辛瓦里已经对西瘟疫之地的野兽发布了悬赏！")
pfCoA.imported[967385]=true; pfCoA.friendText[967385]=true
upsertQuestLoc("enUS",967386,"Bloody Expedition: Dwarves of Burning Steppes","","Attention all hunters! A bounty has been issued on dwarfs of Burning Steppes!")
upsertQuestLoc("zhCN",967386,"血腥远征：燃烧平原的矮人","前往燃烧平原完成狩猎。此任务仅可在高风险模式下完成。","各位猎人请注意！针对燃烧平原矮人的悬赏令已经发布！")
pfCoA.imported[967386]=true; pfCoA.friendText[967386]=true
upsertQuestLoc("enUS",967387,"Bloody Expedition: The Pillar of Ash","","An expedition has been dispatched to The Pillar of Ash in Burning Steppes to destroy the Blackrock Orcs.")
upsertQuestLoc("zhCN",967387,"血腥远征：灰烬之柱","前往燃烧平原的灰烬之柱，消灭黑石兽人。此任务仅可在高风险模式下完成。","一支远征队已被派往燃烧平原的灰烬之柱，前去消灭那里的黑石兽人。")
pfCoA.imported[967387]=true; pfCoA.friendText[967387]=true
upsertQuestLoc("enUS",967388,"Bloody Expedition: Draco'dar","","An expedition has been dispatched to Draco'dar in Burning Steppes to destroy the Black Dragonspawn.")
upsertQuestLoc("zhCN",967388,"血腥远征：德拉考达尔","前往燃烧平原的德拉考达尔，清剿黑色龙人。此任务仅可在高风险模式下完成。","一支远征队已被派往燃烧平原的德拉考达尔，前去消灭那里的黑色龙人。")
pfCoA.imported[967388]=true; pfCoA.friendText[967388]=true
upsertQuestLoc("enUS",967389,"Bloody Expedition: West Winterspring","","Attention all hunters! A bounty has been issued on wildlife of Winterspring!")
upsertQuestLoc("zhCN",967389,"血腥远征：冬泉谷西部","前往冬泉谷完成狩猎。此任务仅可在高风险模式下完成。","各位猎人请注意！针对冬泉谷野生动物的悬赏令已经发布！")
pfCoA.imported[967389]=true; pfCoA.friendText[967389]=true
upsertQuestLoc("enUS",967399,"Bloody Expedition: Plague Beasts of Western Plaguelands","","Attention all hunters! Hemit Nesingwary has issued a bounty on the beasts of Western Plaguelands!")
upsertQuestLoc("zhCN",967399,"血腥远征：西瘟疫之地的瘟疫野兽","前往西瘟疫之地完成狩猎。此任务仅可在高风险模式下完成。","各位猎人请注意！赫米特·奈辛瓦里已经对西瘟疫之地的野兽发布了悬赏！")
pfCoA.imported[967399]=true; pfCoA.friendText[967399]=true
upsertQuestLoc("enUS",967400,"Bloody Expedition: Northridge Lumber Camp","","An expedition has been dispatched to Northridge Lumber Camp in Western Plaguelands to halt the efforts of the Scarlet Crusade.")
upsertQuestLoc("zhCN",967400,"血腥远征：北山伐木场","前往西瘟疫之地的北山伐木场，阻止血色十字军的行动。此任务仅可在高风险模式下完成。","一支远征队已被派往西瘟疫之地的北山伐木场，前去阻止血色十字军的行动。")
pfCoA.imported[967400]=true; pfCoA.friendText[967400]=true
upsertQuestLoc("enUS",967401,"Bloody Expedition: The Weeping Cave","","An expedition has been dispatched to The Weeping Cave in Western Plaguelands to destroy the Oozes.")
upsertQuestLoc("zhCN",967401,"血腥远征：哭泣之洞","前往西瘟疫之地的哭泣之洞，消灭软泥怪。此任务仅可在高风险模式下完成。","一支远征队已被派往西瘟疫之地的哭泣之洞，前去消灭那里的软泥怪。")
pfCoA.imported[967401]=true; pfCoA.friendText[967401]=true
upsertQuestLoc("enUS",967402,"Bloody Expedition: The Fungal Vale","","An expedition has been dispatched to The Fungal Vale in Eastern Plaguelands to destroy the Scourge.")
upsertQuestLoc("zhCN",967402,"血腥远征：蘑菇谷","前往东瘟疫之地的蘑菇谷，消灭天灾军团。此任务仅可在高风险模式下完成。","一支远征队已被派往东瘟疫之地的蘑菇谷，前去消灭那里的天灾军团。")
pfCoA.imported[967402]=true; pfCoA.friendText[967402]=true
upsertQuestLoc("enUS",967403,"Bloody Expedition: The Undercroft","","An expedition has been dispatched to The Undercroft in Eastern Plaguelands to slay the Undead.")
upsertQuestLoc("zhCN",967403,"血腥远征：墓室","前往东瘟疫之地的墓室，击杀亡灵。此任务仅可在高风险模式下完成。","一支远征队已被派往东瘟疫之地的墓室，前去击杀那里的亡灵。")
pfCoA.imported[967403]=true; pfCoA.friendText[967403]=true
upsertQuestLoc("enUS",967404,"Bloody Expedition: Blighted Elementals of Eastern Plaguelands","","Attention all hunters! A bounty has been issued on plague elementals of Eastern Plaguelands!")
upsertQuestLoc("zhCN",967404,"血腥远征：东瘟疫之地的枯萎元素","前往东瘟疫之地完成狩猎。此任务仅可在高风险模式下完成。","各位猎人请注意！针对东瘟疫之地瘟疫元素的悬赏令已经发布！")
pfCoA.imported[967404]=true; pfCoA.friendText[967404]=true
upsertQuestLoc("enUS",967414,"Bloody Expedition: Storming the Beach","","An expedition has been dispatched to The Shattered Strand in Azshara to destroy the Spitelash Naga.")
upsertQuestLoc("zhCN",967414,"血腥远征：强攻海滩","前往艾萨拉的破碎海岸，消灭怨怒纳迦。此任务仅可在高风险模式下完成。","一支远征队已被派往艾萨拉的破碎海岸，前去消灭那里的怨怒纳迦。")
pfCoA.imported[967414]=true; pfCoA.friendText[967414]=true
upsertQuestLoc("enUS",967415,"Bloody Expedition: Arkkoran Assault","","An expedition has been dispatched to the Temple of Arkkoran in Azshara to destroy the Arkkoran.")
upsertQuestLoc("zhCN",967415,"血腥远征：突袭亚考兰","前往艾萨拉的亚考兰神殿，消灭亚考兰龙虾人。此任务仅可在高风险模式下完成。","一支远征队已被派往艾萨拉的亚考兰神殿，前去消灭那里的亚考兰龙虾人。")
pfCoA.imported[967415]=true; pfCoA.friendText[967415]=true
upsertQuestLoc("enUS",967416,"Bloody Expedition: North Azshara","","Attention all hunters! Hemit Nesingwary has issued a bounty on the beasts of Azshara!")
upsertQuestLoc("zhCN",967416,"血腥远征：北艾萨拉","前往艾萨拉完成狩猎。此任务仅可在高风险模式下完成。","各位猎人请注意！赫米特·奈辛瓦里已经对艾萨拉的野兽发布了悬赏！")
pfCoA.imported[967416]=true; pfCoA.friendText[967416]=true
upsertQuestLoc("enUS",967417,"Bloody Expedition: Kickin' Jurass","","An expedition has been dispatched to Terror Run in Un'goro Crater to destroy the Dinosaurs.")
upsertQuestLoc("zhCN",967417,"血腥远征：痛扁恐龙","前往安戈洛环形山的恐惧小道，消灭恐龙。此任务仅可在高风险模式下完成。","一支远征队已被派往安戈洛环形山的恐惧小道，前去消灭那里的恐龙。")
pfCoA.imported[967417]=true; pfCoA.friendText[967417]=true
upsertQuestLoc("enUS",967418,"Bloody Expedition: Hunt in Un'goro Crater","","Attention all hunters! Hemit Nesingwary has issued a bounty on the beasts of Un'goro Crater!")
upsertQuestLoc("zhCN",967418,"血腥远征：狩猎安戈洛环形山","前往安戈洛环形山完成狩猎。此任务仅可在高风险模式下完成。","各位猎人请注意！赫米特·奈辛瓦里已经对安戈洛环形山的野兽发布了悬赏！")
pfCoA.imported[967418]=true; pfCoA.friendText[967418]=true
upsertQuestLoc("enUS",967419,"Bloody Expedition: Tar Lord Takedown","","An expedition has been dispatched to the Lakkari Tar Pits in Un'goro Crater to destroy the Tar Elementals.")
upsertQuestLoc("zhCN",967419,"血腥远征：击倒焦油兽王","前往安戈洛环形山的拉卡利油沼，消灭焦油元素。此任务仅可在高风险模式下完成。","一支远征队已被派往安戈洛环形山的拉卡利油沼，前去消灭那里的焦油元素。")
pfCoA.imported[967419]=true; pfCoA.friendText[967419]=true
upsertQuestLoc("enUS",967420,"Bloody Expedition: Mood to Brood","","An expedition has been dispatched to Terror Wing Path in Burning Steppes to destroy the Black Dragonspawn.")
upsertQuestLoc("zhCN",967420,"血腥远征：剿灭龙裔","前往燃烧平原的龙翼小径，清剿黑色龙人。此任务仅可在高风险模式下完成。","一支远征队已被派往燃烧平原的龙翼小径，前去消灭那里的黑色龙人。")
pfCoA.imported[967420]=true; pfCoA.friendText[967420]=true
upsertQuestLoc("enUS",967421,"Bloody Expedition: Gutting the Firegut","","An expedition has been dispatched to Dreadmaul Rock in Burning Steppes to destroy the Firegut Ogres.")
upsertQuestLoc("zhCN",967421,"血腥远征：铲除火腹食人魔","前往燃烧平原的巨槌石，消灭火腹食人魔。此任务仅可在高风险模式下完成。","一支远征队已被派往燃烧平原的巨槌石，去消灭那里的火腹食人魔。")
pfCoA.imported[967421]=true; pfCoA.friendText[967421]=true
upsertQuestLoc("enUS",967422,"Bloody Expedition: Beasts of Burning Steppes","","Attention all hunters! Hemit Nesingwary has issued a bounty on the beasts of Burning Steppes!")
upsertQuestLoc("zhCN",967422,"血腥远征：燃烧平原的野兽","前往燃烧平原并完成狩猎。此任务仅可在高风险模式下完成。","所有猎人请注意！赫米特·奈辛瓦里对燃烧平原的野兽发布了悬赏！")
pfCoA.imported[967422]=true; pfCoA.friendText[967422]=true
upsertQuestLoc("enUS",967423,"Bloody Expedition: Plaguewood Burnout","","An expedition has been dispatched to Plaguewood in Eastern Plaguelands to destroy the Scourge.")
upsertQuestLoc("zhCN",967423,"血腥远征：清剿病木林","前往东瘟疫之地的病木林，消灭天灾军团。此任务仅可在高风险模式下完成。","一支远征队已被派往东瘟疫之地的病木林，去消灭那里的天灾军团。")
pfCoA.imported[967423]=true; pfCoA.friendText[967423]=true
upsertQuestLoc("enUS",967424,"Bloody Expedition: Plague Beasts of Eastern Plaguelands","","Attention all hunters! Hemit Nesingwary has issued a bounty on the beasts of Eastern Plaguelands!")
upsertQuestLoc("zhCN",967424,"血腥远征：东瘟疫之地的瘟疫野兽","前往东瘟疫之地并完成狩猎。此任务仅可在高风险模式下完成。","所有猎人请注意！赫米特·奈辛瓦里对东瘟疫之地的野兽发布了悬赏！")
pfCoA.imported[967424]=true; pfCoA.friendText[967424]=true
upsertQuestLoc("enUS",967425,"Bloody Expedition: Scarlet Butchery","","An expedition has been dispatched to Tyr's Hand in Eastern Plaguelands to destroy the Scarlet Crusade.")
upsertQuestLoc("zhCN",967425,"血腥远征：血洗血色十字军","前往东瘟疫之地的提尔之手，消灭血色十字军。此任务仅可在高风险模式下完成。","一支远征队已被派往东瘟疫之地的提尔之手，去消灭那里的血色十字军。")
pfCoA.imported[967425]=true; pfCoA.friendText[967425]=true
upsertQuestLoc("enUS",967426,"Bloody Expedition: Hearthglen Takeover","","An expedition has been dispatched to Hearthglen in Western Plaguelands to cleanse the Scarlet Crusade.")
upsertQuestLoc("zhCN",967426,"血腥远征：攻占壁炉谷","前往西瘟疫之地的壁炉谷，肃清血色十字军。此任务仅可在高风险模式下完成。","一支远征队已被派往西瘟疫之地的壁炉谷，去肃清那里的血色十字军。")
pfCoA.imported[967426]=true; pfCoA.friendText[967426]=true
upsertQuestLoc("enUS",967427,"Bloody Expedition: Plague Beasts of Western Plaguelands","","Attention all hunters! Hemit Nesingwary has issued a bounty on the beasts of Western Plaguelands!")
upsertQuestLoc("zhCN",967427,"血腥远征：西瘟疫之地的瘟疫野兽","前往西瘟疫之地并完成狩猎。此任务仅可在高风险模式下完成。","所有猎人请注意！赫米特·奈辛瓦里对西瘟疫之地的野兽发布了悬赏！")
pfCoA.imported[967427]=true; pfCoA.friendText[967427]=true
upsertQuestLoc("enUS",967428,"Bloody Expedition: Andorhal Annihilation","","An expedition has been dispatched to the Ruins of Andorhal in Western Plaguelands to cleanse the Scourge.")
upsertQuestLoc("zhCN",967428,"血腥远征：荡平安多哈尔","前往西瘟疫之地的安多哈尔废墟，肃清天灾军团。此任务仅可在高风险模式下完成。","一支远征队已被派往西瘟疫之地的安多哈尔废墟，去肃清那里的天灾军团。")
pfCoA.imported[967428]=true; pfCoA.friendText[967428]=true
upsertQuestLoc("enUS",967429,"Bloody Expedition: Field of Tears","","An expedition has been dispatched to Felstone Field and Dalson's Tears in Western Plaguelands to destroy the Scourge.")
upsertQuestLoc("zhCN",967429,"血腥远征：泪水农场","前往西瘟疫之地的费尔斯通农场与达尔松之泪，消灭天灾军团。此任务仅可在高风险模式下完成。","一支远征队已被派往西瘟疫之地的费尔斯通农场与达尔松之泪，去消灭那里的天灾军团。")
pfCoA.imported[967429]=true; pfCoA.friendText[967429]=true
upsertQuestLoc("enUS",967430,"Bloody Expedition: Haunting Harvest","","An expedition has been dispatched to The Writhing Haunt and Gahrron's Withering in Western Plaguelands to destroy the Undead.")
upsertQuestLoc("zhCN",967430,"血腥远征：鬼屋收割","前往西瘟疫之地的嚎哭鬼屋与盖罗恩农场，消灭亡灵。此任务仅可在高风险模式下完成。","一支远征队已被派往西瘟疫之地的嚎哭鬼屋与盖罗恩农场，去消灭那里的亡灵。")
pfCoA.imported[967430]=true; pfCoA.friendText[967430]=true
upsertQuestLoc("enUS",967431,"Bloody Expedition: Winterfall Maul","","An expedition has been dispatched to Winterfall Village in Winterspring to destroy the Winterfall Furbolgs.")
upsertQuestLoc("zhCN",967431,"血腥远征：痛击冬泉熊怪","前往冬泉谷的寒水村，消灭冬泉熊怪。此任务仅可在高风险模式下完成。","一支远征队已被派往冬泉谷的寒水村，去消灭那里的冬泉熊怪。")
pfCoA.imported[967431]=true; pfCoA.friendText[967431]=true
upsertQuestLoc("enUS",967432,"Bloody Expedition: Frostsaber Fray","","An expedition has been dispatched to Frostsaber Rock in Winterspring to destroy the Frostsabers.")
upsertQuestLoc("zhCN",967432,"血腥远征：霜刀石激战","前往冬泉谷的霜刀石，消灭霜刃豹。此任务仅可在高风险模式下完成。","一支远征队已被派往冬泉谷的霜刀石，去消灭那里的霜刃豹。")
pfCoA.imported[967432]=true; pfCoA.friendText[967432]=true
upsertQuestLoc("enUS",967433,"Bloody Expedition: North Winterspring","","Attention all hunters! Hemit Nesingwary has issued a bounty on the beasts of Winterspring!")
upsertQuestLoc("zhCN",967433,"血腥远征：冬泉谷北部","前往冬泉谷并完成狩猎。此任务仅可在高风险模式下完成。","所有猎人请注意！赫米特·奈辛瓦里对冬泉谷的野兽发布了悬赏！")
pfCoA.imported[967433]=true; pfCoA.friendText[967433]=true
upsertQuestLoc("enUS",967434,"Bloody Expedition: Frost Mauling","","An expedition has been dispatched to Frostwhisper Gorge in Winterspring to destroy the Frostmaul Giants.")
upsertQuestLoc("zhCN",967434,"血腥远征：重创霜槌巨人","前往冬泉谷的霜语峡谷，消灭霜槌巨人。此任务仅可在高风险模式下完成。","一支远征队已被派往冬泉谷的霜语峡谷，去消灭那里的霜槌巨人。")
pfCoA.imported[967434]=true; pfCoA.friendText[967434]=true
upsertQuestLoc("enUS",967435,"Bloody Expedition: Owlbeast Onslaught","","An expedition has been dispatched to Owl Wing Thicket or the Hidden Grove in Winterspring to destroy the Owlbeasts.")
upsertQuestLoc("zhCN",967435,"血腥远征：枭兽猛攻","前往冬泉谷的枭翼树丛或隐秘小林，消灭枭兽。此任务仅可在高风险模式下完成。","一支远征队已被派往冬泉谷的枭翼树丛或隐秘小林，去消灭那里的枭兽。")
pfCoA.imported[967435]=true; pfCoA.friendText[967435]=true
upsertQuestLoc("enUS",967437,"Bloody Expedition: Cobalt Culling","","An expedition has been dispatched to Mazthoril in Winterspring to destroy the Cobalt Wyrmkin.")
upsertQuestLoc("zhCN",967437,"血腥远征：猎杀深蓝龙族","前往冬泉谷的麦索瑞尔，消灭深蓝龙族。此任务仅可在高风险模式下完成。","一支远征队已被派往冬泉谷的麦索瑞尔，去消灭那里的深蓝龙族。")
pfCoA.imported[967437]=true; pfCoA.friendText[967437]=true
upsertQuestLoc("enUS",967438,"Bloody Expedition: Goodnight Twilight","","An expedition has been dispatched to the Twilight Camps in Silithus to destroy the Twilight Cultists.")
upsertQuestLoc("zhCN",967438,"血腥远征：暮光末日","前往希利苏斯的暮光营地，消灭暮光教徒。此任务仅可在高风险模式下完成。","一支远征队已被派往希利苏斯的暮光营地，去消灭那里的暮光教徒。")
pfCoA.imported[967438]=true; pfCoA.friendText[967438]=true
upsertQuestLoc("enUS",967439,"Bloody Expedition: West Silithus","","Attention all hunters! Hemit Nesingwary has issued a bounty on the beasts of Silithus!")
upsertQuestLoc("zhCN",967439,"血腥远征：希利苏斯西部","前往希利苏斯并完成狩猎。此任务仅可在高风险模式下完成。","所有猎人请注意！赫米特·奈辛瓦里对希利苏斯的野兽发布了悬赏！")
pfCoA.imported[967439]=true; pfCoA.friendText[967439]=true
upsertQuestLoc("enUS",967440,"Bloody Expedition: Silithid Pest Control - Hive'Ashi","","An expedition has been dispatched to Hive'Ashi in Silithus to destroy the Silithid.")
upsertQuestLoc("zhCN",967440,"血腥远征：清除异种虫害——亚什虫巢","前往希利苏斯的亚什虫巢，消灭异种虫。此任务仅可在高风险模式下完成。","一支远征队已被派往希利苏斯的亚什虫巢，去消灭那里的异种虫。")
pfCoA.imported[967440]=true; pfCoA.friendText[967440]=true
upsertQuestLoc("enUS",1005030,"A Delicate Situation: Copper Ore","","Workers rights this, workers rights that.$B$BWe need your help heroes. It may be menial work, but the peasants in the mines formed a union and went on strike. This is a very delicate situation, and we have deadlines to meet.$B$BCollect 20 Copper Ores. Naturally, you will be handsomely rewarded for your assistance, hero.")
upsertQuestLoc("zhCN",1005030,"微妙的处境：铜矿石","收集20块铜矿石。","左一个劳工权益，右一个劳工权益。$B$B我们需要你的帮助，英雄。这或许只是些琐碎的杂活，但矿井里的农夫们组建了工会并开始罢工了。眼下处境十分微妙，而我们还有截止期限要赶。$B$B收集20块铜矿石。当然，作为对你援助的回报，我们会给予你丰厚的奖赏，英雄。")
pfCoA.imported[1005030]=true; pfCoA.friendText[1005030]=true
upsertQuestLoc("enUS",1005053,"A Delicate Situation: Iron Bar","","Attention all heroes!$B$BWe are in need of your immediate assistance! Our smelters recently formed a union and went on strike! Something about a workplace injury that we missed, with all their complaining, I honestly can't remember what this was all about. Anyways, this is a delicate situation, and we have deadlines to meet...$B$BSmelt 15 Iron Bars. Naturally, you will be handsomely rewarded for your assistance, hero.")
upsertQuestLoc("zhCN",1005053,"微妙的处境：铁锭","收集15块铁锭。","所有英雄请注意！$B$B我们需要你的紧急援助！我们的熔炼工最近组建了工会，还罢工了！好像是说我们漏处理了一起工伤事故，可他们整天抱怨个没完，说实话我都记不清到底是怎么回事了。不管怎样，眼下处境十分微妙，而我们还有截止期限要赶……$B$B熔炼15块铁锭。当然，作为对你援助的回报，我们会给予你丰厚的奖赏，英雄。")
pfCoA.imported[1005053]=true; pfCoA.friendText[1005053]=true
upsertQuestLoc("enUS",1005109,"A Delicate Situation: Bruiseweed","","Calling all Heroes!$B$BWe have recently had our alchemists doing some unsanctioned chemical weapons research.. To sum it up, we were trying to make a poison bomb. In hindsight, maybe we shouldn't have diverted all of our resources to such a ridiculous project, but hindsight is 20/20, right? Anyways, all of our herbalists are... indisposed at the moment.. Due to some mysterious and completely unrelated mass poisoning.$B$BWe still have deadlines to meet. Our alchemists require 10 Bruiseweeds. Naturally, you will be handsomely rewarded for your assistance, hero.")
upsertQuestLoc("zhCN",1005109,"微妙的处境：跌打草","收集10株跌打草。","征召所有英雄！$B$B最近我们让炼金师们私下开展了一些未经批准的化学武器研究……长话短说，我们当时试图制造一枚毒气炸弹。事后想想，也许我们当初不该把所有资源都投入这么荒唐的项目，不过谁不是事后诸葛亮呢，对吧？总之，我们所有的草药师目前都……抱恙在身，起因是一场神秘且与此事“毫无关联”的群体中毒事件。$B$B我们依然有截止期限要赶。我们的炼金师需要10株跌打草。当然，作为对你援助的回报，我们会给予你丰厚的奖赏，英雄。")
pfCoA.imported[1005109]=true; pfCoA.friendText[1005109]=true
upsertQuestLoc("enUS",1005161,"A Delicate Situation: Heavy Leather","","Attention Heroes!$B$BWe need your help filling out a supply order the leatherworker's guild recently put in. Our skinners have been stopped and harassed while working by animal rights activists, it is looking like we aren't going to be able to meet any of our orders until this all blows over. That is where you come in though, Hero...Protest or not, we have orders to fill, and I am sure they wouldn't dare to stop you. Our leatherworkers need 20 Heavy Leathers. Naturally, you will be handsomely rewarded for your assistance, hero.")
upsertQuestLoc("zhCN",1005161,"微妙的处境：重皮","收集20张重皮。","英雄们请注意！$B$B我们需要你帮忙完成制皮师公会最近下达的一批补给订单。我们的剥皮师在干活时遭到了动物保护主义者的阻拦和骚扰，照这样下去，在这场风波平息之前，我们恐怕一笔订单都交不出来了。这正是需要你出马的时候，英雄……不管有没有抗议，订单都得按时交付，而且我敢肯定他们绝不敢阻拦你。我们的制皮师需要20张重皮。当然，作为对你援助的回报，我们会给予你丰厚的奖赏，英雄。")
pfCoA.imported[1005161]=true; pfCoA.friendText[1005161]=true
upsertQuestLoc("enUS",1005177,"A Delicate Situation: Turtle Scale","","Attention Heroes!$B$BWe need your help filling out a supply order the leatherworker's guild recently put in. Our skinners have been stopped and harassed while working by animal rights activists, it is looking like we aren't going to be able to meet any of our orders until this all blows over. That is where you come in though, Hero...Protest or not, we have orders to fill, and I am sure they wouldn't dare to stop you. Our leatherworkers need 20 Turtle Scales. Naturally, you will be handsomely rewarded for your assistance, hero.")
upsertQuestLoc("zhCN",1005177,"微妙的处境：龟壳","收集15个龟壳。","英雄们请注意！$B$B我们需要你帮忙完成制皮师公会最近下达的一批补给订单。我们的剥皮师在干活时遭到了动物保护主义者的阻拦和骚扰，照这样下去，在这场风波平息之前，我们恐怕一笔订单都交不出来了。这正是需要你出马的时候，英雄……不管有没有抗议，订单都得按时交付，而且我敢肯定他们绝不敢阻拦你。我们的制皮师需要20个龟壳。当然，作为对你援助的回报，我们会给予你丰厚的奖赏，英雄。")
pfCoA.imported[1005177]=true; pfCoA.friendText[1005177]=true
upsertQuestLoc("enUS",1005265,"High-Risk Bounty: Lord Kazzak","","Lord Kazzak waits on the Throne of the Doom Lord, beyond his shrine in the Tainted Scar. Only those who walk the High-Risk path are asked to face him. Defeat the Doom Lord and bring back his dark blood as proof.")
upsertQuestLoc("zhCN",1005265,"高风险悬赏：卡扎克","将卡扎克的黑暗之血交回布告板。","卡扎克正潜伏在腐烂之痕圣坛之外的末日领主王座之上。唯有踏上高风险之路的勇士，才会被征召去直面这位强敌。击败这位末日领主，并带回他的黑暗之血作为凭证。")
pfCoA.imported[1005265]=true; pfCoA.friendText[1005265]=true
upsertQuestLoc("enUS",1005266,"High-Risk Bounty: Azuregos","","The blue dragon Azuregos guards the ruins of Azshara and lets no one near the magic he hoards. Only those who walk the High-Risk path are asked to face him. Defeat him and bring back one of his scales as proof.")
upsertQuestLoc("zhCN",1005266,"高风险悬赏：艾索雷葛斯","将一片艾索雷葛斯的鳞片交回布告板。","蓝龙艾索雷葛斯守卫着艾萨拉的废墟，绝不允许任何人染指他囤积的魔法。唯有踏上高风险之路的勇士，才会被征召去直面这位强敌。击败他，并带回他的一片鳞片作为凭证。")
pfCoA.imported[1005266]=true; pfCoA.friendText[1005266]=true
upsertQuestLoc("enUS",1005300,"A Threat to Azeroth: Korrim Snowgrave","","Attention all Heroes of Azeroth:$B$BKorrim Snowgrave has made the frozen wastes of Winterspring his domain. Travelers who stray from the road are found in the ice, and his strength grows with every one of them.$B$BGather your forces at his shrine in Winterspring and put an end to Snowgrave.")
upsertQuestLoc("zhCN",1005300,"艾泽拉斯的威胁：科里姆·雪墓","消灭科里姆·雪墓！","艾泽拉斯的所有英雄请注意：$B$B科里姆·雪墓已将冬泉谷的冰封荒原据为己有。凡是偏离大路的旅人，最终都被发现冻死在坚冰之中，而他的力量也随之不断壮大。$B$B在冬泉谷他的圣坛处集结兵力，彻底终结雪墓的威胁。")
pfCoA.imported[1005300]=true; pfCoA.friendText[1005300]=true
upsertQuestLoc("enUS",1005309,"Short on Supplies: Elixir of Defense","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 5 Elixir of Defenses in order to make ends meet.")
upsertQuestLoc("zhCN",1005309,"补给短缺：防御药剂","收集5瓶防御药剂。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要5瓶防御药剂才能渡过难关。")
pfCoA.imported[1005309]=true; pfCoA.friendText[1005309]=true
upsertQuestLoc("enUS",1005318,"Short on Supplies: Swim Speed Potion","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 5 Swim Speed Potions in order to make ends meet.")
upsertQuestLoc("zhCN",1005318,"补给短缺：速游药水","收集5瓶速游药水。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要5瓶速游药水才能渡过难关。")
pfCoA.imported[1005318]=true; pfCoA.friendText[1005318]=true
upsertQuestLoc("enUS",1005327,"Short on Supplies: Elixir of Greater Intellect","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 5 Elixir of Greater Intellects in order to make ends meet.")
upsertQuestLoc("zhCN",1005327,"补给短缺：强效聪颖药剂","收集5瓶强效聪颖药剂。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要5瓶强效聪颖药剂才能渡过难关。")
pfCoA.imported[1005327]=true; pfCoA.friendText[1005327]=true
upsertQuestLoc("enUS",1005345,"Short on Supplies: Coarse Sharpening Stone","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 5 Coarse Sharpening Stones in order to make ends meet.")
upsertQuestLoc("zhCN",1005345,"补给短缺：粗制磨刀石","收集8块粗制磨刀石。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要5块粗制磨刀石才能渡过难关。")
pfCoA.imported[1005345]=true; pfCoA.friendText[1005345]=true
upsertQuestLoc("enUS",1005348,"Short on Supplies: Rough Bronze Cuirass","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 2 Rough Bronze Cuirasss in order to make ends meet.")
upsertQuestLoc("zhCN",1005348,"补给短缺：劣质青铜胸甲","收集2件劣质青铜胸甲。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要2件劣质青铜胸甲才能渡过难关。")
pfCoA.imported[1005348]=true; pfCoA.friendText[1005348]=true
upsertQuestLoc("enUS",1005352,"Short on Supplies: Copper Axe","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 2 Copper Axes in order to make ends meet.")
upsertQuestLoc("zhCN",1005352,"补给短缺：铜斧","收集2把铜斧。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要2把铜斧才能渡过难关。")
pfCoA.imported[1005352]=true; pfCoA.friendText[1005352]=true
upsertQuestLoc("enUS",1005359,"Short on Supplies: Heavy Copper Broadsword","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 2 Heavy Copper Broadswords in order to make ends meet.")
upsertQuestLoc("zhCN",1005359,"补给短缺：铜质重剑","收集1把铜质重剑。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要2把铜质重剑才能渡过难关。")
pfCoA.imported[1005359]=true; pfCoA.friendText[1005359]=true
upsertQuestLoc("enUS",1005418,"Short on Supplies: Copper Modulator","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 4 Copper Modulators in order to make ends meet.")
upsertQuestLoc("zhCN",1005418,"补给短缺：铜质调节器","收集4个铜质调节器。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要4个铜质调节器才能渡过难关。")
pfCoA.imported[1005418]=true; pfCoA.friendText[1005418]=true
upsertQuestLoc("enUS",1005423,"Short on Supplies: Flying Tiger Goggles","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 3 Flying Tiger Goggless in order to make ends meet.")
upsertQuestLoc("zhCN",1005423,"补给短缺：飞虎护目镜","收集3副飞虎护目镜。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要3副飞虎护目镜才能渡过难关。")
pfCoA.imported[1005423]=true; pfCoA.friendText[1005423]=true
upsertQuestLoc("enUS",1005425,"Short on Supplies: Large Copper Bomb","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 8 Large Copper Bombs in order to make ends meet.")
upsertQuestLoc("zhCN",1005425,"补给短缺：大型铜壳炸弹","收集8枚大型铜壳炸弹。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要8枚大型铜壳炸弹才能渡过难关。")
pfCoA.imported[1005425]=true; pfCoA.friendText[1005425]=true
upsertQuestLoc("enUS",1005435,"Short on Supplies: Explosive Sheep","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 4 Explosive Sheeps in order to make ends meet.")
upsertQuestLoc("zhCN",1005435,"补给短缺：自爆绵羊","收集2只自爆绵羊。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要4只自爆绵羊才能渡过难关。")
pfCoA.imported[1005435]=true; pfCoA.friendText[1005435]=true
upsertQuestLoc("enUS",1005443,"Short on Supplies: Silver Contact","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 40 Silver Contacts in order to make ends meet.")
upsertQuestLoc("zhCN",1005443,"补给短缺：银触媒","收集40个银触媒。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要40个银触媒才能渡过难关。")
pfCoA.imported[1005443]=true; pfCoA.friendText[1005443]=true
upsertQuestLoc("enUS",1005457,"Short on Supplies: Mithril Blunderbuss","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 2 Mithril Blunderbusss in order to make ends meet.")
upsertQuestLoc("zhCN",1005457,"补给短缺：秘银火枪","收集2把秘银火枪。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要2把秘银火枪才能渡过难关。")
pfCoA.imported[1005457]=true; pfCoA.friendText[1005457]=true
upsertQuestLoc("enUS",1005549,"Short on Supplies: Linen Boots","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 4 Linen Bootss in order to make ends meet.")
upsertQuestLoc("zhCN",1005549,"补给短缺：亚麻靴","收集4双亚麻靴。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要4双亚麻靴才能渡过难关。")
pfCoA.imported[1005549]=true; pfCoA.friendText[1005549]=true
upsertQuestLoc("enUS",1005552,"Short on Supplies: Blue Linen Shirt","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 3 Blue Linen Shirts in order to make ends meet.")
upsertQuestLoc("zhCN",1005552,"补给短缺：蓝色亚麻衬衣","收集3件蓝色亚麻衬衣。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要3件蓝色亚麻衬衣才能渡过难关。")
pfCoA.imported[1005552]=true; pfCoA.friendText[1005552]=true
upsertQuestLoc("enUS",1005585,"Short on Supplies: White Woolen Dress","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 4 White Woolen Dresss in order to make ends meet.")
upsertQuestLoc("zhCN",1005585,"补给短缺：白色毛绒裙","收集4件白色毛绒裙。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要4件白色毛绒裙才能渡过难关。")
pfCoA.imported[1005585]=true; pfCoA.friendText[1005585]=true
upsertQuestLoc("enUS",1005624,"Short on Supplies: Ghostweave Belt","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 5 Ghostweave Belts in order to make ends meet.")
upsertQuestLoc("zhCN",1005624,"补给短缺：鬼纹腰带","收集5条鬼纹腰带。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要5条鬼纹腰带才能渡过难关。")
pfCoA.imported[1005624]=true; pfCoA.friendText[1005624]=true
upsertQuestLoc("enUS",1005646,"Making Ends Meat: Coyote Steak","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 10 Coyote Steaks in order to make ends meet.")
upsertQuestLoc("zhCN",1005646,"以肉谋生：山狗肉排","收集10份山狗肉排。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要10份山狗肉排才能渡过难关。")
pfCoA.imported[1005646]=true; pfCoA.friendText[1005646]=true
upsertQuestLoc("enUS",1005649,"Making Ends Meat: Boiled Clams","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 10 Boiled Clams in order to make ends meet.")
upsertQuestLoc("zhCN",1005649,"以肉谋生：水煮蚌肉","收集10份水煮蚌肉。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要10份水煮蚌肉才能渡过难关。")
pfCoA.imported[1005649]=true; pfCoA.friendText[1005649]=true
upsertQuestLoc("enUS",1005650,"Making Ends Meat: Goblin Deviled Clams","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 10 Goblin Deviled Clams in order to make ends meet.")
upsertQuestLoc("zhCN",1005650,"以肉谋生：地精芥末蘸蚌肉","收集10份地精芥末蘸蚌肉。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要10份地精芥末蘸蚌肉才能渡过难关。")
pfCoA.imported[1005650]=true; pfCoA.friendText[1005650]=true
upsertQuestLoc("enUS",1005653,"Wrapping Things Up: Wool Bandage","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 20 Wool Bandages in order to make ends meet.")
upsertQuestLoc("zhCN",1005653,"收尾工作：绒线绷带","收集40卷绒线绷带。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要20卷绒线绷带才能渡过难关。")
pfCoA.imported[1005653]=true; pfCoA.friendText[1005653]=true
upsertQuestLoc("enUS",1005654,"Wrapping Things Up: Heavy Wool Bandage","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 20 Heavy Wool Bandages in order to make ends meet.")
upsertQuestLoc("zhCN",1005654,"收尾工作：厚绒线绷带","收集20卷厚绒线绷带。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要20卷厚绒线绷带才能渡过难关。")
pfCoA.imported[1005654]=true; pfCoA.friendText[1005654]=true
upsertQuestLoc("enUS",1005655,"Wrapping Things Up: Silk Bandage","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 20 Silk Bandages in order to make ends meet.")
upsertQuestLoc("zhCN",1005655,"收尾工作：丝质绷带","收集30卷丝质绷带。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要20卷丝质绷带才能渡过难关。")
pfCoA.imported[1005655]=true; pfCoA.friendText[1005655]=true
upsertQuestLoc("enUS",1005657,"Wrapping Things Up: Anti-Venom","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 10 Anti-Venoms in order to make ends meet.")
upsertQuestLoc("zhCN",1005657,"收尾工作：抗毒药剂","收集10瓶抗毒药剂。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要10瓶抗毒药剂才能渡过难关。")
pfCoA.imported[1005657]=true; pfCoA.friendText[1005657]=true
upsertQuestLoc("enUS",1005661,"Wrapping Things Up: Heavy Runecloth Bandage","","Greetings Hero!$BWe recently found ourselves in the middle of a supply shortage and were hoping an artisan of your caliber might be able to pull us out of this rut. We need 10 Heavy Runecloth Bandages in order to make ends meet.")
upsertQuestLoc("zhCN",1005661,"收尾工作：厚符文布绷带","收集20卷厚符文布绷带。","你好，英雄！$B我们近来陷入了补给短缺的困境，希望能有一位像你这样技艺精湛的工匠拉我们一把。我们需要10卷厚符文布绷带才能渡过难关。")
pfCoA.imported[1005661]=true; pfCoA.friendText[1005661]=true
upsertQuestLoc("enUS",1005674,"A True Artisan: Felcloth Attire","","A true artisan is one who can create mythical wonders.$B$BWe need your help. Only a true artisan like yourself could pull us out of this detrimental situation.$B$BCollect 2 felcloth armor sets and deliver them back to the callboard for a nifty reward, this will cover all of your troubles.")
upsertQuestLoc("zhCN",1005674,"真正的工匠：恶魔布服饰","收集1件恶魔布袍。","真正的工匠能够创造出神话般的奇迹。$B$B我们需要你的帮助。唯有像你这样的真正工匠，才能带领我们走出眼前的困境。$B$B收集2套恶魔布护甲并将其交回布告板，即可获得丰厚的报酬，足以弥补你的一切辛劳。")
pfCoA.imported[1005674]=true; pfCoA.friendText[1005674]=true
upsertQuestLoc("enUS",1005689,"True Artisan: A Bunch of Bars","","A true artisan is one who can create mythical wonders.$B$BWe need your help. Only a true artisan like yourself could pull us out of this detrimental situation.$B$BCollect 20 Fel Iron Bars and 20 Adamantite Bars, then deliver it to the callboard for a nifty reward, this will cover all of your troubles.")
upsertQuestLoc("zhCN",1005689,"真正的工匠：成堆的金属锭","收集20块魔铁锭。","真正的工匠能够创造出神话般的奇迹。$B$B我们需要你的帮助。唯有像你这样的真正工匠，才能带领我们走出眼前的困境。$B$B收集20块魔铁锭和20块精金锭，并将其交回布告板，即可获得丰厚的报酬，足以弥补你的一切辛劳。")
pfCoA.imported[1005689]=true; pfCoA.friendText[1005689]=true
upsertQuestLoc("enUS",1007597,"Natural Blend: Elixir of Major Strength","","Seems we are out of herbs for our latest blend...$B$BWe need your help heroes. It may be menial work, but we ran out of herbs for our latest blend! We make all natural herb blends with absolutely no added flavors! However, our latest herb blend seems to be selling out fast, and we are running out of supplies to make more of it! Do you think you could do us a favor?$B$BCollect 4 Elixir of Major Strength. Naturally, you will be handsomely rewarded for your assistance, hero.")
upsertQuestLoc("zhCN",1007597,"自然调配：特效力量药剂","收集4瓶特效力量药剂。","看来我们调配最新配方所需的草药用光了……$B$B我们需要你的帮助，英雄。这或许只是些琐碎的杂活，但我们用来制作最新配方的草药耗尽了！我们只做纯天然草药配方，绝不添加任何调味剂！然而，我们最新的草药配方卖得太火了，继续调配所需的存货已经见底！你能帮我们个忙吗？$B$B收集4瓶特效力量药剂。当然，作为对你援助的回报，我们会给予你丰厚的奖赏，英雄。")
pfCoA.imported[1007597]=true; pfCoA.friendText[1007597]=true
upsertQuestLoc("enUS",9296,"reuse","Deliver the Dim Necrotic Stone to SOMEONE.","This stone radiates a dark energy. You should deliver it to SOMEONE.")
upsertQuestLoc("zhCN",9296,"暗淡的死灵石","将暗淡的死灵石交给指定人物。","这块石头散发着黑暗的能量。你应该将它交给指定人物。")
pfCoA.imported[9296]=true; pfCoA.friendText[9296]=true
upsertQuestLoc("enUS",9297,"reuse","Deliver the Dim Necrotic Stone to SOMEONE.","This stone radiates a dark energy. You should deliver it to SOMEONE.")
upsertQuestLoc("zhCN",9297,"暗淡的死灵石","将暗淡的死灵石交给指定人物。","这块石头散发着黑暗的能量。你应该将它交给指定人物。")
pfCoA.imported[9297]=true; pfCoA.friendText[9297]=true
upsertQuestLoc("enUS",9298,"reuse","Deliver the Dim Necrotic Stone to SOMEONE.","This stone radiates a dark energy. You should deliver it to SOMEONE.")
upsertQuestLoc("zhCN",9298,"暗淡的死灵石","将暗淡的死灵石交给指定人物。","这块石头散发着黑暗的能量。你应该将它交给指定人物。")
pfCoA.imported[9298]=true; pfCoA.friendText[9298]=true
upsertQuestLoc("enUS",53016,"Spirit Fetish","Seek out Shadow-Walker Voss in Deathknell.","I was asked to bring this to your attention, young one. It appears to be an ancient scroll decorated with bones and dark fetishes, humming with the power of restless spirits. The witch doctor's art bridges life and death through ancient rituals, and it seems to be from Shadow-Walker Voss, who practices these mystical arts in Deathknell. I wouldn't hesitate to read it before you continue your duties here.")
upsertQuestLoc("zhCN",53016,"灵魂护符","在丧钟镇寻找暗影行者沃斯。","年轻人，有人托我将这件东西转交给你。它看起来像是一卷装饰着骸骨与黑暗护符的古老卷轴，正隐隐回荡着躁动灵魂的力量。巫医的秘术通过古老的仪式沟通生与死，而这卷轴似乎正出自暗影行者沃斯之手——他就在丧钟镇研习这些神秘技艺。在继续履行此地的职责前，我建议你立刻读一读它。")
pfCoA.imported[53016]=true; pfCoA.friendText[53016]=true
upsertQuestLoc("enUS",81000,"Path to Ascension: Interesting Ethereals","Speak to the Ethereals inside the Auction House.","Interested Ethereals have taken up residence inside the Auction House offering fantastical goods and useful services.  Ameer Greatluck is an expert at finding all things lost and returning them to you.  Marazz is a master of appearances and transmogfication. Tranforming everything from your boots to your fireball.  Tiraxis runs the Ethereal Bazaar, offering exclusive cosmetic items with limited stock and Temporal Contracts.  Speak to each Ethereal and explore their goods and services.")
upsertQuestLoc("zhCN",81000,"飞升之路：奇异的虚灵","与拍卖行内的虚灵们交谈。","几位饶有兴致的虚灵已入驻拍卖行，提供奇异的商品与实用的服务。$B$B阿米尔·大运擅长寻回一切遗失之物并物归原主。$B$B马拉兹是外观与幻化大师，能将从靴子到火球术的一切事物改换形态。$B$B提拉克斯掌管着虚灵集市，提供限量版专属外观物品与时空契约。$B$B与每位虚灵交谈，了解他们提供的商品与服务吧。")
pfCoA.imported[81000]=true; pfCoA.friendText[81000]=true
upsertQuestLoc("enUS",149176,"Path to Ascension: Mythic+ Vendor","Talk to Edrim Skysong in Shattrath","Edrim Skysong is keenly interested in your Mythic Adventures, and can aid you in many ways. He'll offer you gear, help you upgrade existing equipment, and recycle unwanted mythic items for additional Mythic Coins,")
upsertQuestLoc("zhCN",149176,"飞升之路：史诗钥石商人","与沙塔斯城的埃德里姆·天歌交谈。","埃德里姆·天歌对你的史诗冒险饶有兴趣，并能在诸多方面助你一臂之力。他不仅提供装备、帮你升级现有装备，还能回收多余的史诗物品以换取额外的史诗硬币。")
pfCoA.imported[149176]=true; pfCoA.friendText[149176]=true
upsertQuestLoc("enUS",149179,"Path to Ascension: The Dark Portal","Make your way to the Blasted Lands.","Your time to confront the Burning Legion has come. Take the Portal to the Blasted Lands, located atop the Mage Tower in the Mage District of Stormwind.")
upsertQuestLoc("zhCN",149179,"飞升之路：黑暗之门","前往诅咒之地。","直面燃烧军团的时刻已经到来。通过位于暴风城法师区巫师圣殿顶层的传送门前往诅咒之地吧。")
pfCoA.imported[149179]=true; pfCoA.friendText[149179]=true
upsertQuestLoc("enUS",149180,"Path to Ascension: Into Outland","Make your way to the Blasted Lands.","Your time to confront the Burning Legion has come. Take the Portal in Orgrimmar to the Blasted Lands, located in The Valley of spirits.")
upsertQuestLoc("zhCN",149180,"飞升之路：踏入外域","前往诅咒之地。","直面燃烧军团的时刻已经到来。通过位于奥格瑞玛精神谷的传送门前往诅咒之地吧。")
pfCoA.imported[149180]=true; pfCoA.friendText[149180]=true
upsertQuestLoc("enUS",149181,"Path to Ascension: Trials & Challenges","Visit with Stony Tark, Keeper of Trials.","Stony Tark stands as the unwavering sentinel at the threshold of greatness, the Keeper of Trials and Master of Ceremonies. Trials are customizable gamemodes that profoundly change the difficulty of your experience and offer a variety of vanity and cosmetic rewards.")
upsertQuestLoc("zhCN",149181,"飞升之路：试炼与挑战","拜访试炼守护者石肤塔克。","石肤塔克作为试炼守护者兼司仪大师，如磐石般伫立在通往伟大的门槛之前。试炼是可自定义的挑战模式，会彻底改变你的冒险难度，并提供丰富多样的珍奇与外观奖励。")
pfCoA.imported[149181]=true; pfCoA.friendText[149181]=true
upsertQuestLoc("enUS",149182,"Path to Ascension: Trials & Challenges","Visit with Stony Tark, Keeper of Trials.","Stony Tark stands as the unwavering sentinel at the threshold of greatness, the Keeper of Trials and Master of Ceremonies. Trials are customizable gamemodes that profoundly change the difficulty of your experience and offer a variety of vanity and cosmetic rewards.")
upsertQuestLoc("zhCN",149182,"飞升之路：试炼与挑战","拜访试炼守护者石肤塔克。","石肤塔克作为试炼守护者兼司仪大师，如磐石般伫立在通往伟大的门槛之前。试炼是可自定义的挑战模式，会彻底改变你的冒险难度，并提供丰富多样的珍奇与外观奖励。")
pfCoA.imported[149182]=true; pfCoA.friendText[149182]=true
upsertQuestLoc("enUS",149183,"Path to Ascension: Take to the skys!","Speak with Olrokk, the Flight Instructor, in Shadowmoon Valley.","You've proven your strength on the ground, but the skies of Outland await. If you wish to soar above its shattered lands, you’ll need the proper training—and a flying mount. Seek out the expert flying trainer in Shadowmoon Valley. They'll guide you on the path to taking flight.")
upsertQuestLoc("zhCN",149183,"飞升之路：翱翔天际！","与影月谷的飞行训练师欧尔洛克交谈。","你已在大地上证明了自己的实力，但外域的天空正等待着你。若想在这片破碎的大陆上空自由翱翔，你需要接受相应的骑术训练，并拥有一匹飞行坐骑。前往影月谷寻找专家级飞行训练师，他们将指引你踏上御风飞翔之路。")
pfCoA.imported[149183]=true; pfCoA.friendText[149183]=true
upsertQuestLoc("enUS",149184,"Path to Ascension: Take to the skys!","Speak with IIsa Thunderbrew, the Flight Instructor, in Shadowmoon Valley.","You've proven your strength on the ground, but the skies of Outland await. If you wish to soar above its shattered lands, you’ll need the proper training—and a flying mount. Seek out the expert flying trainer in Shadowmoon Valley. They'll guide you on the path to taking flight.")
upsertQuestLoc("zhCN",149184,"飞升之路：翱翔天际！","与影月谷的飞行训练师伊尔萨·雷酒交谈。","你已在大地上证明了自己的实力，但外域的天空正等待着你。若想在这片破碎的大陆上空自由翱翔，你需要接受相应的骑术训练，并拥有一匹飞行坐骑。前往影月谷寻找专家级飞行训练师，他们将指引你踏上御风飞翔之路。")
pfCoA.imported[149184]=true; pfCoA.friendText[149184]=true
upsertQuestLoc("enUS",149185,"Path to Ascension: Mystic Enchantment Quality","Add 1 enchant of each quality to your collection.","Mystic Enchants are separated by quality; Rare, Epic, Legendary, and Artifact. These enchants will enhance spells, change abilities, or improve stats in different ways depending on their quality.")
upsertQuestLoc("zhCN",149185,"飞升之路：秘法附魔品质","将每种品质的秘法附魔各添加1个至你的收藏。","秘法附魔按品质分为精良、史诗、传说和神器。这些附魔会根据品质的不同，以多种方式强化法术、改变技能机制或提升属性。")
pfCoA.imported[149185]=true; pfCoA.friendText[149185]=true
upsertQuestLoc("enUS",149186,"Path to Ascension: Fully Loaded","Fill every open Mystic Enchant slot in the Active Enchants UI.","Mystic Enchants are your key to maximizing the potential of your character. You will therefor want to make certain that you've applied all of the enchants that you can from your collection to your active enchants. You can activates a total of 11 Mystic Enchants in a single specialization; 6 Rare, 3 Epic, 1 Legendary, and 1 Artifact.")
upsertQuestLoc("zhCN",149186,"飞升之路：全副武装","在已激活附魔界面中填满所有可用的秘法附魔槽位。","秘法附魔是最大限度发掘角色潜力的关键。因此，你应当确保从收藏中将所有可用的附魔都应用到已激活附魔槽位中。单个专精下总共可激活11个秘法附魔：6个精良、3个史诗、1个传说和1个神器。")
pfCoA.imported[149186]=true; pfCoA.friendText[149186]=true
upsertQuestLoc("enUS",149187,"Path to Ascension: Activating Mystic Scrolls","- Obtain a Mystic Enchanting Scroll by defeating enemies or trading other players.  - Interact with a Mystic Enchanting Altar found in your Capital City or in the World and select Enchant Scrolls tab.  - Activate a Mystic Scroll and apply it to an Active Enchant slot.","Mystic Enchanting Scrolls can be obtained by defeating enemies, found hidden throughout the world, or by trading other players.    Once obtained, visit a Mystic Enchanting Altar to apply a Mystic Scroll to gain its powers! Mystic Enchanting Altars can often be found summoned in Capital Cities, or you can venture into the world to visit one. Their locations are marked on the world map.    Mystic Enchants are key to unlocking your power as a Hero. Find Mystic Enchants that empower your spells or unlock whole new archetypes to increase your power.")
upsertQuestLoc("zhCN",149187,"飞升之路：激活秘法卷轴","- 通过击败敌人或与其他玩家交易获得一张秘法附魔卷轴。$B- 与主城或野外找到的秘法附魔祭坛互动，并选择“附魔卷轴”标签页。$B- 激活一张秘法卷轴并将其应用到一个已激活附魔槽位中。","秘法附魔卷轴可通过击败敌人、在世界各地探索发现或与其他玩家交易获得。$B$B获得卷轴后，前往秘法附魔祭坛应用秘法卷轴即可获取其力量！主城中经常可以看到玩家召唤出的秘法附魔祭坛，你也可以亲自前往野外寻找，它们的位置均已标注在世界地图上。$B$B秘法附魔是释放你作为英雄潜能的关键。寻找能够强化你的法术或解锁全新流派的秘法附魔，不断提升自身实力吧。")
pfCoA.imported[149187]=true; pfCoA.friendText[149187]=true
upsertQuestLoc("enUS",149188,"Path to Ascension: Reforging and Mystic Extracts","- Obtain an Untarnished Mystic Scroll from the Enchant Scrolls tab of the Mystic Altar.  - Reforge your Mystic Scroll to obtain new Mystic Enchants. You can continue reforging any Mystic Scroll until you find an Enchant you want to keep.  - Reforging Mystic Scrolls grants you progress towards a Mystic Extract.  - Reforge 5 times. Continue Reforging until you earn a Mystic Extract.","Visit an Altar and select the Enchant Scrolls tab, then Obtain an Untarnished Mystic Scroll.  Clicking Reforge on a Mystic Scroll will roll a new Mystic Enchant on the scroll and overwrite any existing enchant on the scroll. Reforging consumes Mystic Runes, or gold if you are out of Mystic Runes!  Each time you Reforge you earn experience towards your Mystic Enchanting level. Each level earned grants you a Mystic Extract which can be used to permanently apply Mystic Enchants to your Enchant Collection. This collection is shared across all characters on the realm!  Mystic Enchanting Altars can often be found summoned in Capital Cities, or you can venture into the world to visit one. Their locations are marked on the world map.")
upsertQuestLoc("zhCN",149188,"飞升之路：重铸与秘法精华","- 在秘法祭坛的“附魔卷轴”标签页中获取一张无瑕秘法卷轴。$B- 重铸你的秘法卷轴以获得新的秘法附魔。你可以反复重铸任意秘法卷轴，直到出现你想要保留的附魔。$B- 重铸秘法卷轴会积累获取秘法精华的进度。$B- 重铸5次，并继续重铸直至获得1份秘法精华。","前往秘法祭坛并选择“附魔卷轴”标签页，然后获取一张无瑕秘法卷轴。$B$B点击秘法卷轴上的“重铸”即可为该卷轴随机生成新的秘法附魔，并覆盖卷轴上原有的附魔。重铸会消耗秘法符文；若秘法符文不足，则会改为消耗金币！$B$B每次重铸都会为你积累秘法附魔等级的经验值。每升一级都会奖励你1份秘法精华，用于将秘法附魔永久收录至附魔收藏中。该收藏在同一服务器下的所有角色间共享！$B$B主城中经常可以看到召唤出的秘法附魔祭坛，你也可以亲自前往野外寻找，它们的位置均已标注在世界地图上。")
pfCoA.imported[149188]=true; pfCoA.friendText[149188]=true
upsertQuestLoc("enUS",149189,"Path to Ascension: Mystic Enchant Collection","Select a Mystic Scroll from the Scrolls tab in the Mystic Altar, then hit Save to Collection.","Saving a Mystic Enchant to your collection permanently unlocks it for all characters on this realm, allowing you to apply that enchant from an Altar whenever you want without needing a scroll!  Adding Enchants to your collection destroys the scrolls and consumes a Mystic Extract. There is no limit to how many Mystic Extracts you can acquire, so be sure to save your favorite Mystic Enchants and ones critical to your build.  Select a Mystic Scroll from the Scrolls tab in the Mystic Altar, then hit Save to Collection.")
upsertQuestLoc("zhCN",149189,"飞升之路：秘法附魔收藏","在秘法祭坛的“卷轴”标签页中选择一张秘法卷轴，然后点击“保存至收藏”。","将秘法附魔保存至收藏后，即可为本服务器的所有角色永久解锁该附魔，让你随时能在祭坛直接应用而无需再次消耗卷轴！$B$B将附魔加入收藏会摧毁对应卷轴并消耗1份秘法精华。你能获取的秘法精华数量没有上限，因此请务必保存你最喜爱以及对构筑至关重要的秘法附魔。$B$B在秘法祭坛的“卷轴”标签页中选择一张秘法卷轴，然后点击“保存至收藏”。")
pfCoA.imported[149189]=true; pfCoA.friendText[149189]=true
upsertQuestLoc("enUS",189190,"Path to Ascension: Using Your Mystic Enchant Collection","Visit an Altar and apply a Mystic Enchant from your Enchant Collection to an Active Enchant slot.","Open the Enchant Collection tab from a Mystic Altar, select an Enchant from your Enchant Collections and apply it to an Active Enchant slot, then select Save Changes to activate your Mystic Enchant.  Activating Enchants from your collection requires Mystic Orbs, which can be earned from Daily Quests on the Call Board, Dungeons and Raids, Battlegrounds or defeating enemies in the world!  1 Legendary Enchant can be applied to the large center slot in the Altar.  3 Epic Enchants can be applied in the medium slots in the inner ring.  You can apply as many Rare and Uncommon Enchants in the remaining slots as you'd like. Many of these Enchants can stack up to 3 times. Mousing over the Enchant in the collection reveals its max stack size.")
upsertQuestLoc("zhCN",189190,"飞升之路：使用秘法附魔收藏","前往秘法祭坛，从你的附魔收藏中将一个秘法附魔应用到已激活附魔槽位。","在秘法祭坛中打开“附魔收藏”标签页，从你的收藏中选择一个附魔并应用到已激活附魔槽位，然后点击“保存更改”即可激活你的秘法附魔。$B$B从收藏中激活附魔需要消耗秘法宝珠，你可以通过召唤布告板的日常任务、地下城与团队副本、战场或在野外击败敌人来获取秘法宝珠！$B$B祭坛中央的大槽位可应用1个传说附魔。$B$B内环的中等槽位可应用3个史诗附魔。$B$B其余槽位可自由应用精良与优秀附魔，其中许多附魔最多可叠加3层。将鼠标悬停在收藏中的附魔上即可查看其最大叠加层数。")
pfCoA.imported[189190]=true; pfCoA.friendText[189190]=true
upsertQuestLoc("enUS",200011,"The Ranger's Path","Find Clarisse's falcon in the surrounding area.","Being a Ranger is more than just picking up a bow, or fighting from the cover of the trees, <name>.  Being a Ranger, at its core, means that you have a profound connection to the wilds. You are its protector.  I sent my falcon, Felo, to scout the surrounding areas, but he has not returned.   Please, find him and direct him to return back to me.")
upsertQuestLoc("zhCN",200011,"游侠之路","在附近区域寻找克拉丽丝的猎鹰。","成为一名游侠，绝不仅仅是拿起弓箭或在林荫掩护下战斗那么简单，$N。$B$B游侠的真谛在于与荒野建立深厚的羁绊，并成为它的守护者。$B$B我派我的猎鹰费洛去侦察周边区域，但它至今未归。$B$B请帮我找到它，并指引它平安回到我身边。")
pfCoA.imported[200011]=true; pfCoA.friendText[200011]=true
upsertQuestLoc("enUS",200012,"A Surprise Attack!","Slay the suspicious creature.","Something is rustling in the nearby bushes.  You're under attack!")
upsertQuestLoc("zhCN",200012,"突如其来的袭击！","击杀可疑的生物。","附近的灌木丛中传来了沙沙声。$B$B你遭到了袭击！")
pfCoA.imported[200012]=true; pfCoA.friendText[200012]=true
upsertQuestLoc("enUS",200013,"Falcons Are Friends","Use the Red Vial on the falcon.","You find a note attached to the falcon that reads:  <If you are reading this, you have found my friend. Attached to this note is a small red vial. Give it to him if he is injured, and he will know what to do next.>")
upsertQuestLoc("zhCN",200013,"猎鹰是朋友","对猎鹰使用红色药瓶。","你在猎鹰身上发现了一张附带的便条，上面写着：$B$B<如果你看到了这张便条，说明你已经找到了我的朋友。随便条附有一个小红色药瓶。如果它受了伤，就把药喂给它，它会知道接下来该怎么做。>")
pfCoA.imported[200013]=true; pfCoA.friendText[200013]=true
upsertQuestLoc("enUS",200019,"Blood Is Power","Collect the Tome of Blood from the suspicious Blood Elf.","Ahh, <class>. Your day has finally come.  Blood. Something you should be well acquainted with at this point, in some way or another. Blood is life. But blood, as you will soon learn, is also power.  I want you to imagine what you can be capable of in a world in which you can control the very life essence of another beings body. To simply crush their insides with the flick of a wrist...  Intoxicating.  In due time, you will learn more. For now, I require your assistance in pursuing my own studies and through this I will also be able to help you learn.   Nearby is a tome, that of which is possessed by a suspicious Blood Elf rummaging in the abandoned houses nearby, and one of which I require for my studies. Collect it for me.")
upsertQuestLoc("zhCN",200019,"鲜血即力量","从可疑的血精灵身上收集鲜血之书。","啊，$C。属于你的日子终于到来了。$B$B鲜血。到了现在，你无论如何都应当对它颇为熟悉了。鲜血即是生命。但你很快就会领悟，鲜血同样也是力量。$B$B想象一下，在这个世界里，你能随心掌控另一个生灵体内的生命精粹，仅需轻轻一挥手腕便能碾碎他们的五脏六腑……你会拥有何等伟力。$B$B真是令人陶醉。$B$B假以时日，你会学到更多。眼下，我需要你协助推进我的研究，借此我也能更好地指点你。$B$B附近有一本我研究急需的典籍，正落在一个在周围废弃房屋里翻找的可疑血精灵手中。去把它为我带回来吧。")
pfCoA.imported[200019]=true; pfCoA.friendText[200019]=true
upsertQuestLoc("enUS",200023,"Coming into Demonhood","Retrieve the skull of Pax.","And so it begins.  Greetings, <name>. I can already tell that you have begun to feel the residual fel power that burns within your veins. I envy you, there was once a time where I was not so used to it as I am now.  You are Felsworn, and as such, you are at the border of mortality and the likes of demons. However, unlike some, you and I will not fall to the traps of power that fel magic provides, and that so many other practitioners fall too, often unbeknownstly. Perhaps you will even become powerful enough to take on a demonic form someday, but for now, your Fel Empowerment will do you wonders at bringing out your true potential.  Let me make myself clear, the Horde and Alliance are of no use to us, but they must believe we are their allies in order for our greater goals to become achievable. Do not forget this. When it all comes to a head, do not forget where your true allegiance lays.  And now, a test. A skull of a powerful demon known as Pax has been placed in the surrounding area. Find it for me.")
upsertQuestLoc("zhCN",200023,"步入恶魔之途","取回帕克斯的颅骨。","一切就此拉开序幕。$B$B你好，$N。我已能察觉到你血脉中开始燃烧的残余邪能之力。我真有些羡慕你——曾几何时，我也还不像如今这样习以为常。$B$B你是恶魔猎手，正立于凡人与恶魔之间的界限之上。不过，与某些蠢货不同，你我绝不会坠入邪能魔法设下的力量陷阱——太多施法者都在不知不觉中沦陷其中。或许有朝一日，你会强大到足以化身为恶魔形态，但眼下，你的邪能强化便足以极大激发你的真正潜能。$B$B我把话说清楚：部落与联盟对我们毫无价值，但为了实现我们更宏大的目标，必须让他们相信我们是盟友。切勿忘记这一点。当一切尘埃落定、风云突变之际，切莫忘记你真正效忠何方。$B$B现在，接受一项考验吧。一颗名为帕克斯的强大恶魔的颅骨就藏在附近区域。去替我找到它。")
pfCoA.imported[200023]=true; pfCoA.friendText[200023]=true
upsertQuestLoc("enUS",200024,"Poisoning the World","Splash the mysterious concoction on nearby citizens.","Welcome, <class>. Have you come to poison the well, so to speak?  I am always willing to teach new and aspiring masters of the venomous arts, but in return, I sometimes require a favor. This is fine, yes?  Look around you. There are citizens of every shade. But they are pure, which is good, they are untainted. Here I have a concoction that I have made. What it does, should not be of concern to you.  What I need is for you to splash it on three people in particular; first, Sunspeaker Talethia, second, Bailey Horrorhate, and third, Dornall Plagueweaver.  Return to me when you have done this and I will make it worth your time.")
upsertQuestLoc("zhCN",200024,"毒染世间","将神秘的混合药剂泼洒在附近的居民身上。","欢迎你，$C。可以说是来给井水下毒的吧？$B$B我一向乐于教导初出茅庐、志向远大的用毒高手，但作为回报，有时我也需要一点小小的帮忙。没问题吧？$B$B看看四周，这里聚集着形形色色的居民。可他们太纯净了——这很好，意味着尚未被污染。我这里有一瓶亲手调制的混合药剂。至于它有什么效果，你不必过问。$B$B我需要你把它泼在三个特定的人身上：第一个是日语者塔蕾希娅，第二个是贝利·惧憎，第三个是多纳尔·织疫者。$B$B办妥后回来找我，我定会给你丰厚的报酬。")
pfCoA.imported[200024]=true; pfCoA.friendText[200024]=true
upsertQuestLoc("enUS",200033,"Champion of Elune","Find the toppled statue and praise Elune.","Bal'a dash, malanore, <name>. I see Elune has not forgotten you, good, I could use one so blessed.  As Starcallers, we are champions of Elune, and as such, we must carry out her will - wherever it takes us, and whatever it must be.  But, when the land is embroiled with peace, one must learn to still pay respects to Elune, so that she will be there to guide us when the land is yet again filled with war and despair.  In the mountains to the north is a old statue dedicated to the time when Tyrande herself landed her forces upon the Eastern Kingdoms - a direct assault against the scourge itself, and aided my people.   Since the time that the statue was erected, it has fallen, and been forgotten. Yet it remains as a pilgrimage site for followers of Elune. Go there, meditate, and pay respects to the goddess, then return to me.")
upsertQuestLoc("zhCN",200033,"艾露恩的勇士","找到倾倒的雕像并赞颂艾露恩。","巴拉达什，玛兰诺，$N。看来艾露恩并未遗忘你，很好，我正需要这样深受赐福之人。$B$B作为唤星者，我们是艾露恩的勇士，无论她的意志将我们引向何方、赋予何种使命，我们都必须坚定践行。$B$B即便大地暂时沐浴在和平之中，我们也必须铭记向艾露恩致敬，唯有如此，当战火与绝望再度席卷世间时，她才会继续指引我们前行。$B$B在北方的群山之中，矗立着一座古老的雕像，用以纪念当年泰兰德亲自率军登陆东部王国、直击天灾军团并援助我族的往事。$B$B自建成以来，那座雕像早已倾倒并被世人遗忘，但它依然是艾露恩信徒朝圣的圣地。前往那里冥想，向女神献上敬意，然后再回来向我复命。")
pfCoA.imported[200033]=true; pfCoA.friendText[200033]=true
upsertQuestLoc("enUS",200035,"The Demon Inside","Kill the crazed Undead.","Aha, <name>, welcome, do you like your mortal visage? The time has come for us to unleash hell upon Azeroth, one step at a time.  As you well know, there are only so many of us, but our numbers will grow with time. I need not remind you, I assume, that the plight of the Horde is not your primary concern. They are but a tool, a shield, so that we may further our own goals.  At every step, at every moment, we must wreck havoc on this world, yet we must not give up our secret - that we are demons - and as such, I have a little task for you.  There is an individual who has been causing trouble in Deathknell. When he awoke, he simply ran amok causing havoc.  I have been tasked by my superiors here to deal with him. Normally, I'd be friends with someone like this, but we must give the illusion that we are on their side.  Kill him, we'll make up an excuse for how he died.")
upsertQuestLoc("zhCN",200035,"潜藏体内的恶魔","击杀发狂的亡灵。","啊哈，$N，欢迎。喜欢你这副凡人皮囊吗？一步步将地狱降临于艾泽拉斯的时刻已经到来。$B$B你很清楚，我们如今人数尚寡，但假以时日终将日益壮大。我想不必再提醒你，部落的困境并非你的头等大事。他们不过是一枚棋子、一面盾牌，只为助我们达成自己的目的。$B$B在每一步、每一刻，我们都要在这个世界播撒混乱，但绝不能暴露我们身为恶魔的秘密——正因如此，我有一件小差事要交给你。$B$B丧钟镇里有个家伙一直在惹是生非。他一苏醒过来便彻底失控，四处大肆破坏。$B$B这里的上级派我去处理掉他。换作平时，我倒挺乐意和这种家伙交个朋友，但我们必须营造出站在他们这一边的假象。$B$B杀了他，至于他的死因，我们随便编个借口就行。")
pfCoA.imported[200035]=true; pfCoA.friendText[200035]=true
upsertQuestLoc("enUS",200052,"Call of Death","Find and interact with the ritual circle.","Greetings, <class>. Glad you could join me in the graveyard today.  Beautiful day, isn't it?  It seems you've already been acquainted with undeath, I am impressed by your ability to raise the dead.   Perhaps you could be used to my benefit, which I'm sure you would not mind. I have a particularly powerful Undead that I wish to summon, but I dare not attempt it myself - I am far too important.  You, however, could learn quite a lot by succeeding here. And if you are to fail? I will simply raise you as my own.  Do not overthink it. Let me mark your map to the location of where my ritual must be had. You must collect specific items in order to complete the ritual.  Now, be gone.")
upsertQuestLoc("zhCN",200052,"死亡的呼唤","找到并与仪式法阵互动。","你好，$C。很高兴你今天能来墓地见我。$B$B今天天气不错，不是吗？$B$B看来你早已熟稔亡灵之道，你唤起死者的本领令我颇为赞赏。$B$B或许你可以为我所用，我想你应该不会介意吧。我想召唤一具极为强大的亡灵，但我自己可不敢贸然动手——我的身份实在太过尊贵。$B$B不过你若能办成此事，定能学到不少东西。要是失败了呢？那我顺手把你拉起来当我的仆从便是。$B$B别想太多。让我把举行仪式的地点标在你的地图上。你必须收集特定的材料才能完成这场仪式。$B$B现在，去吧。")
pfCoA.imported[200052]=true; pfCoA.friendText[200052]=true
upsertQuestLoc("enUS",200053,"Death Calls","Kill Ghouls and loot their bones, flesh, and skull.","In order to summon the Undead monstrosity, I must bring the following ingredients to the ritual circle.  - Bones - Fresh Flesh - Skull  The nearby Ghouls have just what is needed.")
upsertQuestLoc("zhCN",200053,"死神在召唤","击杀食尸鬼并拾取它们的骨头、新鲜血肉和颅骨。","为了召唤那只亡灵怪物，我必须将以下材料带到仪式法阵：$B$B- 骨头$B- 新鲜血肉$B- 颅骨$B$B附近的食尸鬼身上正好有所需的一切。")
pfCoA.imported[200053]=true; pfCoA.friendText[200053]=true
upsertQuestLoc("enUS",200054,"Call of the Dead","Kill the Undead Monstrocity.","<The materials dissipate into the ritual circle into a puff of smoke>  ...something seems off.  The summon has failed, inspect the ritual circle again. But be careful, it is unstable.")
upsertQuestLoc("zhCN",200054,"亡者之唤","击杀亡灵怪物。","<材料化作一缕青烟消散在仪式法阵中>$B$B……似乎有点不对劲。$B$B召唤失败了，再去检查一下仪式法阵吧。但千万小心，它已经变得极不稳定。")
pfCoA.imported[200054]=true; pfCoA.friendText[200054]=true
upsertQuestLoc("enUS",200057,"The Hunt Begins","Reveal the witch and kill her.","I can feel an evil presence.  You can feel it too, can't you? That is why you have come to me at the most opportune of times.  There is one here. A witch. Brooding with evil and malintent.  May the Light bless us for what we're about to do.  Here, take this torch. She's here and I've marked her location on your map. Use the torch on her to reveal her true self. Kill it. No mercy.  Return to me when it's been slain.  Damned witches.")
upsertQuestLoc("zhCN",200057,"狩猎开始","揭露女巫的真面目并击杀她。","我感受到了一股邪恶的气息。$B$B你也感觉到了，对吗？正因如此，你才会在最恰当的时机来到我面前。$B$B这里潜伏着一个家伙。一名女巫。浑身散发着邪恶与歹意。$B$B愿圣光保佑我们接下来要做的事。$B$B拿着这支火把。她就在这里，我已经在你的地图上标出了她的位置。对她使用火把，逼她现出原形。杀了她，绝不留情。$B$B将她伏诛之后再回来向我复命。$B$B该死的女巫。")
pfCoA.imported[200057]=true; pfCoA.friendText[200057]=true
upsertQuestLoc("enUS",200062,"Lost Pendant","Find the lost pendant.","Greetings, <class>. You have arrived at the perfect time.  I have lost a pendant of mine that is quite powerful. Lost may be the wrong word, but alas, we best not get lost in the semantics.  Well, I guess I owe it to you to at least explain what happened if you're going to help me. So here goes.  I was attempting to show the Scarlet Crusaders at the local camps that we can work together, as we both follow the light.  They did not take kindly to this and they ran me out of their camp...  In my haste, I dropped my pendant. Please, find it for me.")
upsertQuestLoc("zhCN",200062,"遗失的坠饰","找回遗失的坠饰。","你好，$C。你来得正是时候。$B$B我弄丢了一枚威力不凡的坠饰。说“弄丢”或许不太准确，算了，我们还是别咬文嚼字了。$B$B既然你要帮我，我想我至少该把事情的经过告诉你。是这样的。$B$B我原本试图向当地营地的血色十字军表明，既然我们都追随圣光，彼此完全可以携手合作。$B$B结果他们毫不领情，直接把我赶出了营地……$B$B慌忙逃离之际，我把坠饰弄掉了。请帮我把它找回来吧。")
pfCoA.imported[200062]=true; pfCoA.friendText[200062]=true
upsertQuestLoc("enUS",200069,"Ingenuity At It's Finest!","Collect 3 Scrap Metal.","Greetings, <name>. I've seen you mucking around and I have just the task for one of your intellectual level.  I am a Tinker. Let that be understood. You? I am unsure, but perhaps you can prove your tinker status to be today. I want to build a special type of gun for myself, and with your assistance, I can build you one as well.  There is some metal out there near the Scarlet camps, specifically in and around the tent of their leader, that could be used to create a gun for you and me. Collect me some and I'll go tinkerin' away!")
upsertQuestLoc("zhCN",200069,"巧夺天工！","收集3份金属废料。","你好，$N。我看你在这儿瞎忙活半天了，我手头正好有个适合你这等聪明脑袋的活儿。$B$B我是一名工匠，先把话说在前头。至于你嘛？我还不确定，但也许今天你就能证明自己够格当一名工匠。我想给自己造一把特制火枪，只要你肯帮忙，我也可以顺手给你造一把。$B$B血色营地附近散落着一些金属，尤其是他们首领的帐篷里外，正好能用来给你我造枪。去收集一些带给我，我就立刻开工鼓捣起来！")
pfCoA.imported[200069]=true; pfCoA.friendText[200069]=true
upsertQuestLoc("enUS",200075,"Going MAD!","Kill Dannal Stern.","You have arrived at the most opportune time, <name>.  I have heard the whispers of the great beyond. It tells me of a particularly dangerous individual to our cause. I need you to destroy them, swiftly.  If you do this I will reward you with a weapon fit for a follower of the Old Gods themselves.  The individual you're looking for lays inside the inn. They go by the name of \"Dannal Stern\". End him.")
upsertQuestLoc("zhCN",200075,"陷入疯狂！","击杀丹纳尔·斯特恩。","你来得正是时候，$N。$B$B我听到了来自虚空彼岸的低语。它向我揭示了一个对我们大业极为危险的人物。我需要你迅速将其铲除。$B$B若你能办成此事，我将赏赐你一件配得上上古之神信徒身份的武器。$B$B你要找的人就在旅店里，名叫“丹纳尔·斯特恩”。终结他。")
pfCoA.imported[200075]=true; pfCoA.friendText[200075]=true
upsertQuestLoc("enUS",200082,"A Quiet Life","Visit the hidden statue in the southern part of the Red Cloud Mesa.","Welcome to the order, <name>. I have awaited your arrival.  As Templars, we have ascended to the highest order of the holy faith, and as such we have quite a lot of responsibility on our shoulders.  Paladins and Priests work alongside us to maintain peace through the Holy Light in this world. Each of us, though different in our own subtle ways, hope to bring the light to Azeroth once more, despite it's perils.  Our path may be different, but some may argue that it is far more rigorous. To be a templar means to maintain extremely precise control of your emotions, your combat flow, and your mind.  In order to keep myself healthy, I enjoy meditating near a statue of a powerful Paladin that was secretly erected here after the third war, in his honor. Please, visit the area yourself. Tell me what you experience when you return.")
upsertQuestLoc("zhCN",200082,"平静的生活","拜访红云台地南部那座隐藏的雕像。","欢迎加入教团，$N。我一直在等待你的到来。$B$B作为圣殿骑士，我们已跻身神圣信仰的最高阶层，肩头自然也背负着沉重的责任。$B$B圣骑士与牧师与我们并肩作战，借圣光之力维护世间和平。尽管彼此之道各有细微不同，但我们都期盼着纵使前路凶险，也能让圣光再度照耀艾泽拉斯。$B$B我们的道路截然不同，甚至有人认为它远为严苛。身为圣殿骑士，意味着你必须对自己的情绪、战斗节奏与心智保持极其精准的掌控。$B$B为了保持身心清明，我常去一座雕像旁冥想——那是第三次战争结束后，人们为纪念一位强大的圣骑士而秘密立在此处的。请亲自去那里看看吧，回来后告诉我你的感悟。")
pfCoA.imported[200082]=true; pfCoA.friendText[200082]=true
upsertQuestLoc("enUS",200098,"Useful In Your Own Right","Assist Riley Jett with her tinkering shenanigans.","Greetings, <name>, I am glad to make your acquaintance and I have heard much about you before your arrival.  You have come to me to learn and as a <class> you have already shown yourself to be a dutiful student of the arcane. But there is so much more to the power that we call forth than just lightning and electricity.  In time, you will learn just how deep your potential lays. But for now... I do have a bit of a task for you.  There's an individual nearby known as \"Riley Jett\" and she always calls on my aid for her... tinkering shenanigans... She needs some lightning, <name>, but I am busy. Can you go and assist her?")
upsertQuestLoc("zhCN",200098,"各展所长","协助莱莉·杰特处理她那些奇奇怪怪的工匠活儿。","你好，$N，很高兴结识你，在你到来之前我便久闻你的大名。$B$B你前来向我求学，身为一名$C，你早已展现出作为奥术学徒的勤勉与专注。然而我们所唤起的力量，远不止雷霆与电流这么简单。$B$B假以时日，你会明白自己蕴藏的潜能有多么深厚。不过眼下……我正好有件小差事要托付给你。$B$B附近有个叫“莱莉·杰特”的家伙，她总是找我帮忙处理她那些……奇奇怪怪的工匠活儿……她需要一点闪电之力，$N，可我实在抽不开身。你能去帮帮她吗？")
pfCoA.imported[200098]=true; pfCoA.friendText[200098]=true
upsertQuestLoc("enUS",200099,"The Stolen Power Core","Kill Rattlecage Skeletons until one of them drops the power core.","Howdy, <name>! Glad your trainer got around to sendin' some help my way.  This is a very simple task, I just need some POWER! But unfortunately my power core has been stolen by one of the nearby Rattlecage Skeletons. Can you return it for me?")
upsertQuestLoc("zhCN",200099,"失窃的能量核心","击杀断骨骷髅，直到其中一只掉落能量核心。","嗨，$N！真高兴你的训练师总算派帮手过来了。$B$B这活儿很简单，我只是需要一点能量！可倒霉的是，我的能量核心被附近的一只断骨骷髅给偷走了。你能帮我把它夺回来吗？")
pfCoA.imported[200099]=true; pfCoA.friendText[200099]=true
upsertQuestLoc("enUS",200100,"A Job For A Stormcaller","Tell your trainer of your success.","I appreciate you retrieving this power core! You can return to your trainer now and let him know what you've done for me.")
upsertQuestLoc("zhCN",200100,"唤雷者的差事","向你的训练师汇报你已顺利完成任务。","真感谢你替我找回了这枚能量核心！现在你可以回去找你的训练师，把你为我办妥的事告诉他了。")
pfCoA.imported[200100]=true; pfCoA.friendText[200100]=true
upsertQuestLoc("enUS",200113,"Runes of Power","Figure out the riddle etched on the runestone.","Greetings, <name>. I'm glad you could finally join me, I have awaited your arrival.  Today, a simple lesson in problem solving for an aspiring Runemaster such as yourself. Perhaps you will succeed, perhaps you will not.  Here, I have a rune. Etched on the rune is a riddle. Figure the riddle out and return to me.   A hint? The best I can do is tell you that the answer to this riddle lays within the Inn. Not without.  I will know when you return if you have figured it out or not, do not worry. Succeed, and I will reward you.")
upsertQuestLoc("zhCN",200113,"力量符文","解开刻在符文石上的谜题。","你好，$N。很高兴你终于来了，我一直在等你。$B$B今天要给像你这样志向远大的符文大师上一堂简单的解谜课。你或许会成功，也或许会失败。$B$B来，我这里有一枚符文，上面刻着一道谜题。解开这道谜题，然后回来找我。$B$B想要提示？我最多只能告诉你，这道谜题的答案就在旅店之内，而非旅店之外。$B$B等你回来时，我自然会知道你是否解开了它，不必担心。只要成功，我便会嘉奖你。")
pfCoA.imported[200113]=true; pfCoA.friendText[200113]=true
upsertQuestLoc("enUS",200141,"Prioritizing Defense","Kill Scarlet Converts until you find a suitable weapon for Cadmus Emberblaze.","Ahhh, <class>. I knew help would arrive soon. I could use some protection today, or the means of protecting myself, perhaps?  I am a master of all things fire and flame. Alas, my prowess in melee combat is lacking. I would like to be able to defend myself if the situation demands it without simply incinerating my opponent alive.  Nearby there are members of the Scarlet Crusade. They have weapons that could be of great use to me. Can you collect one of the finer ones you see and bring it back to me?")
upsertQuestLoc("zhCN",200141,"防卫为先","击杀血色信徒，直到为卡德穆斯·烬焰找到一件趁手的武器。","啊，$C。我就知道援手很快就会赶来。我今天正需要一点保护——或者说，需要一件防身的家伙什？$B$B我精通一切火焰与烈焰之道，可惜近身搏斗的本领着实欠佳。我想在局势所需时能够自保，而不必动辄把对手活活烧成灰烬。$B$B附近有不少血色十字军的成员，他们手中的武器对我大有用处。你能挑一件趁手的好货带回来给我吗？")
pfCoA.imported[200141]=true; pfCoA.friendText[200141]=true
upsertQuestLoc("enUS",200142,"Helping A Friend","Return to your trainer with news of your success.","This sword... or dagger... is absolutely...  Perfect!  Thank you for this! I found a shield while adventuring in the local spider cave not too far from here. I gave it to your trainer.  I've already spoken to them and they know to give it to you. I'm sure it would be far more useful for you than it would be for me.")
upsertQuestLoc("zhCN",200142,"助友为乐","带着成功的消息回到你的训练师身边。","这把剑……或者说匕首……简直是……$B$B完美无瑕！$B$B真是太感谢你了！我之前在不远处的蜘蛛洞穴里冒险时捡到了一面盾牌，已经交给了你的训练师。$B$B我早已跟他们打过招呼，他们知道要把那面盾牌转交给你。我敢肯定，它落在你手里可比在我这儿有用得多。")
pfCoA.imported[200142]=true; pfCoA.friendText[200142]=true
upsertQuestLoc("enUS",200145,"The Way of the Pyromancer","Defeat Scorch and acquire his heart.","Even though my heart stopped beating years ago, the fire burns hot in my chest.  Do you feel it too, <name>?  There are those who feel it a bit too much, and allow it to consume them completely.   They allow it to burn so hot they lose control of their impulses and do things they regret.  A group of rogue Pyromancers burned so brightly they summoned an elemental from the domain of Ragnaros. They have bound it to a campfire in the hills, I task you with summoning and killing it.  Return to me with it's heart and I shall reward you with the control that they lacked.")
upsertQuestLoc("zhCN",200145,"炎术师之道","击败灼烧并取得他的心脏。","尽管我的心脏早在多年前便已停止跳动，但胸膛中的火焰依然炙热燃烧。$B$B你也能感受到吗，$N？$B$B有些人感受得太过强烈，任由火焰将自己彻底吞噬。$B$B他们放任怒火炽烈焚心，最终失去理智，铸成大错。$B$B一群叛逆的炎术师因火焰失控，竟从拉格纳罗斯的领域召唤出了一只元素生物。他们将其束缚在山丘的一处篝火旁，我命你前去将其唤出并消灭。$B$B带着它的心脏回来复命，我将赐予你他们所欠缺的掌控之力。")
pfCoA.imported[200145]=true; pfCoA.friendText[200145]=true
upsertQuestLoc("enUS",500007,"Their First Steps","Three young Thunderheads have become separated from the herd. Guide them safely back to the Sanctuary of the Plains.","The kodo have walked these lands longer than any of us. Their steps carved the Barrens into what it is. I have followed them since I was a child, learning the ways of the herd and the stories passed through their line.  But something is wrong. The calves are few, their cries missing from the wind. I have seen the herds shift, restless and incomplete.  To the south, in the Field of Giants, the earth has been stirred by creatures that do not belong. Silithid tunnels, sharp and wrong, burrow too close to the grazing grounds. I fear the young have been taken or scattered.  If you find any calves alive, guide them home. If any have fallen, ensure they are not taken deeper. Bring balance to the herds again. The Barrens will feel their absence until you do.")
upsertQuestLoc("zhCN",500007,"蹒跚初步","三只幼年雷角兽与兽群走散了。护送它们安全返回平原圣地。","科多兽在这片土地上漫步的岁月比我们任何人都要久远。它们的足迹塑造了如今的贫瘠之地。我自幼便追随着它们，学习兽群的习性与代代相传的故事。$B$B但如今情况不对。幼崽寥寥无几，风中也不再回荡它们的啼鸣。我看到兽群躁动不安、残缺不全。$B$B在南方的巨人旷野，不属于此地的生灵惊动了大地。尖锐而诡异的异种虫地道挖得离牧场太近了。我担心幼崽们已被掳走或惊散。$B$B若你找到幸存的幼崽，便引导它们回家；若有幼崽不幸倒下，也绝不能让它们被拖入更深的地底。让兽群重归平衡吧。在此之前，贫瘠之地将一直承受着它们的缺失。")
pfCoA.imported[500007]=true; pfCoA.friendText[500007]=true
upsertQuestLoc("enUS",580134,"Path to Ascension: Reforging and Mystic Extracts","- Obtain an Untarnished Mystic Scroll from the Enchant Scrolls tab of the Mystic Altar.  - Reforge your Mystic Scroll to obtain new Mystic Enchants. You can continue reforging any Mystic Scroll until you find an Enchant you want to keep.  - Reforging Mystic Scrolls grants you progress towards a Mystic Extract.  - Reforge 5 times. Continue Reforging until you earn a Mystic Extract.","Visit an Altar and select the Enchant Scrolls tab, then Obtain an Untarnished Mystic Scroll.  Clicking Reforge on a Mystic Scroll will roll a new Mystic Enchant on the scroll and overwrite any existing enchant on the scroll. Reforging consumes Mystic Runes, or gold if you are out of Mystic Runes!  Each time you Reforge you earn experience towards your Mystic Enchanting level. Each level earned grants you a Mystic Extract which can be used to permanently apply Mystic Enchants to your Enchant Collection. This collection is shared across all characters on the realm!  Mystic Enchanting Altars can often be found summoned in Capital Cities, or you can venture into the world to visit one. Their locations are marked on the world map.")
upsertQuestLoc("zhCN",580134,"飞升之路：重铸与秘法精华","- 在秘法祭坛的“附魔卷轴”标签页中获取一张无瑕秘法卷轴。$B- 重铸你的秘法卷轴以获得新的秘法附魔。你可以反复重铸任意秘法卷轴，直到出现你想要保留的附魔。$B- 重铸秘法卷轴会积累获取秘法精华的进度。$B- 重铸5次，并继续重铸直至获得1份秘法精华。","前往秘法祭坛并选择“附魔卷轴”标签页，然后获取一张无瑕秘法卷轴。$B$B点击秘法卷轴上的“重铸”即可为该卷轴随机生成新的秘法附魔，并覆盖卷轴上原有的附魔。重铸会消耗秘法符文；若秘法符文不足，则会改为消耗金币！$B$B每次重铸都会为你积累秘法附魔等级的经验值。每升一级都会奖励你1份秘法精华，用于将秘法附魔永久收录至附魔收藏中。该收藏在同一服务器下的所有角色间共享！$B$B主城中经常可以看到召唤出的秘法附魔祭坛，你也可以亲自前往野外寻找，它们的位置均已标注在世界地图上。")
pfCoA.imported[580134]=true; pfCoA.friendText[580134]=true
upsertQuestLoc("enUS",580135,"Path to Ascension: Mystic Enchant Collection","Select a Mystic Scroll from the Scrolls tab in the Mystic Altar, then hit Save to Collection.","Saving a Mystic Enchant to your collection permanently unlocks it for all characters on this realm, allowing you to apply that enchant from an Altar whenever you want without needing a scroll!  Adding Enchants to your collection destroys the scrolls and consumes a Mystic Extract. There is no limit to how many Mystic Extracts you can acquire, so be sure to save your favorite Mystic Enchants and ones critical to your build.  Select a Mystic Scroll from the Scrolls tab in the Mystic Altar, then hit Save to Collection.")
upsertQuestLoc("zhCN",580135,"飞升之路：秘法附魔收藏","在秘法祭坛的“卷轴”标签页中选择一张秘法卷轴，然后点击“保存至收藏”。","将秘法附魔保存至收藏后，即可为本服务器的所有角色永久解锁该附魔，让你随时能在祭坛直接应用而无需再次消耗卷轴！$B$B将附魔加入收藏会摧毁对应卷轴并消耗1份秘法精华。你能获取的秘法精华数量没有上限，因此请务必保存你最喜爱以及对构筑至关重要的秘法附魔。$B$B在秘法祭坛的“卷轴”标签页中选择一张秘法卷轴，然后点击“保存至收藏”。")
pfCoA.imported[580135]=true; pfCoA.friendText[580135]=true
upsertQuestLoc("enUS",580136,"Path to Ascension: Vanity Auctions","Buy any Vanity Weapon or Armor from the Auction House","Buy any Vanity Weapon or Armor from the Auction House")
upsertQuestLoc("zhCN",580136,"飞升之路：外观拍卖","在拍卖行购买任意一件外观武器或护甲。","在拍卖行购买任意一件外观武器或护甲。")
pfCoA.imported[580136]=true; pfCoA.friendText[580136]=true
upsertQuestLoc("enUS",580137,"Path to Ascension: Collect Transmog Appearances","Collect Transmog Appearances","Collect Transmog Appearances")
upsertQuestLoc("zhCN",580137,"飞升之路：收集幻化外观","收集幻化外观。","收集幻化外观。")
pfCoA.imported[580137]=true; pfCoA.friendText[580137]=true
upsertQuestLoc("enUS",580138,"Path to Ascension: End Game Builds","Open the Hero Architect and load a level 70 build.","Max level builds are significantly more powerful than leveling builds. It's vital that you upgrade your build at max level to succeed in end-game content.  You can find many end-game ready builds in the Hero Architect. Hit N, then click the Hero Architect Tab, then select either Level 60 or 70 Builds depending on your current level.  You can scroll through high rated end game builds to find one that matches your playstyle!   End-game builds rely on Mystic Enchants. Each build will show the required Mystic Enchants at the bottom of the build page. You should acquire the Legendary and Epic enchants suggested immediately to ensure the build works as intended, then seek out the Blue and Green enchants as soon as possible.  It is highly recommended you try out featured builds before trying to create your own end-game build. You can also reference high rated builds when creating your own to start with a strong foundation.  Once you choose a build and begin to grow comfortable with it, don't be afraid to experiment and adjust the build to your specific style of play.")
upsertQuestLoc("zhCN",580138,"飞升之路：满级终局构筑","打开英雄构筑器并载入一套70级构筑方案。","满级构筑远比升级构筑强大得多。在满级后升级你的构筑方案，对于攻克终局内容至关重要。$B$B你可以在英雄构筑器中找到众多可直接用于终局玩法的构筑。按下N键，点击“英雄构筑器”标签页，然后根据你当前的等级选择“60级构筑”或“70级构筑”。$B$B你可以浏览高评分的终局构筑，挑选一套契合你游玩风格的方案！$B$B终局构筑高度依赖秘法附魔。每套构筑页面的底部都会列出所需的秘法附魔。你应当第一时间获取推荐的传说与史诗附魔以确保构筑正常运转，随后尽快集齐其余精良与优秀附魔。$B$B强烈建议你在尝试自创终局构筑前，先体验精选推荐构筑。自创构筑时也可以参考高评分方案，为自己打下坚实的基础。$B$B当你选定一套构筑并逐渐得心应手后，不妨大胆尝试，根据自己独特的战斗风格对其进行微调与优化。")
pfCoA.imported[580138]=true; pfCoA.friendText[580138]=true
upsertQuestLoc("enUS",580139,"Path to Ascension: PvE Power","Reach 460 PVE Power by equipping soulbound gear","Reach 460 PVE Power by equipping soulbound gear")
upsertQuestLoc("zhCN",580139,"飞升之路：PvE强度","通过装备灵魂绑定装备使PvE强度达到460点。","通过装备灵魂绑定装备使PvE强度达到460点。")
pfCoA.imported[580139]=true; pfCoA.friendText[580139]=true
upsertQuestLoc("enUS",580140,"Path to Ascension: PvP Power","Equip PvP or Bloodforged gear in each gear slot to reach 250 PVP Power.","Equip PvP or Bloodforged gear in each gear slot to reach 250 PVP Power.")
upsertQuestLoc("zhCN",580140,"飞升之路：PvP强度","在各个装备栏位穿戴PvP或血铸装备，使PvP强度达到250点。","在各个装备栏位穿戴PvP或血铸装备，使PvP强度达到250点。")
pfCoA.imported[580140]=true; pfCoA.friendText[580140]=true
upsertQuestLoc("enUS",580141,"Path to Ascension: Gear Up!","Equip more powerful gear to reach 40 item level.","Equip more powerful gear to reach 40 item level.")
upsertQuestLoc("zhCN",580141,"飞升之路：武装起来！","穿戴更强力的装备，使物品等级达到40级。","穿戴更强力的装备，使物品等级达到40级。")
pfCoA.imported[580141]=true; pfCoA.friendText[580141]=true
upsertQuestLoc("enUS",580142,"Path to Ascension: Epic Mystic Enchant Collection","- Acquire Epic Mystic Enchant Scrolls by Reforging, discovering them in the world, or the Auction House.  - Visit an Altar and save 3 Epic Mystic Enchants to your Enchant Collection.","Save 3 Epic Enchants into your collection. You can Reforge Scrolls until you acquire an Epic Enchant you'd like to save, or search the Auction House for Enchants that empower your spells and talents!  Visit an Altar and select an Epic Mystic Scroll from the Scrolls tab, then hit Save to Collection. If you do not have Mystic Extracts, reforge Mystic Scrolls at the altar to acquire them.  Epic Mystic Enchants unlock incredible power for your builds. They can grant entire new abilities and massively empower your existing abilities.")
upsertQuestLoc("zhCN",580142,"飞升之路：史诗秘法附魔收藏","- 通过重铸、野外探索或拍卖行获取史诗秘法附魔卷轴。$B- 前往秘法祭坛，将3个史诗秘法附魔保存至你的附魔收藏。","将3个史诗附魔保存至你的收藏。你可以不断重铸卷轴直到刷出心仪的史诗附魔，也可以在拍卖行搜索能够强化你法术与天赋的附魔！$B$B前往秘法祭坛，在“卷轴”标签页中选择一张史诗秘法卷轴，然后点击“保存至收藏”。如果你缺少秘法精华，可以在祭坛重铸秘法卷轴来获取。$B$B史诗秘法附魔能为你的构筑释放惊人的力量，它们既能赋予全新的技能，也能大幅强化你现有的能力。")
pfCoA.imported[580142]=true; pfCoA.friendText[580142]=true
upsertQuestLoc("enUS",580143,"Path to Ascension: Legendary Mystic Enchant Collection","- Acquire a Legendary Mystic Enchant Scroll by Reforging, discovering them in the world, or the Auction House.  - Visit an Altar and save a Legendary Mystic Enchants to your Enchant Collection.","Save a Legendary Enchant into your collection. You can Reforge Scrolls until you acquire a Legendary Enchant you'd like to save, or search the Auction House for Enchants that empower your spells and talents!  Visit an Altar and select a Legendary Mystic Scroll from the Scrolls tab, then hit Save to Collection. If you do not have Mystic Extracts, reforge Mystic Scrolls at the altar to acquire them.  Legendary Mystic Enchants unlock game-changing power. They can unlock entirely new archetypes, change the way you play entirely, and grant a massive power boost to your Hero.")
upsertQuestLoc("zhCN",580143,"飞升之路：传说秘法附魔收藏","- 通过重铸、野外探索或拍卖行获取一张传说秘法附魔卷轴。$B- 前往秘法祭坛，将1个传说秘法附魔保存至你的附魔收藏。","将1个传说附魔保存至你的收藏。你可以不断重铸卷轴直到刷出心仪的传说附魔，也可以在拍卖行搜索能够强化你法术与天赋的附魔！$B$B前往秘法祭坛，在“卷轴”标签页中选择一张传说秘法卷轴，然后点击“保存至收藏”。如果你缺少秘法精华，可以在祭坛重铸秘法卷轴来获取。$B$B传说秘法附魔蕴含足以改写战局的伟力。它们能解锁全新的职业流派，彻底改变你的战斗方式，并为你的英雄带来巨大的战力飞跃。")
pfCoA.imported[580143]=true; pfCoA.friendText[580143]=true
upsertQuestLoc("enUS",580144,"Path to Ascension: Dungeon Diving","Defeat the final boss in any end game Normal Dungeon","Defeat the final boss in any end game Normal Dungeon")
upsertQuestLoc("zhCN",580144,"飞升之路：地下城探险","击败任意满级普通难度地下城的最终首领。","击败任意满级普通难度地下城的最终首领。")
pfCoA.imported[580144]=true; pfCoA.friendText[580144]=true
upsertQuestLoc("enUS",580145,"Path to Ascension: Heroic Dungeons","Complete any Heroic Dungeon","Complete any Heroic Dungeon")
upsertQuestLoc("zhCN",580145,"飞升之路：英雄地下城","完成任意一座英雄难度地下城。","完成任意一座英雄难度地下城。")
pfCoA.imported[580145]=true; pfCoA.friendText[580145]=true
upsertQuestLoc("enUS",580146,"Path to Ascension: Normal Raiding","Defeat the final boss in any Normal Difficulty Raid","Defeat the final boss in any Normal Difficulty Raid")
upsertQuestLoc("zhCN",580146,"飞升之路：普通团队副本","击败任意普通难度团队副本的最终首领。","击败任意普通难度团队副本的最终首领。")
pfCoA.imported[580146]=true; pfCoA.friendText[580146]=true
upsertQuestLoc("enUS",580147,"Path to Ascension: Mythic Dungeons","Defeat the final boss in any Mythic Dungeon.","Open the Dungeon Finder and queue for a Random Mythic Dungeon or pick any of the available Mythic Dungeons under Specific Dungeons.  Mythic Dungeons are more challenging than Heroic Dungeons.   It is essential that you have full PvE gear and a well-prepared build before attempting a Mythic Dungeon.  Equip your PvE gear and defeat the final boss of any Mythic Dungeon!")
upsertQuestLoc("zhCN",580147,"飞升之路：史诗地下城","击败任意史诗地下城的最终首领。","打开地下城查找器，排队进入随机史诗地下城，或在指定地下城中选择任意可用的史诗地下城。史诗地下城比英雄地下城更具挑战性。在尝试史诗地下城之前，务必穿戴全套PvE装备并准备好完善的构筑。装备好你的PvE装备，击败任意史诗地下城的最终首领！")
pfCoA.imported[580147]=true; pfCoA.friendText[580147]=true
upsertQuestLoc("enUS",580148,"Path to Ascension: Mythic+ Dungeons","Complete any Mythic+ Dungeon.","Mythic+ Dungeons are timed dungeons of your favorite dungeons, but with a twist.  Creatures, bosses and normal mobs inside of Mythic+ Dungeons can be augmented with an Affix that will try to slow you down.  You are unable to queue for Mythic+ using the dungeon finder, so we advise you to advocate for members in guild chat or for world chat. Remember to have 1 tank, 1 healer and 3 dps for the Mythic+.  To begin a Mythic+ the leader of the group must have the rest of the group to travel to that instance (we suggest using a stone of retreat or the first-class-experimental teleporter).  Once inside, use your Keystone to begin the dungeon!")
upsertQuestLoc("zhCN",580148,"飞升之路：史诗钥石地下城","完成任意史诗钥石地下城。","史诗钥石地下城是你所喜爱地下城的限时挑战版本，但加入了全新变化。史诗钥石地下城中的生物、首领和普通怪物都会获得词缀强化，以此拖慢你的进度。你无法通过地下城查找器排队进入史诗钥石地下城，因此建议你在公会频道或世界频道招募队友。请记得为史诗钥石地下城配置1名坦克、1名治疗和3名输出。要开启史诗钥石地下城，队长必须带领全队成员前往该副本（建议使用撤退之石或头等实验型传送器）。进入副本后，使用你的钥石即可开始挑战！")
pfCoA.imported[580148]=true; pfCoA.friendText[580148]=true
upsertQuestLoc("enUS",580149,"Path to Ascension: Heroic Raiding","Defeat the final boss in any Heroic Raid","Defeat the final boss in any Heroic Raid")
upsertQuestLoc("zhCN",580149,"飞升之路：英雄团队副本","击败任意英雄团队副本的最终首领。","击败任意英雄团队副本的最终首领。")
pfCoA.imported[580149]=true; pfCoA.friendText[580149]=true
upsertQuestLoc("enUS",580162,"Path to Ascension: Ascended Raiding","Defeat the final boss in any Ascended Raid","Defeat the final boss in any Ascended Raid")
upsertQuestLoc("zhCN",580162,"飞升之路：飞升团队副本","击败任意飞升团队副本的最终首领。","击败任意飞升团队副本的最终首领。")
pfCoA.imported[580162]=true; pfCoA.friendText[580162]=true
upsertQuestLoc("enUS",580165,"Path to Ascension: Battlegrounds!","Complete any Battleground!","Complete any Battleground!")
upsertQuestLoc("zhCN",580165,"飞升之路：战场！","完成任意一场战场！","完成任意一场战场！")
pfCoA.imported[580165]=true; pfCoA.friendText[580165]=true
upsertQuestLoc("enUS",580166,"Path to Ascension: 2v2 Solo Que","Join a 2v2 Arena Game using the Solo Queue function.","Did you know you can join a 2v2 game without queing with a partner?  On Ascension, you can be matched up with any player at any time for 2v2 battles.  To join any 2v2 game, open the PvP interface (H Keybind) and click the arena drop down tab.  After selecting the 2v2 rated arena battle, you can hit \"Join Battle\" to solo-que.  Our Matchmaking System will match you with the best currently available partner and put you in a 2v2 game.")
upsertQuestLoc("zhCN",580166,"飞升之路：2v2单人排队","使用单人排队功能加入一场2v2竞技场比赛。","你知道吗，无需与队友组队也可以参加2v2比赛？在飞升服中，你随时都可以与任意玩家匹配进行2v2战斗。要加入任意2v2比赛，打开PvP界面（快捷键H）并点击竞技场下拉标签页。选择2v2评级竞技场战斗后，点击“加入战斗”即可单人排队。我们的匹配系统会为你匹配当前最合适的搭档，并送你进入2v2比赛。")
pfCoA.imported[580166]=true; pfCoA.friendText[580166]=true
upsertQuestLoc("enUS",580167,"Path to Ascension: Talk to an Arena Vendor","Visit and View any Arena Vendor's Wares.","Visit and View any Arena Vendor's Wares.")
upsertQuestLoc("zhCN",580167,"飞升之路：拜访竞技场商人","拜访并查看任意竞技场商人的商品。","拜访并查看任意竞技场商人的商品。")
pfCoA.imported[580167]=true; pfCoA.friendText[580167]=true
upsertQuestLoc("enUS",580169,"Path to Ascension: Mystic Enchant Collector","Save 10 Mystic Enchants to your Enchant Collection.","Collecting Mystic Enchants and expanding your Enchant Collection will give you more options and more power.  There is no limit to the number of Mystic Enchants you can save to your Enchant Collection. You will continue earning Mystic Extracts from reforging Reforging, earned by completing various content, and can be bought from Nozdormu next to the Call Board for Gold or Marks of Ascension.  Save 10 Mystic Enchants to your collection.")
upsertQuestLoc("zhCN",580169,"飞升之路：秘法附魔收藏家","将10个秘法附魔保存至你的附魔收藏。","收集秘法附魔并扩充你的附魔收藏，将为你带来更多选择与更强大的力量。你可以保存至附魔收藏的秘法附魔数量没有上限。你可以通过重铸持续获取秘法精华，也可以通过完成各类玩法内容获得，或在召唤布告板旁的诺兹多姆处使用金币或飞升印记购买。将10个秘法附魔保存至你的收藏中。")
pfCoA.imported[580169]=true; pfCoA.friendText[580169]=true
upsertQuestLoc("enUS",580170,"Path to Ascension: Epic Riding","Learn Journeyman Riding from a Riding Tome or a Riding Trainer.","Learn Journeyman Riding from a Riding Tome or a Riding Trainer.")
upsertQuestLoc("zhCN",580170,"飞升之路：史诗骑术","通过骑术典籍或骑术训练师学习中级骑术。","通过骑术典籍或骑术训练师学习中级骑术。")
pfCoA.imported[580170]=true; pfCoA.friendText[580170]=true
upsertQuestLoc("enUS",580171,"Path to Ascension: Specialization II","Learn a Second Specialization.","Tome of Specialization II will allow you to roll a completely new build on your same character, while still being able to simultaneously switch between the two.$B$BYou can purchase a Tome of Specialization for Gold off the Auction House, Donation Points or Honor Points by visiting any Honor Commendation Master.$B$BOnce you used the Tome of Specialization II, you can then switch from your specialization by three different ways:$B$B - Clicking the Spell in the General Tab of your spellbook called \"Specialization II\"$B - Going into the Character Advancement (N keybind) $B - Typing: \"/cs #\" short for change specialiation, so to switch to specialization II you would type \"/cs 2\".")
upsertQuestLoc("zhCN",580171,"飞升之路：第二专精","学习第二专精。","第二专精典籍能让你在同一角色上打造一套全新的构筑，同时还能在两套专精之间自由切换。$B$B你可以从拍卖行用金币购买专精典籍，也可以使用捐赠点数，或拜访任意荣誉嘉奖大师用荣誉点数兑换。$B$B使用第二专精典籍后，你可以通过以下三种方式切换专精：$B$B- 点击法术书综合标签页中名为“第二专精”的法术$B- 打开角色进阶界面（快捷键N）$B- 输入“/cs #”（切换专精的缩写命令），例如切换到第二专精时输入“/cs 2”。")
pfCoA.imported[580171]=true; pfCoA.friendText[580171]=true
upsertQuestLoc("enUS",580172,"Path to Ascension: Bazaar Token","Buy any amount of Bazaar Tokens from the Auction House.","Buy any amount of Bazaar Tokens from the Auction House.")
upsertQuestLoc("zhCN",580172,"飞升之路：集市代币","从拍卖行购买任意数量的集市代币。","从拍卖行购买任意数量的集市代币。")
pfCoA.imported[580172]=true; pfCoA.friendText[580172]=true
upsertQuestLoc("enUS",580173,"Path to Ascension: Ethereal Bazaar","Buy any item from the Ethereal Bazaar.","Visit Tiraxis in your faction's capital Auction House to view the Ethereal Bazaar wares.  The Ethereal Bazaar sells a limited stock of random Vanity items, spells and mounts. Tiraxis updates his inventory randomly multiple times per day from a pool of thousands of vanity items. There is always something new to discover on Tiraxis, and you may even be the first player to find a specific Vanity Item!  Only one player can buy a Vanity Item when Tiraxis updates his stock. When you buy an item form Tiraxis, no one else will be able to acquire that item until it is randomly selected in his stock again.  Talk to Tiraxis and purchase any item for Bazaar tokens. You can obtain Bazaar tokens from the Auction House!")
upsertQuestLoc("zhCN",580173,"飞升之路：虚灵集市","在虚灵集市购买任意一件物品。","前往你所在阵营主城的拍卖行拜访提拉克西斯，查看虚灵集市的商品。虚灵集市限量出售随机外观物品、法术和坐骑。提拉克西斯每天都会从数千件外观物品中随机刷新多次库存。在提拉克西斯这里总能发现新奇好物，你甚至可能成为首位找到某件特定外观物品的玩家！每次提拉克西斯刷新库存时，每件外观物品仅限一名玩家购买。当你从提拉克西斯处买下某件物品后，其他人都无法再获得它，直到它再次随机出现在他的库存中。与提拉克西斯交谈，使用集市代币购买任意一件物品。你可以从拍卖行获取集市代币！")
pfCoA.imported[580173]=true; pfCoA.friendText[580173]=true
upsertQuestLoc("enUS",580174,"Path to Ascension: First Class Experimental Teleporter","Use the First Class Experimental Teleporter.","The First Class Experimental Teleporter allows you to get from the Capital City into the World or into other capital cities in a jiffy.  This Teleporter is located in popular parts of the Capital Cities, it stands out and you won't miss it.  You will be dropped hundreds of yards into the air, don't worry, we provide a parachute that lasts just long enough to get you to the ground... safely.")
upsertQuestLoc("zhCN",580174,"飞升之路：头等实验型传送器","使用头等实验型传送器。","头等实验型传送器能让你瞬间从主城前往世界各地或其他主城。这台传送器位于主城的热门区域，十分显眼，你绝不会错过。你会被投放到数百码高的空中，不过别担心，我们会提供一把持续时间刚好够你安全着陆的降落伞。")
pfCoA.imported[580174]=true; pfCoA.friendText[580174]=true
upsertQuestLoc("enUS",580175,"Path to Ascension: Wargames","Complete any Wargame.","Wargames are a feature on Ascension that allows you to Queue up any Battleground or Arena with the cost of having no queue timer.  Wargames allow you to test out your build for free and play against your friends or foes before taking it into the Rated Arenas or allows your guild to duke it out with your rival guild.  To queue for a Wargame, locate Teri Glozilk in any Capital City.  Find the friend or foe you wish to play against, select your battleground or arena (we recommend arena for small-scale fights) then begin the fight.")
upsertQuestLoc("zhCN",580175,"飞升之路：战争游戏","完成任意一场战争游戏。","战争游戏是飞升服的一项特色功能，让你可以无需等待排队时间即可加入任意战场或竞技场。战争游戏能让你在进入评级竞技场之前，免费与好友或对手切磋测试构筑，也可以让你的公会与敌对公会一决高下。要排队参加战争游戏，请在任意主城找到泰丽·格洛齐克。选定你想切磋的好友或对手，选择战场或竞技场（小规模战斗推荐选择竞技场），然后开始对决。")
pfCoA.imported[580175]=true; pfCoA.friendText[580175]=true
upsertQuestLoc("enUS",580176,"Path to Ascension: Titan Scrolls","Use any Titan Scroll.","Use any Titan Scroll.")
upsertQuestLoc("zhCN",580176,"飞升之路：泰坦卷轴","使用任意一张泰坦卷轴。","使用任意一张泰坦卷轴。")
pfCoA.imported[580176]=true; pfCoA.friendText[580176]=true
upsertQuestLoc("enUS",580179,"Path to Ascension: Take Down a World Boss","Slay any World Boss.","Slay any World Boss.")
upsertQuestLoc("zhCN",580179,"飞升之路：击倒世界首领","击败任意一名世界首领。","击败任意一名世界首领。")
pfCoA.imported[580179]=true; pfCoA.friendText[580179]=true
upsertQuestLoc("enUS",580182,"Path to Ascension: Using Your Mystic Enchant Collection","Visit an Altar and apply a Mystic Enchant from your Enchant Collection to an Active Enchant slot.","Open the Enchant Collection tab from a Mystic Altar, select an Enchant from your Enchant Collections and apply it to an Active Enchant slot, then select Save Changes to activate your Mystic Enchant.  Activating Enchants from your collection requires Mystic Orbs, which can be earned from Daily Quests on the Call Board, Dungeons and Raids, Battlegrounds or defeating enemies in the world!  1 Legendary Enchant can be applied to the large center slot in the Altar.  3 Epic Enchants can be applied in the medium slots in the inner ring.  You can apply as many Rare and Uncommon Enchants in the remaining slots as you'd like. Many of these Enchants can stack up to 3 times. Mousing over the Enchant in the collection reveals its max stack size.")
upsertQuestLoc("zhCN",580182,"飞升之路：使用秘法附魔收藏","前往祭坛，将附魔收藏中的任意秘法附魔应用到一个激活附魔槽位中。","在秘法祭坛打开附魔收藏标签页，从你的附魔收藏中选择一个附魔应用到激活附魔槽位，然后点击保存更改即可激活你的秘法附魔。从收藏中激活附魔需要消耗秘法宝珠，你可以通过召唤布告板的日常任务、地下城与团队副本、战场或击败野外敌人来获得秘法宝珠！$B$B祭坛中央的大槽位可以装备1个传说附魔。内环的中型槽位可以装备3个史诗附魔。其余槽位可以随意装备精良和优秀附魔。这些附魔大多最多可叠加3层，将鼠标悬停在收藏中的附魔上即可查看其最大叠加层数。")
pfCoA.imported[580182]=true; pfCoA.friendText[580182]=true
upsertQuestLoc("enUS",580183,"Path to Ascension: Prestige","Talk to Chromie next to the Call Board in your capital city if you would like to Prestige. This will reset you to level 1! You can abandon this quest if you do not want to Prestige.","Choosing to Prestige will reset your character to level 1 and teleport you to your starting zone.  Prestige is a great way to earn gear, Mystic Enchanting supplies, Marks of Ascension and more! Re-experience the leveling journey, Dungeons and Battlegrounds with all the knowledge you have acquired, including your saved Mystic Enchants!  What happens:  - Your current specialization is reset. - Your equipped gear will be mailed to you. - All leveling quests will be reset and available to be completed again. - Your quest log will be wiped.  Prestiging in Wildcard resets your currently selected specialization!    Your current Wildcard Specialization will: - Unlearn all spells and talents. This resets your active build! - Removes Scrolls of Fortune for that specialization. - Resets Scroll of Fortune quests at Silas for that specialization. - Removes Cases of Fortune. - All other Specs will remain locked until you reach max level. - You can activate new Skill Cards for your Prestiged Spec. - Your equipped gear will be mailed to you. - All leveling quests will be reset and available to be completed again. - Your quest log will be wiped.  You will keep all professions, gear, Marks of Ascension, currencies and items except for your Prestiged Spec's Unspent Hand of Fates. If you have advanced riding training you will receive a tome that will allow you to relearn your riding at the appropriate level.")
upsertQuestLoc("zhCN",580183,"飞升之路：声望挑战","如果你想开启声望挑战，请与主城召唤布告板旁的克罗米交谈。这会将你的角色重置为1级！如果你不想进行声望挑战，可以放弃此任务。","选择声望挑战会将你的角色重置为1级，并将你传送回起始区域。声望挑战是获取装备、秘法附魔材料、飞升印记以及更多奖励的绝佳途径！带着你积累的所有经验与已保存的秘法附魔，重新体验升级旅程、地下城和战场吧！$B$B重置后将发生以下变化：$B- 重置你当前的专精。$B- 你身上穿戴的装备将通过邮件寄还给你。$B- 所有升级任务将重置，可再次完成。$B- 清空你的任务日志。$B$B在通配模式下进行声望挑战会重置你当前选中的专精！你当前的通配模式专精将会：$B- 遗忘所有法术和天赋，重置当前构筑！$B- 移除该专精的幸运卷轴。$B- 重置希拉斯处该专精的幸运卷轴任务。$B- 移除幸运宝箱。$B- 所有其他专精将保持锁定，直到你达到满级。$B- 你可以为进行声望挑战的专精激活新的技能卡。$B- 你身上穿戴的装备将通过邮件寄还给你。$B- 所有升级任务将重置，可再次完成。$B- 清空你的任务日志。$B$B除了该声望挑战专精中未使用的命运之手外，你将保留所有专业技能、装备、飞升印记、货币和物品。如果你已学过高级骑术训练，你将获得一本典籍，供你在达到相应等级时重新学习骑术。")
pfCoA.imported[580183]=true; pfCoA.friendText[580183]=true
upsertQuestLoc("enUS",580184,"Path to Ascension: Badges of Justice","Complete any Heroic Dungeon","Complete any Heroic Dungeon")
upsertQuestLoc("zhCN",580184,"飞升之路：公正徽章","完成任意英雄地下城。","完成任意英雄地下城。")
pfCoA.imported[580184]=true; pfCoA.friendText[580184]=true
upsertQuestLoc("enUS",580186,"Path to Ascension: Fully Mystic Enchanted","Activate a Mystic Enchant in all 17 Active Enchant Slots.","Open the Enchant Collection tab from a Mystic Altar, select Enchants from your Enchant Collections and fill all empty Active Enchant slots! Collect more relevant Mystic Enchants if you cannot fill all 17 Active Enchant slots.  Activating Enchants from your collection requires Mystic Orbs, which can be earned from Daily Quests on the Call Board, Dungeons and Raids, Battlegrounds or defeating enemies in the world!  1 Legendary Enchant can be applied to the large center slot in the Altar.  3 Epic Enchants can be applied in the medium slots in the inner ring.  You can apply as many Rare and Uncommon Enchants in the remaining slots as you'd like. Many of these Enchants can stack up to 3 times. Mousing over the Enchant in the collection reveals its max stack size.  Fill all 17 Active Enchant slots!")
upsertQuestLoc("zhCN",580186,"飞升之路：全套秘法附魔","在全部17个激活附魔槽位中激活秘法附魔。","在秘法祭坛打开附魔收藏标签页，从你的附魔收藏中选择附魔并填满所有空的激活附魔槽位！如果无法填满全部17个激活附魔槽位，请先收集更多适合的秘法附魔。$B$B从收藏中激活附魔需要消耗秘法宝珠，你可以通过召唤布告板的日常任务、地下城与团队副本、战场或击败野外敌人来获得秘法宝珠！$B$B祭坛中央的大槽位可以装备1个传说附魔。内环的中型槽位可以装备3个史诗附魔。其余槽位可以随意装备精良和优秀附魔。这些附魔大多最多可叠加3层，将鼠标悬停在收藏中的附魔上即可查看其最大叠加层数。$B$B填满全部17个激活附魔槽位！")
pfCoA.imported[580186]=true; pfCoA.friendText[580186]=true
upsertQuestLoc("enUS",580187,"Path to Ascension: Activate a Legendary Mystic Enchant","Activate a Legendary Mystic Enchant.","Open the Enchant Collection tab from a Mystic Altar, select a Legendary Enchant from your Enchant Collections and apply it to the center Active Enchant slot!    Activating Enchants from your collection requires Mystic Orbs, which can be earned from Daily Quests on the Call Board, Dungeons and Raids, Battlegrounds or defeating enemies in the world!    You can only have 1 Legendary Enchant active at a time.")
upsertQuestLoc("zhCN",580187,"飞升之路：激活传说秘法附魔","激活一个传说秘法附魔。","在秘法祭坛打开附魔收藏标签页，从你的附魔收藏中选择一个传说附魔并应用到中央激活附魔槽位！$B$B从收藏中激活附魔需要消耗秘法宝珠，你可以通过召唤布告板的日常任务、地下城与团队副本、战场或击败野外敌人来获得秘法宝珠！$B$B你同时只能激活1个传说附魔。")
pfCoA.imported[580187]=true; pfCoA.friendText[580187]=true
upsertQuestLoc("enUS",580188,"Path to Ascension: Activate Epic Mystic Enchants","Activate 3 Epic Mystic Enchants.","Open the Enchant Collection tab from a Mystic Altar, select an Epic Enchant from your Enchant Collections and apply it to one of the 3 Epic Active Enchant slots!    Activating Enchants from your collection requires Mystic Orbs, which can be earned from Daily Quests on the Call Board, Dungeons and Raids, Battlegrounds or defeating enemies in the world!    You can have 3 different Epic Enchants active at a time.")
upsertQuestLoc("zhCN",580188,"飞升之路：激活史诗秘法附魔","激活3个史诗秘法附魔。","在秘法祭坛打开附魔收藏标签页，从你的附魔收藏中选择一个史诗附魔并应用到3个史诗激活附魔槽位之一！$B$B从收藏中激活附魔需要消耗秘法宝珠，你可以通过召唤布告板的日常任务、地下城与团队副本、战场或击败野外敌人来获得秘法宝珠！$B$B你同时可以激活3个不同的史诗附魔。")
pfCoA.imported[580188]=true; pfCoA.friendText[580188]=true
upsertQuestLoc("enUS",580189,"Path to Ascension: Mystic Enchant Specializations","- Open your Enchant Collection from the Character Advancement menu or use an Altar.  - Click the 'Change' button at the bottom left to change your Enchant Specialization.  - Select a different Specialization then Activate.","You start with 2 Mystic Enchant Specializations. You can swap your Enchant Specialization anytime outside of combat for free!     Unlocking a new Specialization with a Tome of Specialization will also unlock a new Enchant Specialization. Use Mystic Enchant: Specialization tomes to unlock even more Enchant specs!    Mystic Enchanting Specializations allow you to create different loadouts for your Active Enchants. This allows you to:   - Swap your enchants to try out different builds on the fly.   - Maintain different Enchant loadouts if you use multi-spec to play different builds.  - Adapt to specific scenarios and encounters.  - Quickly switch between PvE and PvP Enchant loadouts.")
upsertQuestLoc("zhCN",580189,"飞升之路：秘法附魔专精","- 从角色进阶菜单打开你的附魔收藏，或使用秘法祭坛。$B- 点击左下角的“切换”按钮以更改你的附魔专精。$B- 选择另一个专精并点击激活。","你初始拥有2个秘法附魔专精。在非战斗状态下，你可以随时免费切换附魔专精！$B$B使用专精典籍解锁新专精时，也会同时解锁一个新的附魔专精。使用“秘法附魔：专精”典籍还可以解锁更多附魔专精！$B$B秘法附魔专精允许你为激活附魔创建不同的配置方案，从而让你能够：$B- 随时切换附魔以尝试不同的构筑。$B- 在使用多专精体验不同构筑时，保留各自独立的附魔方案。$B- 针对特定场景和首领战灵活调整。$B- 在PvE和PvP附魔配置之间快速切换。")
pfCoA.imported[580189]=true; pfCoA.friendText[580189]=true
upsertQuestLoc("enUS",580190,"Path to Ascension: Worldforged Enchants","Save a Worldforged Mystic Enchant to your Enchant Collection.","Worldforged Mystic Enchants cannot be traded or found when Reforging at the Altar. These soulbound Mystic Enchants must be discovered in the world!    Acquire a Worldforged Mystic Enchant Scroll and save it to your collection.")
upsertQuestLoc("zhCN",580190,"飞升之路：世界铸造附魔","将一个世界铸造秘法附魔保存至你的附魔收藏。","世界铸造秘法附魔无法交易，也无法在祭坛重铸时获得。这些灵魂绑定的秘法附魔必须在世界各地探索发现！$B$B获取一张世界铸造秘法附魔卷轴，并将其保存至你的收藏中。")
pfCoA.imported[580190]=true; pfCoA.friendText[580190]=true
upsertQuestLoc("enUS",580191,"Path to Ascension: Mark of Triumph","Travel to Stormwind Keep and speak to Markus","Marks of Triumph are earned by completing Heroic and Mythic difficulty dungeons.    These marks can be exchanged for gear! Use them to upgrade your gear or save up for specific equipment key to your build.    Visit Markus in the Stormwind Throne Room to see the gear you can acquire.")
upsertQuestLoc("zhCN",580191,"飞升之路：凯旋印记","前往暴风城要塞，与马库斯交谈。","完成英雄和史诗难度地下城即可获得凯旋印记。$B$B这些印记可以用来兑换装备！你可以用它们升级现有装备，或攒起来换取构筑所需的关键装备。$B$B前往暴风城王座厅拜访马库斯，查看你可以换取的装备。")
pfCoA.imported[580191]=true; pfCoA.friendText[580191]=true
upsertQuestLoc("enUS",580192,"Path to Ascension: Mark of Triumph","Travel to Orgrimmar's Valley of Wisdom and speak to Mar'toge","Marks of Triumph are earned by completing Heroic and Mythic difficulty dungeons.    These marks can be exchanged for gear! Use them to upgrade your gear or save up for specific equipment key to your build.    Travel to Orgrimmar and speak with Mar'toge in the Valley of Wisdom throne room to see the gear you can acquire.")
upsertQuestLoc("zhCN",580192,"飞升之路：凯旋印记","前往奥格瑞玛的智慧谷，与玛尔托格交谈。","完成英雄和史诗难度地下城即可获得凯旋印记。$B$B这些印记可以用来兑换装备！你可以用它们升级现有装备，或攒起来换取构筑所需的关键装备。$B$B前往奥格瑞玛，在智慧谷的王座厅与玛尔托格交谈，查看你可以换取的装备。")
pfCoA.imported[580192]=true; pfCoA.friendText[580192]=true
upsertQuestLoc("enUS",580193,"Path to Ascension: Fully Mystic Enchanted","Activate a Mystic Enchant in all 17 Active Enchant Slots.","Open the Enchant Collection tab from a Mystic Altar, select Enchants from your Enchant Collections and fill all empty Active Enchant slots! Collect more relevant Mystic Enchants if you cannot fill all 17 Active Enchant slots.  Activating Enchants from your collection requires Mystic Orbs, which can be earned from Daily Quests on the Call Board, Dungeons and Raids, Battlegrounds or defeating enemies in the world!  Wildcard Heroes can only use Rare and Uncommon Enchants and most stack up to 3 times! Mousing over the Enchant in the collection reveals its max stack size.  Fill all 17 Active Enchant slots with Rare and Uncommon Enchants!")
upsertQuestLoc("zhCN",580193,"飞升之路：全套秘法附魔","在全部17个激活附魔槽位中激活秘法附魔。","在秘法祭坛打开附魔收藏标签页，从你的附魔收藏中选择附魔并填满所有空的激活附魔槽位！如果无法填满全部17个激活附魔槽位，请先收集更多适合的秘法附魔。$B$B从收藏中激活附魔需要消耗秘法宝珠，你可以通过召唤布告板的日常任务、地下城与团队副本、战场或击败野外敌人来获得秘法宝珠！$B$B通配模式英雄只能使用精良和优秀附魔，且大多数最多可叠加3层！将鼠标悬停在收藏中的附魔上即可查看其最大叠加层数。$B$B用精良和优秀附魔填满全部17个激活附魔槽位！")
pfCoA.imported[580193]=true; pfCoA.friendText[580193]=true
upsertQuestLoc("enUS",580194,"Path to Ascension: Mystic Enchant Collector","Save 10 Mystic Enchants to your Enchant Collection.","Collecting Mystic Enchants and expanding your Enchant Collection will give you more options and more power.  There is no limit to the number of Mystic Enchants you can save to your Enchant Collection. You will continue earning Mystic Extracts from reforging Reforging, earned by completing various content, and can be bought from Nozdormu next to the Call Board for Gold or Marks of Ascension.  Save 10 Mystic Enchants to your collection.")
upsertQuestLoc("zhCN",580194,"飞升之路：秘法附魔收藏家","将10个秘法附魔保存至你的附魔收藏。","收集秘法附魔并扩充你的附魔收藏，将为你带来更多选择与更强大的力量。你可以保存至附魔收藏的秘法附魔数量没有上限。你可以通过重铸持续获取秘法精华，也可以通过完成各类玩法内容获得，或在召唤布告板旁的诺兹多姆处使用金币或飞升印记购买。将10个秘法附魔保存至你的收藏中。")
pfCoA.imported[580194]=true; pfCoA.friendText[580194]=true
upsertQuestLoc("enUS",580195,"Path to Ascension Wildcard: Reroll Spells","- Speak to Silas Darkmoon in your Capital City to acquire Scrolls of Fortune.  - Open your Character Advancement menu with N or from the menu bar.  - Click an ability you would like to reroll and select Unlearn.","The spells and abilities you learn in Wildcard can be rerolled using Scrolls of Fortune!    Silas Darkmoon will grant you free Scrolls of Fortune every 10 levels and offers Scrolls of Fortune at max level for Marks of Ascension.    Try to Reroll your least used spells and abilities that are not increasing your build's potential. As you continue rerolling the spells that help you the least, you will acquire more and more spells that significantly empower your build.")
upsertQuestLoc("zhCN",580195,"飞升之路（通配模式）：重随法术","- 与主城的希拉斯·暗月交谈以获取幸运卷轴。$B- 按快捷键N或从菜单栏打开角色进阶界面。$B- 点击你想重随的技能并选择遗忘。","你在通配模式中学会的法术和技能可以使用幸运卷轴进行重随！$B$B希拉斯·暗月每10级都会免费赠予你幸运卷轴，并在满级后提供可用飞升印记兑换的幸运卷轴。$B$B尽量先重随你最少使用、且无法提升构筑潜力的法术和技能。随着你不断重随帮助最小的法术，你将获得越来越多能大幅强化构筑的强力法术。")
pfCoA.imported[580195]=true; pfCoA.friendText[580195]=true
upsertQuestLoc("enUS",580196,"Path to Ascension Wildcard: Reroll Talents","- Speak to Silas Darkmoon in your Capital City to acquire Scrolls of Fortune.  - Open your Character Advancement menu with N or from the menu bar.  - Click a Talent you would like to reroll and select Unlearn.","The Talents you learn in Wildcard can be rerolled using Scrolls of Fortune: Talents and Scrolls of Fortune!    Silas Darkmoon will grant you free Scrolls of Fortune every 10 levels and offers Scrolls of Fortune at max level for Marks of Ascension.    Try to Reroll talents that do not directly increase your power or empower abilities you use first! As you reroll your weakest or least relevant talents, your build will quickly fill up with talents that all add immense power.")
upsertQuestLoc("zhCN",580196,"飞升之路（通配模式）：重随天赋","- 与主城的希拉斯·暗月交谈以获取幸运卷轴。$B- 按快捷键N或从菜单栏打开角色进阶界面。$B- 点击你想重随的天赋并选择遗忘。","你在通配模式中学会的天赋可以使用“幸运卷轴：天赋”和幸运卷轴进行重随！$B$B希拉斯·暗月每10级都会免费赠予你幸运卷轴，并在满级后提供可用飞升印记兑换的幸运卷轴。$B$B尽量优先重随那些不能直接提升战力或强化常用技能的天赋！随着你不断重随最弱或最不契合的天赋，你的构筑很快就会填满能带来巨大提升的强力天赋。")
pfCoA.imported[580196]=true; pfCoA.friendText[580196]=true
upsertQuestLoc("enUS",580197,"Path to Ascension Wildcard: Locking Spells and Talents","- Open the Character Advancement Menu  - Select the Lock icon on an ability or talent you would like to lock","You can lock Spells and Talents you don't want to accidentally unlearn or reroll! These can be unlocked at any time.    Locked Spells and Talents also sort to the top. This allows you to quickly find spells and talents to reroll and ensures you don't reroll ones you are not ready to!    The locking system both protects your build and makes rerolling easier.")
upsertQuestLoc("zhCN",580197,"飞升之路（通配模式）：锁定法术与天赋","- 打开角色进阶菜单$B- 点击你想锁定的技能或天赋上的锁定图标","你可以锁定不想意外遗忘或重随的法术和天赋！锁定后也可以随时解锁。$B$B已锁定的法术和天赋还会自动置顶排列，方便你快速找到需要重随的法术和天赋，并确保不会误将暂不打算重随的技能重随掉！$B$B锁定系统既能保护你的构筑，又能让重随操作更加轻松。")
pfCoA.imported[580197]=true; pfCoA.friendText[580197]=true
upsertQuestLoc("enUS",580198,"Path to Ascension Wildcard: Skill Card Packs","- Visit Silas Darkmoon in a Capital City - Complete max level Scroll of Fortune quests to earn Sealed Card Packs. - Use your Sealed Card Pack to open it.","Sealed Card Packs contain max-level Talent Skill Cards.  Open these packs to collect Skill Cards you can use to gain more control of future builds or guarantee talents in your current one.  Cards revealed from packs are automatically added to your account-wide Skill Card Collection.")
upsertQuestLoc("zhCN",580198,"飞升之路（通配模式）：技能卡包","- 拜访主城的希拉斯·暗月$B- 完成满级幸运卷轴任务以获得密封卡包$B- 使用你的密封卡包将其打开","密封卡包内含满级天赋技能卡。打开这些卡包可以收集技能卡，让你在未来的构筑中拥有更高掌控力，或为当前构筑锁定必得天赋。卡包开出的卡牌将自动加入你账号共享的技能卡收藏。")
pfCoA.imported[580198]=true; pfCoA.friendText[580198]=true
upsertQuestLoc("enUS",580199,"Path to Ascension Wildcard: Golden Skill Cards","- Visit Silas Darkmoon in a Capital City  - Select Golden Skill Cards Menu and buy a Golden Pack  - Use your Golden Sealed Card Pack to open it.","Golden Sealed Card Packs contain Golden Skill Cards!    Golden Skill Cards Packs and Golden Cards function the same as normal Skill Cards, but they can fill the Golden Skill Card slots, allowing even more control of your build as you begin collecting these cards.    These packs are also acquired periodically when opening Normal Skill Card packs as your duplicate cards are transformed into progress towards free card packs.")
upsertQuestLoc("zhCN",580199,"飞升之路（通配模式）：金色技能卡","- 拜访主城的希拉斯·暗月$B- 选择金色技能卡菜单并购买一个金色卡包$B- 使用你的金色密封卡包将其打开","金色密封卡包内含金色技能卡！$B$B金色技能卡包与金色技能卡的作用和普通技能卡相同，但金色技能卡可以装备到金色技能卡槽位中，随着你不断收集这些卡牌，你将对构筑拥有更强的掌控力。$B$B此外，打开普通技能卡包时，重复的卡牌会转化为免费卡包进度，从而周期性地获得金色密封卡包。")
pfCoA.imported[580199]=true; pfCoA.friendText[580199]=true
upsertQuestLoc("enUS",580200,"Path to Ascension Wildcard: Darkmoon Tickets","- Visit Silas Darkmoon in a Capital City  - Select Darkmoon Prizes Menu, the Prizes  - Buy a Darkmoon Ticket Pouch(25)","You earn Darkmoon tickets when you open Sealed Card Packs.    These tickets can be redeemed at Silas Darkmoon to buy Normal, Uncommon, Rare, and Epic Skill Cards. Save up your tickets to acquire key skill cards for your build.    You can also buy cosmetic prizesm for Darkmoon tickets. Darkmoon Pouches allow you to transfer Darkmoon tickets between other characters on your account.")
upsertQuestLoc("zhCN",580200,"飞升之路（通配模式）：暗月奖券","- 拜访主城的希拉斯·暗月$B- 选择暗月奖品菜单下的奖品选项$B- 购买一个暗月奖券袋（25）","打开密封卡包时会获得暗月奖券。$B$B这些奖券可以在希拉斯·暗月处兑换普通、优秀、精良和史诗技能卡。积攒奖券以换取你构筑所需的关键技能卡吧。$B$B你还可以用暗月奖券兑换外观奖品。暗月奖券袋可以让你在账号内的不同角色之间转移暗月奖券。")
pfCoA.imported[580200]=true; pfCoA.friendText[580200]=true
upsertQuestLoc("enUS",580201,"Path to Ascension Wildcard: Activate a Skill Card","- Open Character Advancement - Click the Skill Cards tab - Activate a Skill Card while you are level 1-9.","Activating Skill Cards guarantees that you will roll that Spell or Talent.  Skill Cards can only be activated while you are levels 1-9. You can add Skill Cards to your collection at any time, and your Skill Card Collection is shared across all characters on your account. New characters and Prestiged characters can use cards you have already collected.  If you use multiple specializations, you can use Skill Cards in a specialization until that specialization rolls its 5th spell.")
upsertQuestLoc("zhCN",580201,"飞升之路（通配模式）：激活技能卡","- 打开角色进阶界面$B- 点击技能卡标签页$B- 在1至9级期间激活一张技能卡","激活技能卡可以确保你必定随到对应的法术或天赋。技能卡只能在1至9级期间激活。你可以随时将技能卡加入收藏，且你的技能卡收藏在账号内所有角色间共享。新建角色和进行过声望挑战的角色都可以使用你已收集的卡牌。$B$B如果你使用多个专精，在某个专精随出第5个法术之前，你都可以在该专精中使用技能卡。")
pfCoA.imported[580201]=true; pfCoA.friendText[580201]=true
upsertQuestLoc("enUS",580208,"Path to Ascension: Normal: Molten Core","Defeat Ragnaros in Molten Core on Normal Difficulty.","Defeat Ragnaros in Molten Core on Normal Difficulty.")
upsertQuestLoc("zhCN",580208,"飞升之路：普通 - 熔火之心","在普通难度熔火之心中击败拉格纳罗斯。","在普通难度熔火之心中击败拉格纳罗斯。")
pfCoA.imported[580208]=true; pfCoA.friendText[580208]=true
upsertQuestLoc("enUS",580209,"Path to Ascension: Normal - Onyxia (Vanilla)","Defeat Normal - Onyxia (Vanilla)","Defeat Normal - Onyxia (Vanilla)")
upsertQuestLoc("zhCN",580209,"飞升之路：普通 - 奥妮克希亚（经典旧世）","击败普通难度奥妮克希亚（经典旧世）。","击败普通难度奥妮克希亚（经典旧世）。")
pfCoA.imported[580209]=true; pfCoA.friendText[580209]=true
upsertQuestLoc("enUS",580210,"Path to Ascension: Normal: Blackwing Lair","Defeat Nefarian in Blackwing Lair on Normal Difficulty.","Defeat Nefarian in Blackwing Lair on Normal Difficulty.")
upsertQuestLoc("zhCN",580210,"飞升之路：普通 - 黑翼之巢","在普通难度黑翼之巢中击败奈法利安。","在普通难度黑翼之巢中击败奈法利安。")
pfCoA.imported[580210]=true; pfCoA.friendText[580210]=true
upsertQuestLoc("enUS",580211,"Path to Ascension: Normal: Ruins of Ahn'Qiraj","Defeat Ossirian the Unscarred in Ruins of Ahn'Qiraj on Normal Difficulty.","Defeat Ossirian the Unscarred in Ruins of Ahn'Qiraj on Normal Difficulty.")
upsertQuestLoc("zhCN",580211,"飞升之路：普通 - 安其拉废墟","在普通难度安其拉废墟中击败无疤者奥斯里安。","在普通难度安其拉废墟中击败无疤者奥斯里安。")
pfCoA.imported[580211]=true; pfCoA.friendText[580211]=true
upsertQuestLoc("enUS",580212,"Path to Ascension: Normal: Temple of Ahn'Qiraj","Defeat C'Thun in Temple of Ahn'Qiraj on Normal Difficulty.","Defeat C'Thun in Temple of Ahn'Qiraj on Normal Difficulty.")
upsertQuestLoc("zhCN",580212,"飞升之路：普通 - 安其拉神殿","在普通难度安其拉神殿中击败克苏恩。","在普通难度安其拉神殿中击败克苏恩。")
pfCoA.imported[580212]=true; pfCoA.friendText[580212]=true
upsertQuestLoc("enUS",580213,"Path to Ascension: Normal - Kel'thuzad","Defeat Normal - Kel'thuzad","Defeat Normal - Kel'thuzad")
upsertQuestLoc("zhCN",580213,"飞升之路：普通 - 克尔苏加德","击败普通难度克尔苏加德。","击败普通难度克尔苏加德。")
pfCoA.imported[580213]=true; pfCoA.friendText[580213]=true
upsertQuestLoc("enUS",580214,"Path to Ascension: Heroic - Ragnaros","Defeat Ragnaros in Molten Core on Heroic Difficulty.","Defeat Ragnaros in Molten Core on Heroic Difficulty.")
upsertQuestLoc("zhCN",580214,"飞升之路：英雄 - 拉格纳罗斯","在英雄难度熔火之心中击败拉格纳罗斯。","在英雄难度熔火之心中击败拉格纳罗斯。")
pfCoA.imported[580214]=true; pfCoA.friendText[580214]=true
upsertQuestLoc("enUS",580215,"Path to Ascension: Heroic - Onyxia (Vanilla)","Defeat Heroic - Onyxia (Vanilla)","Defeat Heroic - Onyxia (Vanilla)")
upsertQuestLoc("zhCN",580215,"飞升之路：英雄 - 奥妮克希亚（经典旧世）","击败英雄难度奥妮克希亚（经典旧世）。","击败英雄难度奥妮克希亚（经典旧世）。")
pfCoA.imported[580215]=true; pfCoA.friendText[580215]=true
upsertQuestLoc("enUS",580216,"Path to Ascension: Heroic - Nefarian","Defeat Nefarian in Blackwing Lair on Heroic Difficulty.","Defeat Nefarian in Blackwing Lair on Heroic Difficulty.")
upsertQuestLoc("zhCN",580216,"飞升之路：英雄 - 奈法利安","在英雄难度黑翼之巢中击败奈法利安。","在英雄难度黑翼之巢中击败奈法利安。")
pfCoA.imported[580216]=true; pfCoA.friendText[580216]=true
upsertQuestLoc("enUS",580217,"Path to Ascension: Heroic - Ossirian the Unscarred","Defeat Ossirian the Unscarred in Ruins of Ahn'Qiraj on Heroic Difficulty.","Defeat Ossirian the Unscarred in Ruins of Ahn'Qiraj on Heroic Difficulty.")
upsertQuestLoc("zhCN",580217,"飞升之路：英雄 - 无疤者奥斯里安","在英雄难度安其拉废墟中击败无疤者奥斯里安。","在英雄难度安其拉废墟中击败无疤者奥斯里安。")
pfCoA.imported[580217]=true; pfCoA.friendText[580217]=true
upsertQuestLoc("enUS",580218,"Path to Ascension: Heroic - C'thun","Defeat C'Thun in Temple of Ahn'Qiraj on Heroic Difficulty.","Defeat C'Thun in Temple of Ahn'Qiraj on Heroic Difficulty.")
upsertQuestLoc("zhCN",580218,"飞升之路：英雄 - 克苏恩","在英雄难度安其拉神殿中击败克苏恩。","在英雄难度安其拉神殿中击败克苏恩。")
pfCoA.imported[580218]=true; pfCoA.friendText[580218]=true
upsertQuestLoc("enUS",580219,"Path to Ascension: Heroic - Kel'thuzad","Defeat Heroic - Kel'thuzad","Defeat Heroic - Kel'thuzad")
upsertQuestLoc("zhCN",580219,"飞升之路：英雄 - 克尔苏加德","击败英雄难度克尔苏加德。","击败英雄难度克尔苏加德。")
pfCoA.imported[580219]=true; pfCoA.friendText[580219]=true
upsertQuestLoc("enUS",580220,"Path to Ascension: Mythic - Ragnaros","Defeat Ragnaros in Molten Core on Mythic Difficulty.","Defeat Ragnaros in Molten Core on Mythic Difficulty.")
upsertQuestLoc("zhCN",580220,"飞升之路：史诗 - 拉格纳罗斯","在史诗难度熔火之心中击败拉格纳罗斯。","在史诗难度熔火之心中击败拉格纳罗斯。")
pfCoA.imported[580220]=true; pfCoA.friendText[580220]=true
upsertQuestLoc("enUS",580221,"Path to Ascension: Mythic - Onyxia (Vanilla)","Defeat Mythic - Onyxia (Vanilla)","Defeat Mythic - Onyxia (Vanilla)")
upsertQuestLoc("zhCN",580221,"飞升之路：史诗 - 奥妮克希亚（经典旧世）","击败史诗难度奥妮克希亚（经典旧世）。","击败史诗难度奥妮克希亚（经典旧世）。")
pfCoA.imported[580221]=true; pfCoA.friendText[580221]=true
upsertQuestLoc("enUS",580222,"Path to Ascension: Mythic - Nefarian","Defeat Nefarian in Blackwing Lair on Mythic Difficulty.","Defeat Nefarian in Blackwing Lair on Mythic Difficulty.")
upsertQuestLoc("zhCN",580222,"飞升之路：史诗 - 奈法利安","在史诗难度黑翼之巢中击败奈法利安。","在史诗难度黑翼之巢中击败奈法利安。")
pfCoA.imported[580222]=true; pfCoA.friendText[580222]=true
upsertQuestLoc("enUS",580223,"Path to Ascension: Mythic - Ossirian the Unscarred","Defeat Ossirian the Unscarred in Ruins of Ahn'Qiraj on Mythic Difficulty.","Defeat Ossirian the Unscarred in Ruins of Ahn'Qiraj on Mythic Difficulty.")
upsertQuestLoc("zhCN",580223,"飞升之路：史诗 - 无疤者奥斯里安","在史诗难度安其拉废墟中击败无疤者奥斯里安。","在史诗难度安其拉废墟中击败无疤者奥斯里安。")
pfCoA.imported[580223]=true; pfCoA.friendText[580223]=true
upsertQuestLoc("enUS",580224,"Path to Ascension: Mythic - C'thun","Defeat C'Thun in Temple of Ahn'Qiraj on Mythic Difficulty.","Defeat C'Thun in Temple of Ahn'Qiraj on Mythic Difficulty.")
upsertQuestLoc("zhCN",580224,"飞升之路：史诗 - 克苏恩","在史诗难度安其拉神殿中击败克苏恩。","在史诗难度安其拉神殿中击败克苏恩。")
pfCoA.imported[580224]=true; pfCoA.friendText[580224]=true
upsertQuestLoc("enUS",580225,"Path to Ascension: Mythic - Kel'thuzad","Defeat Mythic - Kel'thuzad","Defeat Mythic - Kel'thuzad")
upsertQuestLoc("zhCN",580225,"飞升之路：史诗 - 克尔苏加德","击败史诗难度克尔苏加德。","击败史诗难度克尔苏加德。")
pfCoA.imported[580225]=true; pfCoA.friendText[580225]=true
upsertQuestLoc("enUS",580226,"Path to Ascension: Ascended - Ragnaros","Defeat Ragnaros in Molten Core on Ascended Difficulty.","Defeat Ragnaros in Molten Core on Ascended Difficulty.")
upsertQuestLoc("zhCN",580226,"飞升之路：飞升 - 拉格纳罗斯","在飞升难度的熔火之心中击败拉格纳罗斯。","在飞升难度的熔火之心中击败拉格纳罗斯。")
pfCoA.imported[580226]=true; pfCoA.friendText[580226]=true
upsertQuestLoc("enUS",580227,"Path to Ascension: Ascended - Nefarian","Defeat Nefarian in Blackwing Lair on Ascended Difficulty.","Defeat Nefarian in Blackwing Lair on Ascended Difficulty.")
upsertQuestLoc("zhCN",580227,"飞升之路：飞升 - 奈法利安","在飞升难度的黑翼之巢中击败奈法利安。","在飞升难度的黑翼之巢中击败奈法利安。")
pfCoA.imported[580227]=true; pfCoA.friendText[580227]=true
upsertQuestLoc("enUS",580228,"Path to Ascension: Ascended - Ossirian the Unscarred","Defeat Ossirian the Unscarred in Ruins of Ahn'Qiraj on Ascended Difficulty.","Defeat Ossirian the Unscarred in Ruins of Ahn'Qiraj on Ascended Difficulty.")
upsertQuestLoc("zhCN",580228,"飞升之路：飞升 - 无疤者奥斯里安","在飞升难度的安其拉废墟中击败无疤者奥斯里安。","在飞升难度的安其拉废墟中击败无疤者奥斯里安。")
pfCoA.imported[580228]=true; pfCoA.friendText[580228]=true
upsertQuestLoc("enUS",580229,"Path to Ascension: Ascended - C'thun","Defeat C'Thun in Temple of Ahn'Qiraj on Ascended Difficulty.","Defeat C'Thun in Temple of Ahn'Qiraj on Ascended Difficulty.")
upsertQuestLoc("zhCN",580229,"飞升之路：飞升 - 克苏恩","在飞升难度的安其拉神殿中击败克苏恩。","在飞升难度的安其拉神殿中击败克苏恩。")
pfCoA.imported[580229]=true; pfCoA.friendText[580229]=true
upsertQuestLoc("enUS",580230,"Path to Ascension: Ascended - Kel'thuzad","Defeat Ascended - Kel'thuzad","Defeat Ascended - Kel'thuzad")
upsertQuestLoc("zhCN",580230,"飞升之路：飞升 - 克尔苏加德","击败飞升难度的克尔苏加德。","击败飞升难度的克尔苏加德。")
pfCoA.imported[580230]=true; pfCoA.friendText[580230]=true
upsertQuestLoc("enUS",580231,"Path to Ascension: Normal: Karazhan","Defeat Prince Malchezaar in Karazhan on Normal Difficulty.","Defeat Prince Malchezaar in Karazhan on Normal Difficulty.")
upsertQuestLoc("zhCN",580231,"飞升之路：普通 - 卡拉赞","在普通难度的卡拉赞中击败玛克扎尔王子。","在普通难度的卡拉赞中击败玛克扎尔王子。")
pfCoA.imported[580231]=true; pfCoA.friendText[580231]=true
upsertQuestLoc("enUS",580232,"Path to Ascension: Normal: Gruul's Lair","Defeat Gruul the Dragonkiller in Gruul's Lair on Normal Difficulty.","Defeat Gruul the Dragonkiller in Gruul's Lair on Normal Difficulty.")
upsertQuestLoc("zhCN",580232,"飞升之路：普通 - 格鲁尔的巢穴","在普通难度的格鲁尔的巢穴中击败屠龙者格鲁尔。","在普通难度的格鲁尔的巢穴中击败屠龙者格鲁尔。")
pfCoA.imported[580232]=true; pfCoA.friendText[580232]=true
upsertQuestLoc("enUS",580233,"Path to Ascension: Normal: Magtheridon's Lair","Defeat Magtheridon in Magtheridon's Lair on Normal Difficulty.","Defeat Magtheridon in Magtheridon's Lair on Normal Difficulty.")
upsertQuestLoc("zhCN",580233,"飞升之路：普通 - 玛瑟里顿的巢穴","在普通难度的玛瑟里顿的巢穴中击败玛瑟里顿。","在普通难度的玛瑟里顿的巢穴中击败玛瑟里顿。")
pfCoA.imported[580233]=true; pfCoA.friendText[580233]=true
upsertQuestLoc("enUS",580234,"Path to Ascension: Normal: Serpentshrine Cavern","Defeat Lady Vashj in Serpentshrine Cavern on Normal Difficulty.","Defeat Lady Vashj in Serpentshrine Cavern on Normal Difficulty.")
upsertQuestLoc("zhCN",580234,"飞升之路：普通 - 毒蛇神殿","在普通难度的毒蛇神殿中击败瓦丝琪女士。","在普通难度的毒蛇神殿中击败瓦丝琪女士。")
pfCoA.imported[580234]=true; pfCoA.friendText[580234]=true
upsertQuestLoc("enUS",580235,"Path to Ascension: Normal: The Eye (Tempest Keep)","Defeat Kael'thas Sunstrider in The Eye on Normal Difficulty.","Defeat Kael'thas Sunstrider in The Eye on Normal Difficulty.")
upsertQuestLoc("zhCN",580235,"飞升之路：普通 - 风暴要塞","在普通难度的风暴要塞中击败凯尔萨斯·逐日者。","在普通难度的风暴要塞中击败凯尔萨斯·逐日者。")
pfCoA.imported[580235]=true; pfCoA.friendText[580235]=true
upsertQuestLoc("enUS",580236,"Path to Ascension: Normal: Zul'Aman","Defeat Zul'jin in Zul'Aman on Normal Difficulty.","Defeat Zul'jin in Zul'Aman on Normal Difficulty.")
upsertQuestLoc("zhCN",580236,"飞升之路：普通 - 祖阿曼","在普通难度的祖阿曼中击败祖尔金。","在普通难度的祖阿曼中击败祖尔金。")
pfCoA.imported[580236]=true; pfCoA.friendText[580236]=true
upsertQuestLoc("enUS",580237,"Path to Ascension: Normal: Battle for Mount Hyjal","Defeat Archimonde in Battle for Mount Hyjal on Normal Difficulty.","Defeat Archimonde in Battle for Mount Hyjal on Normal Difficulty.")
upsertQuestLoc("zhCN",580237,"飞升之路：普通 - 海加尔山之战","在普通难度的海加尔山之战中击败阿克蒙德。","在普通难度的海加尔山之战中击败阿克蒙德。")
pfCoA.imported[580237]=true; pfCoA.friendText[580237]=true
upsertQuestLoc("enUS",580238,"Path to Ascension: Normal: Black Temple","Defeat Illidan Stormrage in Black Temple on Normal Difficulty.","Defeat Illidan Stormrage in Black Temple on Normal Difficulty.")
upsertQuestLoc("zhCN",580238,"飞升之路：普通 - 黑暗神殿","在普通难度的黑暗神殿中击败伊利丹·怒风。","在普通难度的黑暗神殿中击败伊利丹·怒风。")
pfCoA.imported[580238]=true; pfCoA.friendText[580238]=true
upsertQuestLoc("enUS",580239,"Path to Ascension: Normal: Sunwell Plateau","Defeat Kil'jaeden in Sunwell Plateau on Normal Difficulty.","Defeat Kil'jaeden in Sunwell Plateau on Normal Difficulty.")
upsertQuestLoc("zhCN",580239,"飞升之路：普通 - 太阳之井高地","在普通难度的太阳之井高地中击败基尔加丹。","在普通难度的太阳之井高地中击败基尔加丹。")
pfCoA.imported[580239]=true; pfCoA.friendText[580239]=true
upsertQuestLoc("enUS",580240,"Path to Ascension: Heroic - Prince Malchezaar","Defeat Prince Malchezaar in Karazhan on Heroic Difficulty.","Defeat Prince Malchezaar in Karazhan on Heroic Difficulty.")
upsertQuestLoc("zhCN",580240,"飞升之路：英雄 - 玛克扎尔王子","在英雄难度的卡拉赞中击败玛克扎尔王子。","在英雄难度的卡拉赞中击败玛克扎尔王子。")
pfCoA.imported[580240]=true; pfCoA.friendText[580240]=true
upsertQuestLoc("enUS",580241,"Path to Ascension: Heroic - Gruul the Dragonkiller","Defeat Gruul the Dragonkiller in Gruul's Lair on Heroic Difficulty.","Defeat Gruul the Dragonkiller in Gruul's Lair on Heroic Difficulty.")
upsertQuestLoc("zhCN",580241,"飞升之路：英雄 - 屠龙者格鲁尔","在英雄难度的格鲁尔的巢穴中击败屠龙者格鲁尔。","在英雄难度的格鲁尔的巢穴中击败屠龙者格鲁尔。")
pfCoA.imported[580241]=true; pfCoA.friendText[580241]=true
upsertQuestLoc("enUS",580242,"Path to Ascension: Heroic - Magtheridon","Defeat Magtheridon in Magtheridon's Lair on Heroic Difficulty.","Defeat Magtheridon in Magtheridon's Lair on Heroic Difficulty.")
upsertQuestLoc("zhCN",580242,"飞升之路：英雄 - 玛瑟里顿","在英雄难度的玛瑟里顿的巢穴中击败玛瑟里顿。","在英雄难度的玛瑟里顿的巢穴中击败玛瑟里顿。")
pfCoA.imported[580242]=true; pfCoA.friendText[580242]=true
upsertQuestLoc("enUS",580243,"Path to Ascension: Heroic - Lady Vashj","Defeat Lady Vashj in Serpentshrine Cavern on Heroic Difficulty.","Defeat Lady Vashj in Serpentshrine Cavern on Heroic Difficulty.")
upsertQuestLoc("zhCN",580243,"飞升之路：英雄 - 瓦丝琪女士","在英雄难度的毒蛇神殿中击败瓦丝琪女士。","在英雄难度的毒蛇神殿中击败瓦丝琪女士。")
pfCoA.imported[580243]=true; pfCoA.friendText[580243]=true
upsertQuestLoc("enUS",580244,"Path to Ascension: Heroic - Kael'thas Sunstrider","Defeat Kael'thas Sunstrider in The Eye on Heroic Difficulty.","Defeat Kael'thas Sunstrider in The Eye on Heroic Difficulty.")
upsertQuestLoc("zhCN",580244,"飞升之路：英雄 - 凯尔萨斯·逐日者","在英雄难度的风暴要塞中击败凯尔萨斯·逐日者。","在英雄难度的风暴要塞中击败凯尔萨斯·逐日者。")
pfCoA.imported[580244]=true; pfCoA.friendText[580244]=true
upsertQuestLoc("enUS",580245,"Path to Ascension: Heroic - Zul'Jin","Defeat Zul'jin in Zul'Aman on Heroic Difficulty.","Defeat Zul'jin in Zul'Aman on Heroic Difficulty.")
upsertQuestLoc("zhCN",580245,"飞升之路：英雄 - 祖尔金","在英雄难度的祖阿曼中击败祖尔金。","在英雄难度的祖阿曼中击败祖尔金。")
pfCoA.imported[580245]=true; pfCoA.friendText[580245]=true
upsertQuestLoc("enUS",580246,"Path to Ascension: Heroic - Archimonde","Defeat Archimonde in Battle for Mount Hyjal on Heroic Difficulty.","Defeat Archimonde in Battle for Mount Hyjal on Heroic Difficulty.")
upsertQuestLoc("zhCN",580246,"飞升之路：英雄 - 阿克蒙德","在英雄难度的海加尔山之战中击败阿克蒙德。","在英雄难度的海加尔山之战中击败阿克蒙德。")
pfCoA.imported[580246]=true; pfCoA.friendText[580246]=true
upsertQuestLoc("enUS",580247,"Path to Ascension: Heroic - Illidan Stormrage","Defeat Illidan Stormrage in Black Temple on Heroic Difficulty.","Defeat Illidan Stormrage in Black Temple on Heroic Difficulty.")
upsertQuestLoc("zhCN",580247,"飞升之路：英雄 - 伊利丹·怒风","在英雄难度的黑暗神殿中击败伊利丹·怒风。","在英雄难度的黑暗神殿中击败伊利丹·怒风。")
pfCoA.imported[580247]=true; pfCoA.friendText[580247]=true
upsertQuestLoc("enUS",580248,"Path to Ascension: Heroic - Kil'Jaeden","Defeat Kil'jaeden in Sunwell Plateau on Heroic Difficulty.","Defeat Kil'jaeden in Sunwell Plateau on Heroic Difficulty.")
upsertQuestLoc("zhCN",580248,"飞升之路：英雄 - 基尔加丹","在英雄难度的太阳之井高地中击败基尔加丹。","在英雄难度的太阳之井高地中击败基尔加丹。")
pfCoA.imported[580248]=true; pfCoA.friendText[580248]=true
upsertQuestLoc("enUS",580249,"Path to Ascension: Mythic - Prince Malchezaar","Defeat Prince Malchezaar in Karazhan on Mythic Difficulty.","Defeat Prince Malchezaar in Karazhan on Mythic Difficulty.")
upsertQuestLoc("zhCN",580249,"飞升之路：史诗 - 玛克扎尔王子","在史诗难度的卡拉赞中击败玛克扎尔王子。","在史诗难度的卡拉赞中击败玛克扎尔王子。")
pfCoA.imported[580249]=true; pfCoA.friendText[580249]=true
upsertQuestLoc("enUS",580250,"Path to Ascension: Mythic - Gruul the Dragonkiller","Defeat Gruul the Dragonkiller in Gruul's Lair on Mythic Difficulty.","Defeat Gruul the Dragonkiller in Gruul's Lair on Mythic Difficulty.")
upsertQuestLoc("zhCN",580250,"飞升之路：史诗 - 屠龙者格鲁尔","在史诗难度的格鲁尔的巢穴中击败屠龙者格鲁尔。","在史诗难度的格鲁尔的巢穴中击败屠龙者格鲁尔。")
pfCoA.imported[580250]=true; pfCoA.friendText[580250]=true
upsertQuestLoc("enUS",580251,"Path to Ascension: Mythic - Magtheridon","Defeat Magtheridon in Magtheridon's Lair on Mythic Difficulty.","Defeat Magtheridon in Magtheridon's Lair on Mythic Difficulty.")
upsertQuestLoc("zhCN",580251,"飞升之路：史诗 - 玛瑟里顿","在史诗难度的玛瑟里顿的巢穴中击败玛瑟里顿。","在史诗难度的玛瑟里顿的巢穴中击败玛瑟里顿。")
pfCoA.imported[580251]=true; pfCoA.friendText[580251]=true
upsertQuestLoc("enUS",580252,"Path to Ascension: Mythic - Lady Vashj","Defeat Lady Vashj in Serpentshrine Cavern on Mythic Difficulty.","Defeat Lady Vashj in Serpentshrine Cavern on Mythic Difficulty.")
upsertQuestLoc("zhCN",580252,"飞升之路：史诗 - 瓦丝琪女士","在史诗难度的毒蛇神殿中击败瓦丝琪女士。","在史诗难度的毒蛇神殿中击败瓦丝琪女士。")
pfCoA.imported[580252]=true; pfCoA.friendText[580252]=true
upsertQuestLoc("enUS",580253,"Path to Ascension: Mythic - Kael'thas Sunstrider","Defeat Kael'thas Sunstrider in The Eye on Mythic Difficulty.","Defeat Kael'thas Sunstrider in The Eye on Mythic Difficulty.")
upsertQuestLoc("zhCN",580253,"飞升之路：史诗 - 凯尔萨斯·逐日者","在史诗难度的风暴要塞中击败凯尔萨斯·逐日者。","在史诗难度的风暴要塞中击败凯尔萨斯·逐日者。")
pfCoA.imported[580253]=true; pfCoA.friendText[580253]=true
upsertQuestLoc("enUS",580254,"Path to Ascension: Mythic - Zul'Jin","Defeat Zul'jin in Zul'Aman on Mythic Difficulty.","Defeat Zul'jin in Zul'Aman on Mythic Difficulty.")
upsertQuestLoc("zhCN",580254,"飞升之路：史诗 - 祖尔金","在史诗难度的祖阿曼中击败祖尔金。","在史诗难度的祖阿曼中击败祖尔金。")
pfCoA.imported[580254]=true; pfCoA.friendText[580254]=true
upsertQuestLoc("enUS",580255,"Path to Ascension: Mythic - Archimonde","Defeat Archimonde in Battle for Mount Hyjal on Mythic Difficulty.","Defeat Archimonde in Battle for Mount Hyjal on Mythic Difficulty.")
upsertQuestLoc("zhCN",580255,"飞升之路：史诗 - 阿克蒙德","在史诗难度的海加尔山之战中击败阿克蒙德。","在史诗难度的海加尔山之战中击败阿克蒙德。")
pfCoA.imported[580255]=true; pfCoA.friendText[580255]=true
upsertQuestLoc("enUS",580256,"Path to Ascension: Mythic - Illidan Stormrage","Defeat Illidan Stormrage in Black Temple on Mythic Difficulty.","Defeat Illidan Stormrage in Black Temple on Mythic Difficulty.")
upsertQuestLoc("zhCN",580256,"飞升之路：史诗 - 伊利丹·怒风","在史诗难度的黑暗神殿中击败伊利丹·怒风。","在史诗难度的黑暗神殿中击败伊利丹·怒风。")
pfCoA.imported[580256]=true; pfCoA.friendText[580256]=true
upsertQuestLoc("enUS",580257,"Path to Ascension: Mythic - Kil'Jaeden","Defeat Kil'jaeden in Sunwell Plateau on Mythic Difficulty.","Defeat Kil'jaeden in Sunwell Plateau on Mythic Difficulty.")
upsertQuestLoc("zhCN",580257,"飞升之路：史诗 - 基尔加丹","在史诗难度的太阳之井高地中击败基尔加丹。","在史诗难度的太阳之井高地中击败基尔加丹。")
pfCoA.imported[580257]=true; pfCoA.friendText[580257]=true
upsertQuestLoc("enUS",580258,"Path to Ascension: Ascended - Prince Malchezaar","Defeat Prince Malchezaar in Ascended Karazhan.","Defeat Prince Malchezaar in Ascended Karazhan.")
upsertQuestLoc("zhCN",580258,"飞升之路：飞升 - 玛克扎尔王子","在飞升难度的卡拉赞中击败玛克扎尔王子。","在飞升难度的卡拉赞中击败玛克扎尔王子。")
pfCoA.imported[580258]=true; pfCoA.friendText[580258]=true
upsertQuestLoc("enUS",580259,"Path to Ascension: Ascended - Gruul the Dragonkiller","Defeat Gruul the Dragonkiller in Ascended Gruul's Lair.","Defeat Gruul the Dragonkiller in Ascended Gruul's Lair.")
upsertQuestLoc("zhCN",580259,"飞升之路：飞升 - 屠龙者格鲁尔","在飞升难度的格鲁尔的巢穴中击败屠龙者格鲁尔。","在飞升难度的格鲁尔的巢穴中击败屠龙者格鲁尔。")
pfCoA.imported[580259]=true; pfCoA.friendText[580259]=true
upsertQuestLoc("enUS",580260,"Path to Ascension: Ascended - Magtheridon","Defeat Magtheridon in Ascended Magtheridon's Lair.","Defeat Magtheridon in Ascended Magtheridon's Lair.")
upsertQuestLoc("zhCN",580260,"飞升之路：飞升 - 玛瑟里顿","在飞升难度的玛瑟里顿的巢穴中击败玛瑟里顿。","在飞升难度的玛瑟里顿的巢穴中击败玛瑟里顿。")
pfCoA.imported[580260]=true; pfCoA.friendText[580260]=true
upsertQuestLoc("enUS",580261,"Path to Ascension: Ascended - Lady Vashj","Defeat Lady Vashj in Ascended Serpentshrine Cavern.","Defeat Lady Vashj in Ascended Serpentshrine Cavern.")
upsertQuestLoc("zhCN",580261,"飞升之路：飞升 - 瓦丝琪女士","在飞升难度的毒蛇神殿中击败瓦丝琪女士。","在飞升难度的毒蛇神殿中击败瓦丝琪女士。")
pfCoA.imported[580261]=true; pfCoA.friendText[580261]=true
upsertQuestLoc("enUS",580262,"Path to Ascension: Ascended - Kael'thas Sunstrider","Defeat Kael'thas Sunstrider in Ascended The Eye.","Defeat Kael'thas Sunstrider in Ascended The Eye.")
upsertQuestLoc("zhCN",580262,"飞升之路：飞升 - 凯尔萨斯·逐日者","在飞升难度的风暴要塞中击败凯尔萨斯·逐日者。","在飞升难度的风暴要塞中击败凯尔萨斯·逐日者。")
pfCoA.imported[580262]=true; pfCoA.friendText[580262]=true
upsertQuestLoc("enUS",580263,"Path to Ascension: Ascended - Zul'Jin","Defeat Zul'jin in Ascended Zul'Aman.","Defeat Zul'jin in Ascended Zul'Aman.")
upsertQuestLoc("zhCN",580263,"飞升之路：飞升 - 祖尔金","在飞升难度的祖阿曼中击败祖尔金。","在飞升难度的祖阿曼中击败祖尔金。")
pfCoA.imported[580263]=true; pfCoA.friendText[580263]=true
upsertQuestLoc("enUS",580264,"Path to Ascension: Ascended - Archimonde","Defeat Archimonde in Ascended Battle for Mount Hyjal.","Defeat Archimonde in Ascended Battle for Mount Hyjal.")
upsertQuestLoc("zhCN",580264,"飞升之路：飞升 - 阿克蒙德","在飞升难度的海加尔山之战中击败阿克蒙德。","在飞升难度的海加尔山之战中击败阿克蒙德。")
pfCoA.imported[580264]=true; pfCoA.friendText[580264]=true
upsertQuestLoc("enUS",580265,"Path to Ascension: Ascended - Illidan Stormrage","Defeat Illidan Stormrage in Ascended Black Temple.","Defeat Illidan Stormrage in Ascended Black Temple.")
upsertQuestLoc("zhCN",580265,"飞升之路：飞升 - 伊利丹·怒风","在飞升难度的黑暗神殿中击败伊利丹·怒风。","在飞升难度的黑暗神殿中击败伊利丹·怒风。")
pfCoA.imported[580265]=true; pfCoA.friendText[580265]=true
upsertQuestLoc("enUS",580266,"Path to Ascension: Ascended - Kil'Jaeden","Defeat Kil'jaeden in Ascended Sunwell Plateau.","Defeat Kil'jaeden in Ascended Sunwell Plateau.")
upsertQuestLoc("zhCN",580266,"飞升之路：飞升 - 基尔加丹","在飞升难度的太阳之井高地中击败基尔加丹。","在飞升难度的太阳之井高地中击败基尔加丹。")
pfCoA.imported[580266]=true; pfCoA.friendText[580266]=true
upsertQuestLoc("enUS",580267,"Path to Ascension: Enter The Manastorm!","Enter the Manastorm from the Dungeon Finder menu.","Enter the Manastorm from the Dungeon Finder menu.")
upsertQuestLoc("zhCN",580267,"飞升之路：进入法力风暴！","通过地下城查找器菜单进入法力风暴。","通过地下城查找器菜单进入法力风暴。")
pfCoA.imported[580267]=true; pfCoA.friendText[580267]=true
upsertQuestLoc("enUS",580268,"Path to Ascension: Manastorm Checkpoints","Defeat the first 5 levels of the Manastorm to unlock the level 6 checkpoint!","Defeat the first 5 levels of the Manastorm to unlock the level 6 checkpoint!")
upsertQuestLoc("zhCN",580268,"飞升之路：法力风暴检查点","通关法力风暴的前5层，解锁第6层检查点！","通关法力风暴的前5层，解锁第6层检查点！")
pfCoA.imported[580268]=true; pfCoA.friendText[580268]=true
upsertQuestLoc("enUS",580269,"Path to Ascension: Manastorm Level 50!","Defeat Manastorm Level 50.","Defeat Manastorm Level 50.")
upsertQuestLoc("zhCN",580269,"飞升之路：法力风暴第50层！","通关法力风暴第50层。","通关法力风暴第50层。")
pfCoA.imported[580269]=true; pfCoA.friendText[580269]=true
upsertQuestLoc("enUS",580270,"Path to Ascension: Manastorm Level 100!","Defeat Manastorm Level 100.","Defeat Manastorm Level 100.")
upsertQuestLoc("zhCN",580270,"飞升之路：法力风暴第100层！","通关法力风暴第100层。","通关法力风暴第100层。")
pfCoA.imported[580270]=true; pfCoA.friendText[580270]=true
upsertQuestLoc("enUS",580271,"Path to Ascension: Manastorm Level 500!","Defeat Manastorm Level 500.","Defeat Manastorm Level 500.")
upsertQuestLoc("zhCN",580271,"飞升之路：法力风暴第500层！","通关法力风暴第500层。","通关法力风暴第500层。")
pfCoA.imported[580271]=true; pfCoA.friendText[580271]=true
upsertQuestLoc("enUS",580272,"Path to Ascension: Manastorm Level 1000!","Defeat Manastorm Level 1000.","Defeat Manastorm Level 1000.")
upsertQuestLoc("zhCN",580272,"飞升之路：法力风暴第1000层！","通关法力风暴第1000层。","通关法力风暴第1000层。")
pfCoA.imported[580272]=true; pfCoA.friendText[580272]=true
upsertQuestLoc("enUS",580273,"Path to Ascension: Manastorm Interrupt Rod","Buy an |cffe6cc80|Hitem:339041|h[Interrupt Rod]|h|r from Cogsworth and add it to your Vanity Collection.","Buy an |cffe6cc80|Hitem:339041|h[Interrupt Rod]|h|r from Cogsworth and add it to your Vanity Collection.")
upsertQuestLoc("zhCN",580273,"飞升之路：法力风暴打断魔杖","从科格斯沃斯处购买|cffe6cc80|Hitem:339041|h[打断魔杖]|h|r，并将其添加到你的外观收藏中。","从科格斯沃斯处购买|cffe6cc80|Hitem:339041|h[打断魔杖]|h|r，并将其添加到你的外观收藏中。")
pfCoA.imported[580273]=true; pfCoA.friendText[580273]=true
upsertQuestLoc("enUS",580274,"Path to Ascension: Manastorm Cast While Moving","Buy the Millhouse Mobility Mixture from Cogsworth.","Buy the Millhouse Mobility Mixture from Cogsworth.")
upsertQuestLoc("zhCN",580274,"飞升之路：法力风暴移动施法","从科格斯沃斯处购买米尔豪斯机动合剂。","从科格斯沃斯处购买米尔豪斯机动合剂。")
pfCoA.imported[580274]=true; pfCoA.friendText[580274]=true
upsertQuestLoc("enUS",580275,"Path to Ascension: Manastorm Sprint Serum","Buy the Sprint Serum from Cogsworth!","Buy the Sprint Serum from Cogsworth!")
upsertQuestLoc("zhCN",580275,"飞升之路：法力风暴疾跑药剂","从科格斯沃斯处购买疾跑药剂！","从科格斯沃斯处购买疾跑药剂！")
pfCoA.imported[580275]=true; pfCoA.friendText[580275]=true
upsertQuestLoc("enUS",580276,"Path to Ascension: Manastorm Upgrades","Talk to Cogsworth and purchase the Hearty Heal Upgrade","Talk to Cogsworth and purchase the Hearty Heal Upgrade")
upsertQuestLoc("zhCN",580276,"飞升之路：法力风暴升级","与科格斯沃斯交谈并购买强效治疗升级。","与科格斯沃斯交谈并购买强效治疗升级。")
pfCoA.imported[580276]=true; pfCoA.friendText[580276]=true
upsertQuestLoc("enUS",580277,"Path to Ascension: Manastorm Healing","Use your |cffe6cc80|Hitem:254041|h[Endless Manastorm Potion]|h|r while inside the Manastorm.","Use your |cffe6cc80|Hitem:254041|h[Endless Manastorm Potion]|h|r while inside the Manastorm.")
upsertQuestLoc("zhCN",580277,"飞升之路：法力风暴治疗","在法力风暴中使用你的|cffe6cc80|Hitem:254041|h[无尽法力风暴药水]|h|r。","在法力风暴中使用你的|cffe6cc80|Hitem:254041|h[无尽法力风暴药水]|h|r。")
pfCoA.imported[580277]=true; pfCoA.friendText[580277]=true
upsertQuestLoc("enUS",580278,"Path to Ascension: Manastorm Defense","Use your |cffe6cc80|Hitem:254042|h[Milhouse's Magical Escape]|h|r to escape crowd control effects inside the Manastorm.","Use your |cffe6cc80|Hitem:254042|h[Milhouse's Magical Escape]|h|r to escape crowd control effects inside the Manastorm.")
upsertQuestLoc("zhCN",580278,"飞升之路：法力风暴防御","在法力风暴中使用你的|cffe6cc80|Hitem:254042|h[米尔豪斯的魔法逃脱]|h|r来摆脱群体控制效果。","在法力风暴中使用你的|cffe6cc80|Hitem:254042|h[米尔豪斯的魔法逃脱]|h|r来摆脱群体控制效果。")
pfCoA.imported[580278]=true; pfCoA.friendText[580278]=true
upsertQuestLoc("enUS",580279,"Path to Ascension: Full Active Manastorm Spells","Fill all 4 Active Manastorm Spell slots.","Fill all 4 Active Manastorm Spell slots.")
upsertQuestLoc("zhCN",580279,"飞升之路：装满法力风暴主动法术","填满全部4个法力风暴主动法术栏位。","填满全部4个法力风暴主动法术栏位。")
pfCoA.imported[580279]=true; pfCoA.friendText[580279]=true
upsertQuestLoc("enUS",580280,"Path to Ascension: Active Manastorm Spells","Slot your Interrupt Rod into your Active Manastorm Spells.","Slot your Interrupt Rod into your Active Manastorm Spells.")
upsertQuestLoc("zhCN",580280,"飞升之路：法力风暴主动法术","将你的打断魔杖装配到法力风暴主动法术栏位中。","将你的打断魔杖装配到法力风暴主动法术栏位中。")
pfCoA.imported[580280]=true; pfCoA.friendText[580280]=true
upsertQuestLoc("enUS",580281,"Path to Ascension: Gear Up for Gruul's Lair","Collect gear from Karazhan, Gruul's Lair, and Call Board Caches to reach item level 100.","Collect gear from Karazhan, Gruul's Lair, and Call Board Caches to reach item level 100.")
upsertQuestLoc("zhCN",580281,"飞升之路：备战格鲁尔的巢穴","通过卡拉赞、格鲁尔的巢穴和召唤布告板宝箱收集装备，使物品等级达到100。","通过卡拉赞、格鲁尔的巢穴和召唤布告板宝箱收集装备，使物品等级达到100。")
pfCoA.imported[580281]=true; pfCoA.friendText[580281]=true
upsertQuestLoc("enUS",580282,"Path to Ascension: Gear Up for Magtheridon's Lair","Collect gear from Magtheridon's Lair, Gruul's Lair, and Call Board Caches to reach item level 108.","Collect gear from Magtheridon's Lair, Gruul's Lair, and Call Board Caches to reach item level 108.")
upsertQuestLoc("zhCN",580282,"飞升之路：备战玛瑟里顿的巢穴","通过玛瑟里顿的巢穴、格鲁尔的巢穴和召唤布告板宝箱收集装备，使物品等级达到108。","通过玛瑟里顿的巢穴、格鲁尔的巢穴和召唤布告板宝箱收集装备，使物品等级达到108。")
pfCoA.imported[580282]=true; pfCoA.friendText[580282]=true
upsertQuestLoc("enUS",580283,"Path to Ascension: Gear Up for Mythic Dungeons","Collect gear from Serpentshrine Cavern, Magtheridon's Lair, and Call Board Caches to reach item level 114.","Collect gear from Serpentshrine Cavern, Magtheridon's Lair, and Call Board Caches to reach item level 114.")
upsertQuestLoc("zhCN",580283,"飞升之路：备战史诗地下城","通过毒蛇神殿、玛瑟里顿的巢穴和召唤布告板宝箱收集装备，使物品等级达到114。","通过毒蛇神殿、玛瑟里顿的巢穴和召唤布告板宝箱收集装备，使物品等级达到114。")
pfCoA.imported[580283]=true; pfCoA.friendText[580283]=true
upsertQuestLoc("enUS",580284,"Path to Ascension: Gear Up for Serpentshrine Cavern","Collect gear from Tempest Keep, Serpentshrine Cavern, and Call Board Caches to reach item level 116.","Collect gear from Tempest Keep, Serpentshrine Cavern, and Call Board Caches to reach item level 116.")
upsertQuestLoc("zhCN",580284,"飞升之路：备战毒蛇神殿","通过风暴要塞、毒蛇神殿和召唤布告板宝箱收集装备，使物品等级达到116。","通过风暴要塞、毒蛇神殿和召唤布告板宝箱收集装备，使物品等级达到116。")
pfCoA.imported[580284]=true; pfCoA.friendText[580284]=true
upsertQuestLoc("enUS",580285,"Path to Ascension: Gear Up for Tempest Keep","Collect gear from Mount Hyjal, Tempest Keep, and Call Board Caches to reach item level 134.","Collect gear from Mount Hyjal, Tempest Keep, and Call Board Caches to reach item level 134.")
upsertQuestLoc("zhCN",580285,"飞升之路：备战风暴要塞","通过海加尔山之战、风暴要塞和召唤布告板宝箱收集装备，使物品等级达到134。","通过海加尔山之战、风暴要塞和召唤布告板宝箱收集装备，使物品等级达到134。")
pfCoA.imported[580285]=true; pfCoA.friendText[580285]=true
upsertQuestLoc("enUS",580286,"Path to Ascension: Gear Up for Battle for Mount Hyjal","Collect gear from Call Board Caches, Mythic+ Dungeons, and Tempest Keep to reach item level 134.","Collect gear from Call Board Caches, Mythic+ Dungeons, and Tempest Keep to reach item level 134.")
upsertQuestLoc("zhCN",580286,"飞升之路：备战海加尔山之战","通过召唤布告板宝箱、史诗钥石地下城和风暴要塞收集装备，使物品等级达到134。","通过召唤布告板宝箱、史诗钥石地下城和风暴要塞收集装备，使物品等级达到134。")
pfCoA.imported[580286]=true; pfCoA.friendText[580286]=true
upsertQuestLoc("enUS",580287,"Path to Ascension: Gear Up for Black Temple","Collect gear from Call Board Caches, Mythic+ Dungeons, and Battle for Mount Hyjal to reach item level 136.","Collect gear from Call Board Caches, Mythic+ Dungeons, and Battle for Mount Hyjal to reach item level 136.")
upsertQuestLoc("zhCN",580287,"飞升之路：备战黑暗神殿","通过召唤布告板宝箱、史诗钥石地下城和海加尔山之战收集装备，使物品等级达到136。","通过召唤布告板宝箱、史诗钥石地下城和海加尔山之战收集装备，使物品等级达到136。")
pfCoA.imported[580287]=true; pfCoA.friendText[580287]=true
upsertQuestLoc("enUS",580288,"Path to Ascension: Gear Up for Zul'Aman","Collect gear from Call Board Caches and Manastorm to reach item level 124.","Collect gear from Call Board Caches and Manastorm to reach item level 124.")
upsertQuestLoc("zhCN",580288,"飞升之路：备战祖阿曼","通过召唤布告板宝箱和法力风暴收集装备，使物品等级达到124。","通过召唤布告板宝箱和法力风暴收集装备，使物品等级达到124。")
pfCoA.imported[580288]=true; pfCoA.friendText[580288]=true
upsertQuestLoc("enUS",580289,"Path to Ascension: Gear Up for Sunwell Plateau","Collect gear from Call Board Caches, Mythic+ Dungeons, and Black Temple to reach item level 145.","Collect gear from Call Board Caches, Mythic+ Dungeons, and Black Temple to reach item level 145.")
upsertQuestLoc("zhCN",580289,"飞升之路：备战太阳之井高地","通过召唤布告板宝箱、史诗钥石地下城和黑暗神殿收集装备，使物品等级达到145。","通过召唤布告板宝箱、史诗钥石地下城和黑暗神殿收集装备，使物品等级达到145。")
pfCoA.imported[580289]=true; pfCoA.friendText[580289]=true
upsertQuestLoc("enUS",580290,"Path to Ascension: Normal: Zul'Gurub","Defeat Hakkar in Zul'Gurub on Normal Difficulty.","Defeat Hakkar in Zul'Gurub on Normal Difficulty.")
upsertQuestLoc("zhCN",580290,"飞升之路：普通 - 祖尔格拉布","在普通难度下击败祖尔格拉布的哈卡。","在普通难度下击败祖尔格拉布的哈卡。")
pfCoA.imported[580290]=true; pfCoA.friendText[580290]=true
upsertQuestLoc("enUS",580291,"Path to Ascension: Heroic: Zul'Gurub","Defeat Hakkar in Zul'Gurub on Heroic Difficulty.","Defeat Hakkar in Zul'Gurub on Heroic Difficulty.")
upsertQuestLoc("zhCN",580291,"飞升之路：英雄 - 祖尔格拉布","在英雄难度下击败祖尔格拉布的哈卡。","在英雄难度下击败祖尔格拉布的哈卡。")
pfCoA.imported[580291]=true; pfCoA.friendText[580291]=true
upsertQuestLoc("enUS",580292,"Mythic: Hakkar","Defeat Hakkar in Zul'Gurub on Mythic Difficulty.","Defeat Hakkar in Zul'Gurub on Mythic Difficulty.")
upsertQuestLoc("zhCN",580292,"史诗：哈卡","在史诗难度下击败祖尔格拉布的哈卡。","在史诗难度下击败祖尔格拉布的哈卡。")
pfCoA.imported[580292]=true; pfCoA.friendText[580292]=true
upsertQuestLoc("enUS",580293,"Ascended: Hakkar","Defeat Hakkar in Zul'Gurub on Ascended Difficulty.","Defeat Hakkar in Zul'Gurub on Ascended Difficulty.")
upsertQuestLoc("zhCN",580293,"飞升：哈卡","在飞升难度下击败祖尔格拉布的哈卡。","在飞升难度下击败祖尔格拉布的哈卡。")
pfCoA.imported[580293]=true; pfCoA.friendText[580293]=true
upsertQuestLoc("enUS",580294,"Ascended: Onyxia (Vanilla)","Gear Up for Gruuls Lair","Gear Up for Gruuls Lair")
upsertQuestLoc("zhCN",580294,"飞升：奥妮克希亚（经典旧世）","备战格鲁尔的巢穴。","备战格鲁尔的巢穴。")
pfCoA.imported[580294]=true; pfCoA.friendText[580294]=true
upsertQuestLoc("enUS",580295,"Path to Ascension: Gear Up for Zul'Gurub","Collect gear from Normal and Heroic Dungeons, Call Board Caches, and Manastorm to reach item level 52.","Collect gear from Normal and Heroic Dungeons, Call Board Caches, and Manastorm to reach item level 52.")
upsertQuestLoc("zhCN",580295,"飞升之路：备战祖尔格拉布","通过普通和英雄地下城、召唤布告板宝箱以及法力风暴收集装备，使物品等级达到52。","通过普通和英雄地下城、召唤布告板宝箱以及法力风暴收集装备，使物品等级达到52。")
pfCoA.imported[580295]=true; pfCoA.friendText[580295]=true
upsertQuestLoc("enUS",580296,"Path to Ascension: Gear Up for Mythic Dungeons","Collect gear from Zul'Gurub, Heroic Dungeons, and Call Board Caches to reach an item level 58.","Collect gear from Zul'Gurub, Heroic Dungeons, and Call Board Caches to reach an item level 58.")
upsertQuestLoc("zhCN",580296,"飞升之路：备战史诗地下城","通过祖尔格拉布、英雄地下城和召唤布告板宝箱收集装备，使物品等级达到58。","通过祖尔格拉布、英雄地下城和召唤布告板宝箱收集装备，使物品等级达到58。")
pfCoA.imported[580296]=true; pfCoA.friendText[580296]=true
upsertQuestLoc("enUS",580297,"Path to Ascension: Gear Up for Molten Core","Collect gear from Molten Core, Mythic Dungeons, and callboard caches to gain a high enough item level so you can be ready to face Onyxia! Once you reach an item level of 62, you are ready for Onyxia's Lair.","Collect gear from Molten Core, Mythic Dungeons, and callboard caches to gain a high enough item level so you can be ready to face Onyxia! Once you reach an item level of 62, you are ready for Onyxia's Lair.")
upsertQuestLoc("zhCN",580297,"飞升之路：备战熔火之心","通过熔火之心、史诗地下城和召唤布告板宝箱收集装备，提升你的物品等级以做好直面奥妮克希亚的准备！一旦你的物品等级达到62，就可以踏入奥妮克希亚的巢穴了。","通过熔火之心、史诗地下城和召唤布告板宝箱收集装备，提升你的物品等级以做好直面奥妮克希亚的准备！一旦你的物品等级达到62，就可以踏入奥妮克希亚的巢穴了。")
pfCoA.imported[580297]=true; pfCoA.friendText[580297]=true
upsertQuestLoc("enUS",580298,"Path to Ascension: Gear Up for Onyxia's Lair","Collect gear from Molten Core, Mythic Dungeons, Call Board Caches, and Manastorm to reach item level 62.","Collect gear from Molten Core, Mythic Dungeons, Call Board Caches, and Manastorm to reach item level 62.")
upsertQuestLoc("zhCN",580298,"飞升之路：备战奥妮克希亚的巢穴","通过熔火之心、史诗地下城、召唤布告板宝箱和法力风暴收集装备，使物品等级达到62。","通过熔火之心、史诗地下城、召唤布告板宝箱和法力风暴收集装备，使物品等级达到62。")
pfCoA.imported[580298]=true; pfCoA.friendText[580298]=true
upsertQuestLoc("enUS",580299,"Path to Ascension: Gear Up for Blackwing Lair","Collect gear from Blackwing Lair, Onyxia's Lair, and Call Board Caches to reach item level 64.","Collect gear from Blackwing Lair, Onyxia's Lair, and Call Board Caches to reach item level 64.")
upsertQuestLoc("zhCN",580299,"飞升之路：备战黑翼之巢","通过黑翼之巢、奥妮克希亚的巢穴和召唤布告板宝箱收集装备，使物品等级达到64。","通过黑翼之巢、奥妮克希亚的巢穴和召唤布告板宝箱收集装备，使物品等级达到64。")
pfCoA.imported[580299]=true; pfCoA.friendText[580299]=true
upsertQuestLoc("enUS",580300,"Path to Ascension: Gear Up for Ruins of Ahn'Qiraj","Collect gear from Ruins of Ahn'Qiraj, Blackwing Lair, and Call Board Caches to reach item level 68.","Collect gear from Ruins of Ahn'Qiraj, Blackwing Lair, and Call Board Caches to reach item level 68.")
upsertQuestLoc("zhCN",580300,"飞升之路：备战安其拉废墟","通过安其拉废墟、黑翼之巢和召唤布告板宝箱收集装备，使物品等级达到68。","通过安其拉废墟、黑翼之巢和召唤布告板宝箱收集装备，使物品等级达到68。")
pfCoA.imported[580300]=true; pfCoA.friendText[580300]=true
upsertQuestLoc("enUS",580301,"Path to Ascension: Gear Up for Temple of Ahn'Qiraj","Collect gear from Temple of Ahn'Qiraj, Ruins of Ahn'Qiraj, and Call Board Caches to reach item level 70.","Collect gear from Temple of Ahn'Qiraj, Ruins of Ahn'Qiraj, and Call Board Caches to reach item level 70.")
upsertQuestLoc("zhCN",580301,"飞升之路：备战安其拉神殿","通过安其拉神殿、安其拉废墟和召唤布告板宝箱收集装备，使物品等级达到70。","通过安其拉神殿、安其拉废墟和召唤布告板宝箱收集装备，使物品等级达到70。")
pfCoA.imported[580301]=true; pfCoA.friendText[580301]=true
upsertQuestLoc("enUS",580302,"Path to Ascension: Gear Up for Naxxramas","Collect gear from Temple of Ahn'Qiraj and Call Board Caches to reach item level 76.","Collect gear from Temple of Ahn'Qiraj and Call Board Caches to reach item level 76.")
upsertQuestLoc("zhCN",580302,"飞升之路：备战纳克萨玛斯","通过安其拉神殿和召唤布告板宝箱收集装备，使物品等级达到76。","通过安其拉神殿和召唤布告板宝箱收集装备，使物品等级达到76。")
pfCoA.imported[580302]=true; pfCoA.friendText[580302]=true
upsertQuestLoc("enUS",580303,"Path to Ascension: Gear Up for Heroic Dungeons (TBC)","Collect gear from Heroic Dungeons and Call Board Caches to reach item level 92.","Collect gear from Heroic Dungeons and Call Board Caches to reach item level 92.")
upsertQuestLoc("zhCN",580303,"飞升之路：备战英雄地下城（TBC）","通过英雄地下城和召唤布告板宝箱收集装备，使物品等级达到92。","通过英雄地下城和召唤布告板宝箱收集装备，使物品等级达到92。")
pfCoA.imported[580303]=true; pfCoA.friendText[580303]=true
upsertQuestLoc("enUS",580304,"Path to Ascension: Gear Up for Karazhan","Collect gear from Karazhan, Heroic Dungeons, and Call Board Caches to reach item level 95.","Collect gear from Karazhan, Heroic Dungeons, and Call Board Caches to reach item level 95.")
upsertQuestLoc("zhCN",580304,"飞升之路：备战卡拉赞","通过卡拉赞、英雄地下城和召唤布告板宝箱收集装备，使物品等级达到95。","通过卡拉赞、英雄地下城和召唤布告板宝箱收集装备，使物品等级达到95。")
pfCoA.imported[580304]=true; pfCoA.friendText[580304]=true
upsertQuestLoc("enUS",580306,"Path to Ascension Wildcard: Basics","- Begin rolling spells and talents starting at level 10.  - Roll new spells every 2 levels and talents every level.","Roll random spells and talents as you level up. Wildcard Heroes roll a new spell every 2 levels and a new talent every level.")
upsertQuestLoc("zhCN",580306,"飞升之路（通配模式）：基础知识","- 从10级起开始随机抽取法术和天赋。$B- 每升2级随机获得一个新法术，每升1级随机获得一个新天赋。","在升级过程中随机抽取法术和天赋。通配模式英雄每升2级可随机获得一个新法术，每升1级可随机获得一个新天赋。")
pfCoA.imported[580306]=true; pfCoA.friendText[580306]=true
upsertQuestLoc("enUS",580307,"Path to Ascension Wildcard: Scroll of Fortune","- Visit Silas Darkmoon in your Capital City every 10 levels to receive Scrolls of Fortune.","Use Scrolls of Fortune to reroll spells and talents at various levels. Get more Scrolls of Fortune from Silas as you level up.")
upsertQuestLoc("zhCN",580307,"飞升之路（通配模式）：幸运卷轴","- 每升10级前往你所在的主城拜访希拉斯·暗月，领取幸运卷轴。","在不同等级使用幸运卷轴来重新抽取法术和天赋。随着你的等级提升，可从希拉斯处领取更多幸运卷轴。")
pfCoA.imported[580307]=true; pfCoA.friendText[580307]=true
upsertQuestLoc("enUS",580308,"Path to Ascension Wildcard: Scroll Buy Back","- After reaching max level, buy back any unspent Scrolls of Fortune by visiting Silas Darkmoon.","Purchase Scrolls of Fortune you have previously earned but not used. This option is available each time you prestige.")
upsertQuestLoc("zhCN",580308,"飞升之路（通配模式）：卷轴回购","- 达到满级后，前往拜访希拉斯·暗月，回购任何尚未消耗的幸运卷轴。","购买你此前获得但未曾使用过的幸运卷轴。每次进行声望挑战时，都可以重新使用此功能。")
pfCoA.imported[580308]=true; pfCoA.friendText[580308]=true
upsertQuestLoc("enUS",580309,"Path to Ascension Wildcard: Prestige","- Talk to Chromie to prestige your character and reset to level 1.","Prestiging resets your character’s level but retains progress. Unlock powerful rewards and try new builds each time you prestige.")
upsertQuestLoc("zhCN",580309,"飞升之路（通配模式）：声望挑战","- 与克罗米对话，对你的角色进行声望挑战并将等级重置为1级。","进行声望挑战会重置你的角色等级，但会保留你的进度。每次完成声望挑战都能解锁强力奖励，并尝试全新的流派构筑。")
pfCoA.imported[580309]=true; pfCoA.friendText[580309]=true
upsertQuestLoc("enUS",580310,"Path to Ascension Wildcard: Rapid Rerolling","- Open Character Advancement at max level to enable Rapid Rerolling mode.","Use Rapid Rerolling to quickly cycle through Scrolls of Fortune and find the spells and talents that best suit your build.")
upsertQuestLoc("zhCN",580310,"飞升之路（通配模式）：快速重随","- 满级后打开角色进阶界面，启用快速重随模式。","使用快速重随功能迅速轮换消耗幸运卷轴，找到最契合你构筑的法术与天赋。")
pfCoA.imported[580310]=true; pfCoA.friendText[580310]=true
upsertQuestLoc("enUS",580311,"Path to Ascension Wildcard: Rapid Reroll Full Builds","- Open the Hero Architect and select a Featured Build to use in Rapid Rerolling.","Use the Hero Architect to import Featured Builds into Rapid Rerolling mode. Featured Builds are optimized for rapid progression.")
upsertQuestLoc("zhCN",580311,"飞升之路（通配模式）：快速重随完整构筑","- 打开英雄构筑界面，选择一个精选流派用于快速重随。","通过英雄构筑界面将精选流派导入快速重随模式。精选流派均经过优化，助你高效推进游戏进度。")
pfCoA.imported[580311]=true; pfCoA.friendText[580311]=true
upsertQuestLoc("enUS",1660081,"Judging the Confessor","Slay Inquisitorial Confessor Konrad on Normal difficulty.","I have nothing to confess. Why do you keep beating me? I have nothing to confess, I swear...!$B$B<Another agonized scream, followed by a long silence. At last, he seems to register your presence.>$B$BThe Confessor. Kill him! I can't take any more... He's a torturer. A murderer. A monster worse than the creatures at his mercy.$B$BGive us peace. Get rid of him.")
upsertQuestLoc("zhCN",1660081,"审判忏悔者","在普通难度下击败审判忏悔者康拉德。","我没什么好忏悔的。你们为什么还要不停地折磨我？我发誓，我真的没什么好忏悔的……！$B$B<又是一声撕心裂肺的惨叫，随后是漫长的死寂。终于，他似乎察觉到了你的存在。>$B$B那个忏悔者。杀了他！我再也撑不下去了……他是个酷吏，是个刽子手，是个比他手下那些怪物还要可怕的恶魔。$B$B给我们一个解脱吧。除掉他。")
pfCoA.imported[1660081]=true; pfCoA.friendText[1660081]=true
upsertQuestLoc("enUS",1660088,"Vaults of Inquisition","Assemble a full party of five adventurers, descend into the perilous Vaults of Inquisition, and defeat the Presence of the Deceiver on Normal difficulty.","Something's wrong, wrong! Terribly wrong!$B$B<Clara the Mad wrings her clammy hands in a nervous frenzy.>$B$BThe door has opened again. The seal is broken. Could it have been my sisters? Impossible. I'm not going back to Northshire. No!$B$B<Clara the Mad's gaze pierces through you, wild, feverish.>$B$BYou do it! Silence the Voice! I’ll give you what little I have! They lied: “The Light will protect us,” they said. Ha! Now they're all dead. All of them! Except her. All but her!$B$B<Clara laughs to herself before her eyes drift into the void.>")
upsertQuestLoc("zhCN",1660088,"审判地窖","集结一支完整的五人冒险小队，深入危机四伏的审判地窖，并在普通难度下击败欺诈者之影。","不对劲，全都不对劲！大错特错了！$B$B<疯狂的克拉拉惊慌失措地紧绞着湿冷的双手。>$B$B那扇门又打开了。封印破碎了。会是我的姐妹们干的吗？不可能。我绝不回北郡去。绝不！$B$B<疯狂的克拉拉用狂乱而炽热的目光死死盯着你。>$B$B你去办这件事！让那个声音彻底闭嘴！我把我仅剩的东西都给你！他们骗了我们——“圣光会庇佑我们”，他们是这么说的。哈！现在他们全都死了。一个不剩！除了她。全都死了，只剩她一个！$B$B<克拉拉神经质地自顾自笑了起来，随后眼神涣散，望向虚无的远方。>")
pfCoA.imported[1660088]=true; pfCoA.friendText[1660088]=true
upsertQuestLoc("enUS",1903512,"Path to Ascension: Collection and Capitals","Open Character Advancement then click the Vanity tab.$BSearch for Scroll of Retreat or Filter by Known, click the scroll and hit Deliver Item!","Open Character Advancement then click the Vanity tab.$BSearch for Scroll of Retreat or Filter by Known, click the scroll and hit Deliver Item!")
upsertQuestLoc("zhCN",1903512,"飞升之路：收藏与主城","打开角色进阶界面，点击“外观”标签页。$B搜索“撤退卷轴”或按“已学会”筛选，点击该卷轴并点击“发送物品”！","打开角色进阶界面，点击“外观”标签页。$B搜索“撤退卷轴”或按“已学会”筛选，点击该卷轴并点击“发送物品”！")
pfCoA.imported[1903512]=true; pfCoA.friendText[1903512]=true
upsertQuestLoc("enUS",1903513,"Path to Ascension: Activating Mystic Scrolls","- Obtain a Mystic Enchanting Scroll by defeating enemies or trading other players.  - Interact with a Mystic Enchanting Altar found in your Capital City or in the World and select Enchant Scrolls tab.  - Activate a Mystic Scroll and apply it to an Active Enchant slot.","Mystic Enchanting Scrolls can be obtained by defeating enemies, found hidden throughout the world, or by trading other players.    Once obtained, visit a Mystic Enchanting Altar to apply a Mystic Scroll to gain its powers! Mystic Enchanting Altars can often be found summoned in Capital Cities, or you can venture into the world to visit one. Their locations are marked on the world map.    Mystic Enchants are key to unlocking your power as a Hero. Find Mystic Enchants that empower your spells or unlock whole new archetypes to increase your power.")
upsertQuestLoc("zhCN",1903513,"飞升之路：激活秘法卷轴","- 通过击败敌人或与其他玩家交易获得一张秘法附魔卷轴。$B- 与主城中或野外找到的秘法附魔祭坛互动，选择“附魔卷轴”标签页。$B- 激活一张秘法卷轴，并将其装配到激活附魔槽位中。","秘法附魔卷轴可以通过击败敌人、探索世界各处隐藏角落或与其他玩家交易获得。$B$B获得卷轴后，前往秘法附魔祭坛应用秘法卷轴，汲取其中的力量！主城中经常可以看到他人召唤出的秘法附魔祭坛，你也可以亲自踏入野外寻找它们，其位置均已标注在世界地图上。$B$B秘法附魔是你作为英雄解锁自身潜能的关键。去搜寻能够强化法术或开启全新流派的秘法附魔，大幅提升你的实力吧。")
pfCoA.imported[1903513]=true; pfCoA.friendText[1903513]=true
upsertQuestLoc("enUS",1903521,"Path to Ascension: Capital of the Horde!","Speak to High Overlord Saurfang in Orgrimmar.","Speak to High Overlord Saurfang in Orgrimmar.")
upsertQuestLoc("zhCN",1903521,"飞升之路：部落的主城！","与奥格瑞玛的萨鲁法尔大王交谈。","与奥格瑞玛的萨鲁法尔大王交谈。")
pfCoA.imported[1903521]=true; pfCoA.friendText[1903521]=true
upsertQuestLoc("enUS",1903522,"Path to Ascension: Capital of the Alliance!","Speak to Stephanie Turner in Stormwind.","Speak to Stephanie Turner in Stormwind.")
upsertQuestLoc("zhCN",1903522,"飞升之路：联盟的主城！","与暴风城的斯蒂芬妮·特纳交谈。","与暴风城的斯蒂芬妮·特纳交谈。")
pfCoA.imported[1903522]=true; pfCoA.friendText[1903522]=true
upsertQuestLoc("enUS",1903539,"Path to Ascension: Building Your Class Fantasy","Choose a featured level build in the Hero Architect or build your own.","Hit N, or click the scroll icon by your mini map to open up the Character Advancement Menu.  Click the Hero Architect tab near the bottom left of the menu.  Scroll through the various builds in the list to the right to find one that interests you or fits your class fantasy. You can change your build anytime, so have fun and pick something that stands out to you. If the build does not match your playstyle you can always repick.  Find a build you would like to play and select \"Choose This Build\" to activate it. You will immediately learn all the required spells and talents, and will automatically learn spells and talents as you level!  If you are experienced with Ascension, or would like to craft your build from scratch, you can select \"No, I'd like to pick abilities and talents myself.\"")
upsertQuestLoc("zhCN",1903539,"飞升之路：打造你的职业幻想","在英雄构筑中选择一个精选升级流派，或自行打造专属构筑。","按下 N 键，或点击小地图旁的卷轴图标打开角色进阶菜单。$B$B点击菜单左下角的“英雄构筑”标签页。$B$B浏览右侧列表中的各种流派，挑选一个让你感兴趣或契合你职业幻想的构筑。你可以随时更换流派，所以放轻松，选一个最吸引你的方案即可；如果玩起来不合心意，随时都能重新选择。$B$B找到心仪的流派后，点击“选择此构筑”即可激活。你会立即学会所有必需的法术和天赋，并在升级过程中自动学习后续法术与天赋！$B$B如果你已是资深冒险者，或是希望从零开始自由搭配，也可以选择“不，我想自己挑选技能和天赋。”")
pfCoA.imported[1903539]=true; pfCoA.friendText[1903539]=true
upsertQuestLoc("enUS",1903542,"Path to Ascension: Power of Professions","Visit a Beginner's Book of Artisans and learn a Profession.","Visit a Beginner's Book of Artisans and learn a Profession.")
upsertQuestLoc("zhCN",1903542,"飞升之路：专业技能的力量","拜访工匠入门之书并学习一项专业技能。","拜访工匠入门之书并学习一项专业技能。")
pfCoA.imported[1903542]=true; pfCoA.friendText[1903542]=true
upsertQuestLoc("enUS",1903546,"Path to Ascension: Report to the Flightmaster","Speak to Doras the Flightmaster at top of the tower next to the Ogrimmar Bank.","Speak to Doras the Flightmaster at top of the tower next to the Ogrimmar Bank.")
upsertQuestLoc("zhCN",1903546,"飞升之路：向飞行管理员报到","与奥格瑞玛银行旁高塔顶端的飞行管理员多拉斯交谈。","与奥格瑞玛银行旁高塔顶端的飞行管理员多拉斯交谈。")
pfCoA.imported[1903546]=true; pfCoA.friendText[1903546]=true
upsertQuestLoc("enUS",1903547,"Path to Ascension: Report to the Flightmaster","Head to the East Corner of the Trade District, then follow the ramp up, speak to Dungar Longdrink.","Head to the East Corner of the Trade District, then follow the ramp up, speak to Dungar Longdrink.")
upsertQuestLoc("zhCN",1903547,"飞升之路：向飞行管理员报到","前往贸易区东角，沿斜坡向上，与杜加尔·朗德瑞克交谈。","前往贸易区东角，沿斜坡向上，与杜加尔·朗德瑞克交谈。")
pfCoA.imported[1903547]=true; pfCoA.friendText[1903547]=true
upsertQuestLoc("enUS",1903554,"Path to Ascension: Faster Riding!","Talk to a Riding Trainer and learn Apprentice Riding.","Talk to a Riding Trainer and learn Apprentice Riding.")
upsertQuestLoc("zhCN",1903554,"飞升之路：疾驰如风！","与骑术训练师交谈并学习初级骑术。","与骑术训练师交谈并学习初级骑术。")
pfCoA.imported[1903554]=true; pfCoA.friendText[1903554]=true
upsertQuestLoc("enUS",1903555,"Path to Ascension: Faster Riding!","Learn Apprentice Riding Training. Speak to Randal Hunter at the Eastvale Logging Camp outside Stormwind in Elwynn Forest and select \"I seek to training to ride a steed.\"","Learn Apprentice Riding Training. Speak to Randal Hunter at the Eastvale Logging Camp outside Stormwind in Elwynn Forest and select \"I seek to training to ride a steed.\"")
upsertQuestLoc("zhCN",1903555,"飞升之路：疾驰如风！","学习初级骑术训练。与艾尔文森林暴风城外东谷伐木场的兰达尔·亨特交谈，并选择“我想学习骑乘骏马。”","学习初级骑术训练。与艾尔文森林暴风城外东谷伐木场的兰达尔·亨特交谈，并选择“我想学习骑乘骏马。”")
pfCoA.imported[1903555]=true; pfCoA.friendText[1903555]=true
upsertQuestLoc("enUS",1903569,"Path to Ascension: Pet Talents","Open Pet Talents by right clicking your Pet's portrait.$BLearn any Pet Talent.","Open Pet Talents by right clicking your Pet's portrait.$BLearn any Pet Talent.")
upsertQuestLoc("zhCN",1903569,"飞升之路：宠物天赋","右键点击你的宠物头像打开宠物天赋界面。$B学习任意一项宠物天赋。","右键点击你的宠物头像打开宠物天赋界面。$B学习任意一项宠物天赋。")
pfCoA.imported[1903569]=true; pfCoA.friendText[1903569]=true
upsertQuestLoc("enUS",1903600,"Path to Ascension: Daily Call Board Quests","Complete any Daily Call Board Quest","Visit the Call Board in your Capital City. Accept a Daily Call Board Quest and complete it!")
upsertQuestLoc("zhCN",1903600,"飞升之路：每日召唤布告板任务","完成任意一项每日召唤布告板任务。","前往你所在主城的召唤布告板，接取任意一项每日召唤布告板任务并完成它！")
pfCoA.imported[1903600]=true; pfCoA.friendText[1903600]=true
upsertQuestLoc("enUS",1903601,"Path to Ascension: PvP Progression Vendor","Speak to the PvP Progression Vendor","Speak to John \"Sailor\" Honor, the PvP Progression Vendor in Stormwind.")
upsertQuestLoc("zhCN",1903601,"飞升之路：PvP进度商人","与PvP进度商人交谈。","与暴风城的PvP进度商人“水手”约翰·霍诺交谈。")
pfCoA.imported[1903601]=true; pfCoA.friendText[1903601]=true
upsertQuestLoc("enUS",1903604,"Path to Ascension: PvP Progression Vendor","Speak to the PvP Progression Vendor","Speak to John \"Sailor\" Honor, the PvP Progression Vendor in Orgrimmar.")
upsertQuestLoc("zhCN",1903604,"飞升之路：PvP进度商人","与PvP进度商人交谈。","与奥格瑞玛的PvP进度商人“水手”约翰·霍诺交谈。")
pfCoA.imported[1903604]=true; pfCoA.friendText[1903604]=true
upsertQuestLoc("enUS",9302412,"Grave-Etched Tablet","Seek out Alessia in Deathknell.","I was asked to bring this to your attention, young one. It appears to be a slab of broken headstone gouged with barbarian war-runes, and the rage in them did not die with the one who carved them. It seems to be from Alessia, who teaches the barbarian's way in Deathknell. I wouldn't hesitate to read it before you continue your duties here.")
upsertQuestLoc("zhCN",9302412,"墓刻石板","在丧钟镇寻找阿莱西娅。","有人托我把这东西转交给你，年轻人。这看起来像是一块残破的墓碑石板，上面深深凿刻着野蛮人的战纹——而铭刻者倾注其中的怒火，似乎并未随着他的死去而熄灭。这应当是来自阿莱西娅的讯息，她就在丧钟镇传授野蛮人之道。在你继续履行此地的职责之前，最好立刻读一读它。")
pfCoA.imported[9302412]=true; pfCoA.friendText[9302412]=true
upsertQuestLoc("enUS",9302413,"Welcome to the Warband","Kill Mortimer and return back to your trainer.","Har! Har! Welcome, <name>. Glad you could join the Warband.  What is the Warband, you might be wondering? Considering your arrival, I would have assumed you'd already know. Well, little <class>, this is about to be a rude awakening.  The Warband is where all barbarians, brutes, and strongmen alike come together to compete to see who is the strongest, most brutal, and most powerful individual of them all.  That's the only way we can TRULY test our mettle. THIS IS IT! You may be new to this, but absolutely nobody will go easy on you.  Your first test will be the same as all the other rookies. There's an individual who has been mucking things up and spreading rumors just because they couldn't cut it and were denied access to the Warband.  They're known as Mortimer. Kill him, hahaha! I will reward you with a weapon well-suited for a noob like yourself if you are capable of such a task.  Come back to me alive, or die.")
upsertQuestLoc("zhCN",9302413,"欢迎加入战帮","击杀莫蒂默，然后返回你的训练师处复命。","哈！哈！欢迎你，$N。很高兴你能加入战帮。$B$B你或许在好奇，什么是战帮？看你找到这儿来的架势，我还以为你早就知道了呢。好吧，小$C，你马上就要迎来当头一棒了。$B$B战帮是所有野蛮人、莽夫和大力士齐聚一堂、相互较量的地方——在这里，我们要决出谁才是最强悍、最凶残、最有力量的人。$B$B只有这样，我们才能真正检验自己的胆色与实力。就是现在！也许你还是个新手，但在这里绝不会有人对你手下留情。$B$B你的第一场考验和所有菜鸟一样。有个家伙因为不够格而被战帮拒之门外，结果一直四处捣乱、散布谣言。$B$B那家伙名叫莫蒂默。去杀了他，哈哈哈！只要你能办成这件差事，我就奖给你一件正合你这种菜鸟胃口的武器。$B$B活着回来见我，否则就去死吧。")
pfCoA.imported[9302413]=true; pfCoA.friendText[9302413]=true
upsertQuestLoc("enUS",9302500,"Feathers for Fowl Play","Bring 10 Turkey Feathers to Gobbleton Featherby.","Turkeys everywhere, <name>! Bring me 10 Turkey Feathers and I will give you something to shoot back with.")
upsertQuestLoc("zhCN",9302500,"以羽还击","将10根火鸡羽毛交给戈布尔顿·费瑟比。","到处都是火鸡，$N！给我带10根火鸡羽毛来，我就会送你一件能用来反击的家伙事儿。")
pfCoA.imported[9302500]=true; pfCoA.friendText[9302500]=true
upsertQuestLoc("enUS",9302501,"A Hearty Harvest","Bring 20 Turkey Feathers to Gobbleton Featherby.","A hunter needs a full belly. Bring me 20 Turkey Feathers and I will share the feast.")
upsertQuestLoc("zhCN",9302501,"丰盛的收获","将20根火鸡羽毛交给戈布尔顿·费瑟比。","猎人可得吃饱肚子才行。给我带20根火鸡羽毛来，我就和你分享这顿盛宴。")
pfCoA.imported[9302501]=true; pfCoA.friendText[9302501]=true
upsertQuestLoc("enUS",9302502,"Dressed for the Hunt","Bring 50 Turkey Feathers to Gobbleton Featherby.","Look the part, <name>! 50 Turkey Feathers and you can pick a piece of proper pilgrim attire.")
upsertQuestLoc("zhCN",9302502,"盛装狩猎","将50根火鸡羽毛交给戈布尔顿·费瑟比。","打扮得像个样儿，$N！拿50根火鸡羽毛来，你就能挑选一件体面的感恩节行头。")
pfCoA.imported[9302502]=true; pfCoA.friendText[9302502]=true
upsertQuestLoc("enUS",9302503,"A Gobbler of Your Own","Bring 100 Turkey Feathers to Gobbleton Featherby.","This one never runs away. 100 Turkey Feathers and the little gobbler is yours.")
upsertQuestLoc("zhCN",9302503,"专属小火鸡","将100根火鸡羽毛交给戈布尔顿·费瑟比。","这只家伙绝不会逃跑。给我带100根火鸡羽毛来，这只小火鸡就归你了。")
pfCoA.imported[9302503]=true; pfCoA.friendText[9302503]=true
upsertQuestLoc("enUS",9302504,"Ride the Feathered Storm","Bring 300 Turkey Feathers to Gobbleton Featherby.","Only the finest hunters reach this far. 300 Turkey Feathers and you may choose a turkey to ride.")
upsertQuestLoc("zhCN",9302504,"驾驭羽翼风暴","将300根火鸡羽毛交给戈布尔顿·费瑟比。","只有最出色的猎手才能走到这一步。带300根火鸡羽毛来，你就可以挑选一匹火鸡坐骑。")
pfCoA.imported[9302504]=true; pfCoA.friendText[9302504]=true
