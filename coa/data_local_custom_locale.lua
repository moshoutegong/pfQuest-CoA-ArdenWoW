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
