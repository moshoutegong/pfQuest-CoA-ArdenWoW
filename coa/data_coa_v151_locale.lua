-- CoA v1.5.1+ bilingual locale patch (enUS + unified consistent zhCN).
-- Strictly preserves all existing pfQuest zhCN translations; only adds brand-new CoA entities.
pfCoA = pfCoA or {}
pfCoA.questAliases = pfCoA.questAliases or {}
pfCoA.npcAliases = pfCoA.npcAliases or {}
pfCoA.textZh = pfCoA.textZh or {}

-- Brand-new CoA quests (enUS + unified zhCN)
pfDB["quests"]["enUS"][1227]={["D"]="Slay the Felforged!",["O"]="Slay the Felforged!",["T"]="Death to the Felforged! (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1227]=nil end
pfDB["quests"]["zhCN"][1227]={["D"]="杀死魔能锻造者！",["O"]="杀死魔能锻造者！",["T"]="消灭魔能锻造者！（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1227]=nil end
pfDB["quests"]["enUS"][1228]={["D"]="Slay 3 players in 1v1 Honorable Combat in Feralas. You and your target must have Treasure Hunter: Dungeon active to receive kill credit.",["O"]="Slay 3 players in 1v1 Honorable Combat in Feralas. You and your target must have Treasure Hunter: Dungeon active to receive kill credit.",["T"]="Honorable Combat: Dungeon (High Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1228]=nil end
pfDB["quests"]["zhCN"][1228]={["D"]="在菲拉斯的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：地下城”才能获得击杀 credit。",["O"]="在菲拉斯的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：地下城”才能获得击杀 credit。",["T"]="荣誉战斗：地下城（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1228]=nil end
pfDB["quests"]["enUS"][1229]={["D"]="Slay 3 players in 1v1 Honorable Combat in Winterspring. You and your target must have Treasure Hunter: Zul'Gurub active to receive kill credit.",["O"]="Slay 3 players in 1v1 Honorable Combat in Winterspring. You and your target must have Treasure Hunter: Zul'Gurub active to receive kill credit.",["T"]="Honorable Combat: Zul'gurub (High Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1229]=nil end
pfDB["quests"]["zhCN"][1229]={["D"]="在冬泉谷的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：祖尔格拉布”才能获得击杀 credit。",["O"]="在冬泉谷的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：祖尔格拉布”才能获得击杀 credit。",["T"]="荣誉战斗：祖尔格拉布（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1229]=nil end
pfDB["quests"]["enUS"][1230]={["D"]="Slay 3 players in 1v1 Honorable Combat in Winterspring. You and your target must have Treasure Hunter: Molten Core active to receive kill credit.",["O"]="Slay 3 players in 1v1 Honorable Combat in Winterspring. You and your target must have Treasure Hunter: Molten Core active to receive kill credit.",["T"]="Honorable Combat: Molten Core (High Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1230]=nil end
pfDB["quests"]["zhCN"][1230]={["D"]="在冬泉谷的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：熔火之心”才能获得击杀 credit。",["O"]="在冬泉谷的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：熔火之心”才能获得击杀 credit。",["T"]="荣誉战斗：熔火之心（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1230]=nil end
pfDB["quests"]["enUS"][1231]={["D"]="Slay 3 players in 1v1 Honorable Combat in Winterspring. You and your target must have Treasure Hunter: Onyxia active to receive kill credit.",["O"]="Slay 3 players in 1v1 Honorable Combat in Winterspring. You and your target must have Treasure Hunter: Onyxia active to receive kill credit.",["T"]="Honorable Combat: Onyxia (High Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1231]=nil end
pfDB["quests"]["zhCN"][1231]={["D"]="在冬泉谷的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：奥妮克希亚”才能获得击杀 credit。",["O"]="在冬泉谷的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：奥妮克希亚”才能获得击杀 credit。",["T"]="荣誉战斗：奥妮克希亚（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1231]=nil end
pfDB["quests"]["enUS"][1232]={["D"]="Slay 3 players in 1v1 Honorable Combat in Western Plaguelands. You and your target must have Treasure Hunter: Blackwing Lair active to receive kill credit.",["O"]="Slay 3 players in 1v1 Honorable Combat in Western Plaguelands. You and your target must have Treasure Hunter: Blackwing Lair active to receive kill credit.",["T"]="Honorable Combat: Blackwing Lair (High Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1232]=nil end
pfDB["quests"]["zhCN"][1232]={["D"]="在西瘟疫之地的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：黑翼之巢”才能获得击杀 credit。",["O"]="在西瘟疫之地的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：黑翼之巢”才能获得击杀 credit。",["T"]="荣誉战斗：黑翼之巢（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1232]=nil end
pfDB["quests"]["enUS"][1233]={["D"]="Slay 3 players in 1v1 Honorable Combat in Western Plaguelands. You and your target must have Treasure Hunter: Ahn'Qiraj active to receive kill credit.",["O"]="Slay 3 players in 1v1 Honorable Combat in Western Plaguelands. You and your target must have Treasure Hunter: Ahn'Qiraj active to receive kill credit.",["T"]="Honorable Combat: Ahn'Qiraj (High Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1233]=nil end
pfDB["quests"]["zhCN"][1233]={["D"]="在西瘟疫之地的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：安其拉”才能获得击杀 credit。",["O"]="在西瘟疫之地的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：安其拉”才能获得击杀 credit。",["T"]="荣誉战斗：安其拉（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1233]=nil end
pfDB["quests"]["enUS"][1234]={["D"]="Slay 3 players in 1v1 Honorable Combat in Western Plaguelands. You and your target must have Treasure Hunter: Naxxramas active to receive kill credit.",["O"]="Slay 3 players in 1v1 Honorable Combat in Western Plaguelands. You and your target must have Treasure Hunter: Naxxramas active to receive kill credit.",["T"]="Honorable Combat: Naxxramas (High Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1234]=nil end
pfDB["quests"]["zhCN"][1234]={["D"]="在西瘟疫之地的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：纳克萨玛斯”才能获得击杀 credit。",["O"]="在西瘟疫之地的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：纳克萨玛斯”才能获得击杀 credit。",["T"]="荣誉战斗：纳克萨玛斯（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1234]=nil end
pfDB["quests"]["enUS"][17839]={["D"]="Bring the hides of Nytharos, Stormfang and Vaelthara to Torvald Greyfeather.",["O"]="Bring the hides of Nytharos, Stormfang and Vaelthara to Torvald Greyfeather.",["T"]="The Three Apex Hunts"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][17839]=nil end
pfDB["quests"]["zhCN"][17839]={["D"]="将尼萨罗斯、风暴之牙和瓦尔莎拉的兽皮带给托瓦尔德·灰羽。",["O"]="将尼萨罗斯、风暴之牙和瓦尔莎拉的兽皮带给托瓦尔德·灰羽。",["T"]="三场巅峰狩猎"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][17839]=nil end
pfDB["quests"]["enUS"][17844]={["D"]="Bring de hides of Nytharos, Stormfang and Vaelthara to Zul'khar.",["O"]="Bring de hides of Nytharos, Stormfang and Vaelthara to Zul'khar.",["T"]="The Three Apex Hunts"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][17844]=nil end
pfDB["quests"]["zhCN"][17844]={["D"]="把尼萨罗斯、风暴之牙和瓦尔莎拉的兽皮带给祖尔卡。",["O"]="把尼萨罗斯、风暴之牙和瓦尔莎拉的兽皮带给祖尔卡。",["T"]="三场巅峰狩猎"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][17844]=nil end
pfDB["quests"]["enUS"][175000]={["D"]="Find the stairs in the Stormwind Keep courtyard and speak with Lord Servin Darengar in the Petitioner's Chamber.",["O"]="Find the stairs in the Stormwind Keep courtyard and speak with Lord Servin Darengar in the Petitioner's Chamber.",["T"]="Pale Reach’s Calling"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175000]=nil end
pfDB["quests"]["zhCN"][175000]={["D"]="在暴风城要塞的庭院里找到阶梯，前往请愿者厅与瑟文·达伦加尔领主交谈。",["O"]="在暴风城要塞的庭院里找到阶梯，前往请愿者厅与瑟文·达伦加尔领主交谈。",["T"]="苍白边境的召唤"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175000]=nil end
pfDB["quests"]["enUS"][175001]={["D"]="Attend the gathering of the nobles.",["O"]="Attend the gathering of the nobles.",["T"]="The House of Nobles"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175001]=nil end
pfDB["quests"]["zhCN"][175001]={["D"]="出席贵族们的集会。",["O"]="出席贵族们的集会。",["T"]="贵族议会"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175001]=nil end
pfDB["quests"]["enUS"][175002]={["D"]="Report to Arathon Darengar at the Darengar Estate in Scadeald.",["O"]="Report to Arathon Darengar at the Darengar Estate in Scadeald.",["T"]="The Family Estate"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175002]=nil end
pfDB["quests"]["zhCN"][175002]={["D"]="前往斯卡德尔德的达伦加尔庄园，向阿拉松·达伦加尔报到。",["O"]="前往斯卡德尔德的达伦加尔庄园，向阿拉松·达伦加尔报到。",["T"]="家族庄园"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175002]=nil end
pfDB["quests"]["enUS"][175003]={["D"]="Find Arathon's Journal inside the Darengar Estate.",["O"]="Find Arathon's Journal inside the Darengar Estate.",["T"]="Graysky Justice"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175003]=nil end
pfDB["quests"]["zhCN"][175003]={["D"]="在达伦加尔庄园内找到阿拉松的日志。",["O"]="在达伦加尔庄园内找到阿拉松的日志。",["T"]="格雷斯基的正义"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175003]=nil end
pfDB["quests"]["enUS"][175004]={["D"]="Descend into the well at the Darengar Estate and investigate what lies hidden within.",["O"]="Descend into the well at the Darengar Estate and investigate what lies hidden within.",["T"]="Notes of a Conspiracy"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175004]=nil end
pfDB["quests"]["zhCN"][175004]={["D"]="下到达伦加尔庄园的水井深处，调查其中隐藏的事物。",["O"]="下到达伦加尔庄园的水井深处，调查其中隐藏的事物。",["T"]="阴谋手记"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175004]=nil end
pfDB["quests"]["enUS"][175005]={["D"]="Eliminate the Ealdir threat and uncover the plot they were hatching within the well of the Darengar Estate.",["O"]="Eliminate the Ealdir threat and uncover the plot they were hatching within the well of the Darengar Estate.",["T"]="To Believe In An Ideal Is To Be Willing To Betray It"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175005]=nil end
pfDB["quests"]["zhCN"][175005]={["D"]="消除艾尔迪尔人的威胁，并揭露他们在达伦加尔庄园水井中酝酿的阴谋。",["O"]="消除艾尔迪尔人的威胁，并揭露他们在达伦加尔庄园水井中酝酿的阴谋。",["T"]="信仰理想，便甘愿背叛它"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175005]=nil end
pfDB["quests"]["enUS"][175006]={["D"]="Report to Lady Serenya Coldmere in Graysky.",["O"]="Report to Lady Serenya Coldmere in Graysky.",["T"]="The Black Rook of Graysky"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175006]=nil end
pfDB["quests"]["zhCN"][175006]={["D"]="前往格雷斯基，向瑟蕾妮娅·冷泉女士报到。",["O"]="前往格雷斯基，向瑟蕾妮娅·冷泉女士报到。",["T"]="格雷斯基的黑堡"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175006]=nil end
pfDB["quests"]["enUS"][175007]={["D"]="Report to Sir Draewyn in the Graysky throne room.",["O"]="Report to Sir Draewyn in the Graysky throne room.",["T"]="Wounds, Scars, and Bleeding"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175007]=nil end
pfDB["quests"]["zhCN"][175007]={["D"]="前往格雷斯基王座厅，向德雷温爵士报到。",["O"]="前往格雷斯基王座厅，向德雷温爵士报到。",["T"]="创伤、疤痕与流血"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175007]=nil end
pfDB["quests"]["enUS"][175008]={["D"]="Travel to Graysky and deliver the goods to Durghain.",["O"]="Travel to Graysky and deliver the goods to Durghain.",["T"]="When the Days Grow Short"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175008]=nil end
pfDB["quests"]["zhCN"][175008]={["D"]="前往格雷斯基，将货物交给杜尔盖恩。",["O"]="前往格雷斯基，将货物交给杜尔盖恩。",["T"]="白昼渐短之时"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175008]=nil end
pfDB["quests"]["enUS"][175009]={["D"]="Report to Captain Amros Dhagor in Dunshire.",["O"]="Report to Captain Amros Dhagor in Dunshire.",["T"]="Aid for Dunshire"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175009]=nil end
pfDB["quests"]["zhCN"][175009]={["D"]="前往邓希尔，向阿姆罗斯·达戈尔队长报到。",["O"]="前往邓希尔，向阿姆罗斯·达戈尔队长报到。",["T"]="驰援邓希尔"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175009]=nil end
pfDB["quests"]["enUS"][175010]={["D"]="Report to Sergeant Windhelm at the Graysky Outpost on the Kingsway.",["O"]="Report to Sergeant Windhelm at the Graysky Outpost on the Kingsway.",["T"]="The Battle for the Kingsway"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175010]=nil end
pfDB["quests"]["zhCN"][175010]={["D"]="前往王者大道上的格雷斯基前哨，向温德海姆中士报到。",["O"]="前往王者大道上的格雷斯基前哨，向温德海姆中士报到。",["T"]="王者大道之战"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175010]=nil end
pfDB["quests"]["enUS"][175011]={["D"]="Report to Father Elroth in Cresthairn.",["O"]="Report to Father Elroth in Cresthairn.",["T"]="Aid for Cresthairn"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175011]=nil end
pfDB["quests"]["zhCN"][175011]={["D"]="前往克雷斯特海恩，向埃尔罗斯神父报到。",["O"]="前往克雷斯特海恩，向埃尔罗斯神父报到。",["T"]="驰援克雷斯特海恩"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175011]=nil end
pfDB["quests"]["enUS"][175012]={["D"]="Present yourself to Father Amrod at the Hallow Wind Hanging Abbey.",["O"]="Present yourself to Father Amrod at the Hallow Wind Hanging Abbey.",["T"]="Hallow Wind Hanging Abbey"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175012]=nil end
pfDB["quests"]["zhCN"][175012]={["D"]="前往悬空圣风修道院，向阿姆罗德神父报到。",["O"]="前往悬空圣风修道院，向阿姆罗德神父报到。",["T"]="悬空圣风修道院"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175012]=nil end
pfDB["quests"]["enUS"][175013]={["D"]="Challenge the initiates experiencing a crisis of faith to a duel to remind them of the Hallow Wind hierarchy.",["O"]="Challenge the initiates experiencing a crisis of faith to a duel to remind them of the Hallow Wind hierarchy.",["T"]="A Crisis of Faith"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175013]=nil end
pfDB["quests"]["zhCN"][175013]={["D"]="向陷入信仰危机的见习者发起决斗，让他们记起圣风的尊卑秩序。",["O"]="向陷入信仰危机的见习者发起决斗，让他们记起圣风的尊卑秩序。",["T"]="信仰危机"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175013]=nil end
pfDB["quests"]["enUS"][175014]={["D"]="Find the crusaders that Father Amrod sent to deal with the Troggs.",["O"]="Find the crusaders that Father Amrod sent to deal with the Troggs.",["T"]="The Crusaders of Hallow Wind"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175014]=nil end
pfDB["quests"]["zhCN"][175014]={["D"]="找到阿姆罗德神父派去对付穴居怪的十字军。",["O"]="找到阿姆罗德神父派去对付穴居怪的十字军。",["T"]="圣风十字军"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175014]=nil end
pfDB["quests"]["enUS"][175015]={["D"]="Defeat the troggs of Grimepit.",["O"]="Defeat the troggs of Grimepit.",["T"]="The Purge of Grimepit"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175015]=nil end
pfDB["quests"]["zhCN"][175015]={["D"]="击败污坑的穴居怪。",["O"]="击败污坑的穴居怪。",["T"]="肃清污坑"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175015]=nil end
pfDB["quests"]["enUS"][175016]={["D"]="Destroy idols of the Trogg faith in Grimepit.",["O"]="Destroy idols of the Trogg faith in Grimepit.",["T"]="The Cleansing of Grimepit"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175016]=nil end
pfDB["quests"]["zhCN"][175016]={["D"]="摧毁污坑中穴居怪信仰的神像。",["O"]="摧毁污坑中穴居怪信仰的神像。",["T"]="净化污坑"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175016]=nil end
pfDB["quests"]["enUS"][175017]={["D"]="Defeat Grime-King Augustus in Grimepit.",["O"]="Defeat Grime-King Augustus in Grimepit.",["T"]="Death to the Grime-King"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175017]=nil end
pfDB["quests"]["zhCN"][175017]={["D"]="在污坑击败污坑之王奥古斯都。",["O"]="在污坑击败污坑之王奥古斯都。",["T"]="污坑之王必须死"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175017]=nil end
pfDB["quests"]["enUS"][175018]={["D"]="Recover the stolen merchandise in Northern Elwynn, inside the Deepstone Cave.",["O"]="Recover the stolen merchandise in Northern Elwynn, inside the Deepstone Cave.",["T"]="Roadside Violence"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175018]=nil end
pfDB["quests"]["zhCN"][175018]={["D"]="在北艾尔文的深石洞窟中找回被抢的货物。",["O"]="在北艾尔文的深石洞窟中找回被抢的货物。",["T"]="路旁的暴行"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175018]=nil end
pfDB["quests"]["enUS"][175019]={["D"]="Defeat the bandits in Northern Elwynn hiding within the Deepstone Cave.",["O"]="Defeat the bandits in Northern Elwynn hiding within the Deepstone Cave.",["T"]="A Sword for the North"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175019]=nil end
pfDB["quests"]["zhCN"][175019]={["D"]="击败藏身于深石洞窟的北艾尔文强盗。",["O"]="击败藏身于深石洞窟的北艾尔文强盗。",["T"]="北境之剑"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175019]=nil end
pfDB["quests"]["enUS"][175020]={["D"]="Defeat the murlocs at the lake Landen in Northern Elwynn.",["O"]="Defeat the murlocs at the lake Landen in Northern Elwynn.",["T"]="Down from Shadewell"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175020]=nil end
pfDB["quests"]["zhCN"][175020]={["D"]="击败北艾尔文兰登湖的鱼人。",["O"]="击败北艾尔文兰登湖的鱼人。",["T"]="自影井而下"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175020]=nil end
pfDB["quests"]["enUS"][175021]={["D"]="Collect Hookweed plants at Lake Landen and deliver them to the wounded fisherman.",["O"]="Collect Hookweed plants at Lake Landen and deliver them to the wounded fisherman.",["T"]="Hookweed for the Wounded"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175021]=nil end
pfDB["quests"]["zhCN"][175021]={["D"]="在兰登湖采集钩草，交给受伤的渔夫。",["O"]="在兰登湖采集钩草，交给受伤的渔夫。",["T"]="为伤者采钩草"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175021]=nil end
pfDB["quests"]["enUS"][175022]={["D"]="Venture into the Petitioner's Chamber within Stormwind Keep and open Little Mickey's flask.",["O"]="Venture into the Petitioner's Chamber within Stormwind Keep and open Little Mickey's flask.",["T"]="White-Glove Mischief"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175022]=nil end
pfDB["quests"]["zhCN"][175022]={["D"]="潜入暴风城要塞内的请愿者厅，打开小米奇的水壶。",["O"]="潜入暴风城要塞内的请愿者厅，打开小米奇的水壶。",["T"]="白手套的恶作剧"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175022]=nil end
pfDB["quests"]["enUS"][175023]={["D"]="Defeat the gnolls at the Ironbough Mine and explore its tunnels in search of the missing miners.",["O"]="Defeat the gnolls at the Ironbough Mine and explore its tunnels in search of the missing miners.",["T"]="What the Mine Hides"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175023]=nil end
pfDB["quests"]["zhCN"][175023]={["D"]="击败铁枝矿洞的豺狼人，探索矿道，寻找失踪的矿工。",["O"]="击败铁枝矿洞的豺狼人，探索矿道，寻找失踪的矿工。",["T"]="矿洞深处的秘密"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175023]=nil end
pfDB["quests"]["enUS"][175024]={["D"]="Seek out the witch who lives in the crags above Dunshire, at the Lonely Shack, and ask for her help to reverse the miners' curse.",["O"]="Seek out the witch who lives in the crags above Dunshire, at the Lonely Shack, and ask for her help to reverse the miners' curse.",["T"]="The Witch's Aid"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175024]=nil end
pfDB["quests"]["zhCN"][175024]={["D"]="去邓希尔上方峭壁间的孤独小屋寻找那位女巫，请她帮忙解除矿工们所受的诅咒。",["O"]="去邓希尔上方峭壁间的孤独小屋寻找那位女巫，请她帮忙解除矿工们所受的诅咒。",["T"]="女巫之助"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175024]=nil end
pfDB["quests"]["enUS"][175025]={["D"]="Obtain Fey Dust from the sprites wandering around Dunshire. Shake the enchanted flowers to summon them.",["O"]="Obtain Fey Dust from the sprites wandering around Dunshire. Shake the enchanted flowers to summon them.",["T"]="Fey Dust"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175025]=nil end
pfDB["quests"]["zhCN"][175025]={["D"]="从邓希尔一带游荡的小精灵身上取得妖精之尘。摇动被施了魔法的花朵即可将它们召来。",["O"]="从邓希尔一带游荡的小精灵身上取得妖精之尘。摇动被施了魔法的花朵即可将它们召来。",["T"]="妖精之尘"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175025]=nil end
pfDB["quests"]["enUS"][175026]={["D"]="Test Beldred's potion on the gnolls in the mine. You will need to weaken them first.",["O"]="Test Beldred's potion on the gnolls in the mine. You will need to weaken them first.",["T"]="Soothing the Inner Gnoll"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175026]=nil end
pfDB["quests"]["zhCN"][175026]={["D"]="在矿洞里的豺狼人身上试验贝尔德雷德的药水。你需要先削弱它们。",["O"]="在矿洞里的豺狼人身上试验贝尔德雷德的药水。你需要先削弱它们。",["T"]="驯服内心豺狼"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175026]=nil end
pfDB["quests"]["enUS"][175027]={["D"]="Find a way to cross the magical barrier and reach the Gilded Vale. Once there, speak with Lady Amaranthe Naemyl.",["O"]="Find a way to cross the magical barrier and reach the Gilded Vale. Once there, speak with Lady Amaranthe Naemyl.",["T"]="Elven Magic"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175027]=nil end
pfDB["quests"]["zhCN"][175027]={["D"]="设法穿过那道魔法屏障，抵达镀金谷。到达后与阿玛兰瑟·奈米尔女士交谈。",["O"]="设法穿过那道魔法屏障，抵达镀金谷。到达后与阿玛兰瑟·奈米尔女士交谈。",["T"]="精灵魔法"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175027]=nil end
pfDB["quests"]["enUS"][175028]={["D"]="Gather the wheat needed to prepare the famous Dunshire Pie.",["O"]="Gather the wheat needed to prepare the famous Dunshire Pie.",["T"]="Dunshire’s Signature Pie"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175028]=nil end
pfDB["quests"]["zhCN"][175028]={["D"]="收集制作著名的邓希尔馅饼所需的小麦。",["O"]="收集制作著名的邓希尔馅饼所需的小麦。",["T"]="邓希尔招牌馅饼"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175028]=nil end
pfDB["quests"]["enUS"][175029]={["D"]="Activate the windmill to produce the flour needed for the famous Dunshire Pie.",["O"]="Activate the windmill to produce the flour needed for the famous Dunshire Pie.",["T"]="From Grain to Flour"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175029]=nil end
pfDB["quests"]["zhCN"][175029]={["D"]="启动风车，磨出制作著名的邓希尔馅饼所需的面粉。",["O"]="启动风车，磨出制作著名的邓希尔馅饼所需的面粉。",["T"]="谷粒成粉"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175029]=nil end
pfDB["quests"]["enUS"][175030]={["D"]="Obtain Dunshire eggs and Exquisite Windswept Milk from the Dunshire tavern.",["O"]="Obtain Dunshire eggs and Exquisite Windswept Milk from the Dunshire tavern.",["T"]="From Plot to Plate"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175030]=nil end
pfDB["quests"]["zhCN"][175030]={["D"]="从邓希尔酒馆取得邓希尔鸡蛋和上等风袭奶。",["O"]="从邓希尔酒馆取得邓希尔鸡蛋和上等风袭奶。",["T"]="田间到餐桌"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175030]=nil end
pfDB["quests"]["enUS"][175031]={["D"]="Wait for the Baker to finish preparing the famous Dunshire Pie.",["O"]="Wait for the Baker to finish preparing the famous Dunshire Pie.",["T"]="Sweet, Sweet Patience"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175031]=nil end
pfDB["quests"]["zhCN"][175031]={["D"]="等待面包师做好著名的邓希尔馅饼。",["O"]="等待面包师做好著名的邓希尔馅饼。",["T"]="甜蜜的耐心"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175031]=nil end
pfDB["quests"]["enUS"][175032]={["D"]="Find the magic amulet belonging to Darond, the Dunshire porter.",["O"]="Find the magic amulet belonging to Darond, the Dunshire porter.",["T"]="The Lost Medallion"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175032]=nil end
pfDB["quests"]["zhCN"][175032]={["D"]="找到邓希尔搬运工达隆德遗失的魔法护符。",["O"]="找到邓希尔搬运工达隆德遗失的魔法护符。",["T"]="遗失的徽章"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175032]=nil end
pfDB["quests"]["enUS"][175033]={["D"]="Pick up Darond's merchandise and pass through the cave to the Gilded Vale. Once there, head to the Namarien Sanctuary and find Haldin Greensong.",["O"]="Pick up Darond's merchandise and pass through the cave to the Gilded Vale. Once there, head to the Namarien Sanctuary and find Haldin Greensong.",["T"]="Cargo for Paradise"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175033]=nil end
pfDB["quests"]["zhCN"][175033]={["D"]="取走达隆德的货物，穿过洞穴前往镀金谷。到达后前往纳玛丽恩圣所，找到哈尔丁·绿歌。",["O"]="取走达隆德的货物，穿过洞穴前往镀金谷。到达后前往纳玛丽恩圣所，找到哈尔丁·绿歌。",["T"]="送往天堂的货物"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175033]=nil end
pfDB["quests"]["enUS"][175034]={["D"]="Kill the Scadeald Bears and bring their pelts to Jornan Thalor.",["O"]="Kill the Scadeald Bears and bring their pelts to Jornan Thalor.",["T"]="Ursine Rampage"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175034]=nil end
pfDB["quests"]["zhCN"][175034]={["D"]="杀死斯卡德尔德熊，把它们的毛皮带给约南·塔洛尔。",["O"]="杀死斯卡德尔德熊，把它们的毛皮带给约南·塔洛尔。",["T"]="熊群暴走"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175034]=nil end
pfDB["quests"]["enUS"][175035]={["D"]="Find clues to track Abellon and Cairn to discover what has become of them.",["O"]="Find clues to track Abellon and Cairn to discover what has become of them.",["T"]="Ideals Are Poison"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175035]=nil end
pfDB["quests"]["zhCN"][175035]={["D"]="寻找线索，追踪阿贝隆与凯恩，查明他们遭遇了什么。",["O"]="寻找线索，追踪阿贝隆与凯恩，查明他们遭遇了什么。",["T"]="理想是毒药"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175035]=nil end
pfDB["quests"]["enUS"][175036]={["D"]="Inspect the corpse next to Randec to disguise yourself as an Ealdir and infiltrate the Ealdmaine Caverns.",["O"]="Inspect the corpse next to Randec to disguise yourself as an Ealdir and infiltrate the Ealdmaine Caverns.",["T"]="Ealdmaine Caverns"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175036]=nil end
pfDB["quests"]["zhCN"][175036]={["D"]="检查兰德克身旁的尸体，伪装成艾尔迪尔混入艾尔德梅因洞窟。",["O"]="检查兰德克身旁的尸体，伪装成艾尔迪尔混入艾尔德梅因洞窟。",["T"]="艾尔德梅因洞窟"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175036]=nil end
pfDB["quests"]["enUS"][175037]={["D"]="Challenge Ealdir Aspirant to a duel and defeat them.",["O"]="Challenge Ealdir Aspirant to a duel and defeat them.",["T"]="The Ealdir Trial of Strength"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175037]=nil end
pfDB["quests"]["zhCN"][175037]={["D"]="向艾尔迪尔候选者发起决斗并击败他们。",["O"]="向艾尔迪尔候选者发起决斗并击败他们。",["T"]="艾尔迪尔的力量试炼"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175037]=nil end
pfDB["quests"]["enUS"][175038]={["D"]="Kill Chieftain Cragarn in the Ealdmaine mines and bring his head to Randec.",["O"]="Kill Chieftain Cragarn in the Ealdmaine mines and bring his head to Randec.",["T"]="The Price On A Head"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175038]=nil end
pfDB["quests"]["zhCN"][175038]={["D"]="在艾尔德梅因矿洞中杀死克拉加恩酋长，并把他的头带给兰德克。",["O"]="在艾尔德梅因矿洞中杀死克拉加恩酋长，并把他的头带给兰德克。",["T"]="人头的代价"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175038]=nil end
pfDB["quests"]["enUS"][175039]={["D"]="Find the key that opens Cairn's cage. To do so, defeat the Ealdir nearby.",["O"]="Find the key that opens Cairn's cage. To do so, defeat the Ealdir nearby.",["T"]="The Upright Brother"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175039]=nil end
pfDB["quests"]["zhCN"][175039]={["D"]="找到能打开凯恩牢笼的钥匙。为此，击败附近的艾尔迪尔。",["O"]="找到能打开凯恩牢笼的钥匙。为此，击败附近的艾尔迪尔。",["T"]="正直的兄弟"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175039]=nil end
pfDB["quests"]["enUS"][175040]={["D"]="Return to Aralia in Cresthairn and tell her what you have discovered about the fate of her sons.",["O"]="Return to Aralia in Cresthairn and tell her what you have discovered about the fate of her sons.",["T"]="Senseless Death, Shattered Hearts"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175040]=nil end
pfDB["quests"]["zhCN"][175040]={["D"]="回到克雷斯特海恩向阿拉莉娅复命，告诉她你查到的关于她两个儿子下落的真相。",["O"]="回到克雷斯特海恩向阿拉莉娅复命，告诉她你查到的关于她两个儿子下落的真相。",["T"]="死得无谓，心已破碎"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175040]=nil end
pfDB["quests"]["enUS"][175041]={["D"]="Bury Abellon's keepsake next to the grave of Noghan Dolmen at the Cresthairn cemetery.",["O"]="Bury Abellon's keepsake next to the grave of Noghan Dolmen at the Cresthairn cemetery.",["T"]="No Parent Should Bury Their Child"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175041]=nil end
pfDB["quests"]["zhCN"][175041]={["D"]="在克雷斯特海恩墓园，把阿贝隆的遗物埋到诺甘石棚的墓旁。",["O"]="在克雷斯特海恩墓园，把阿贝隆的遗物埋到诺甘石棚的墓旁。",["T"]="不该白发人送黑发人"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175041]=nil end
pfDB["quests"]["enUS"][175042]={["D"]="Defeat the undead prowling the crypts of the Cresthairn church.",["O"]="Defeat the undead prowling the crypts of the Cresthairn church.",["T"]="Noises Below"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175042]=nil end
pfDB["quests"]["zhCN"][175042]={["D"]="击败在克雷斯特海恩教堂地下墓室中游荡的亡灵。",["O"]="击败在克雷斯特海恩教堂地下墓室中游荡的亡灵。",["T"]="地下异响"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175042]=nil end
pfDB["quests"]["enUS"][175043]={["D"]="Find Alanna's tomb within the crypts of the Cresthairn Church.",["O"]="Find Alanna's tomb within the crypts of the Cresthairn Church.",["T"]="No Matter the Cost"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175043]=nil end
pfDB["quests"]["zhCN"][175043]={["D"]="在克雷斯特海恩教堂的墓室中找到阿兰娜的坟墓。",["O"]="在克雷斯特海恩教堂的墓室中找到阿兰娜的坟墓。",["T"]="不计任何代价"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175043]=nil end
pfDB["quests"]["enUS"][175044]={["D"]="Seek out Aisling at Cresthairn's inn.",["O"]="Seek out Aisling at Cresthairn's inn.",["T"]="The Singing Witch"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175044]=nil end
pfDB["quests"]["zhCN"][175044]={["D"]="到克雷斯特海恩的旅店找艾什琳。",["O"]="到克雷斯特海恩的旅店找艾什琳。",["T"]="歌唱的女巫"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175044]=nil end
pfDB["quests"]["enUS"][175045]={["D"]="Gain the blessing of three Scadeald witches.",["O"]="Gain the blessing of three Scadeald witches.",["T"]="Triple Blessing"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175045]=nil end
pfDB["quests"]["zhCN"][175045]={["D"]="获得三位斯卡德尔德女巫的祝福。",["O"]="获得三位斯卡德尔德女巫的祝福。",["T"]="三重祝福"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175045]=nil end
pfDB["quests"]["enUS"][175046]={["D"]="Catch Scadeald Trout for Shopkeeper Mercel.",["O"]="Catch Scadeald Trout for Shopkeeper Mercel.",["T"]="Catch of the Day: Trout"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175046]=nil end
pfDB["quests"]["zhCN"][175046]={["D"]="为店主默塞尔捕捉斯卡德尔德鳟鱼。",["O"]="为店主默塞尔捕捉斯卡德尔德鳟鱼。",["T"]="今日渔获：鳟鱼"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175046]=nil end
pfDB["quests"]["enUS"][175047]={["D"]="Eliminate the Ealdir within Jagged Cave.",["O"]="Eliminate the Ealdir within Jagged Cave.",["T"]="Clearing the Crossing"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175047]=nil end
pfDB["quests"]["zhCN"][175047]={["D"]="消灭锯齿洞窟内的艾尔迪尔。",["O"]="消灭锯齿洞窟内的艾尔迪尔。",["T"]="清剿渡口"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175047]=nil end
pfDB["quests"]["enUS"][175048]={["D"]="Venture into Nightweave Cave, defeat the Horned Ones, and close the Blackwood Rifts.",["O"]="Venture into Nightweave Cave, defeat the Horned Ones, and close the Blackwood Rifts.",["T"]="Where the Veil Wanes"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175048]=nil end
pfDB["quests"]["zhCN"][175048]={["D"]="进入夜织洞窟，击败长角者，并封上黑木裂隙。",["O"]="进入夜织洞窟，击败长角者，并封上黑木裂隙。",["T"]="帷幕渐薄之处"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175048]=nil end
pfDB["quests"]["enUS"][175049]={["D"]="Search for thick bandages among the first-aid supplies and tend to the wounded.",["O"]="Search for thick bandages among the first-aid supplies and tend to the wounded.",["T"]="Blood and Duty"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175049]=nil end
pfDB["quests"]["zhCN"][175049]={["D"]="在急救物资中找出厚绷带，救治伤员。",["O"]="在急救物资中找出厚绷带，救治伤员。",["T"]="血与职责"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175049]=nil end
pfDB["quests"]["enUS"][175050]={["D"]="Recover the insignias of the fallen soldiers in the surroundings of Frostmane Ambush.",["O"]="Recover the insignias of the fallen soldiers in the surroundings of Frostmane Ambush.",["T"]="Tokens of Sacrifice"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175050]=nil end
pfDB["quests"]["zhCN"][175050]={["D"]="在霜鬃伏击地一带找回阵亡士兵的徽记。",["O"]="在霜鬃伏击地一带找回阵亡士兵的徽记。",["T"]="牺牲的凭证"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175050]=nil end
pfDB["quests"]["enUS"][175051]={["D"]="Slay the Frostmane Ambushers that wander the Kingsway.",["O"]="Slay the Frostmane Ambushers that wander the Kingsway.",["T"]="Reclaiming the Kingsway"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175051]=nil end
pfDB["quests"]["zhCN"][175051]={["D"]="杀死在王者大道上游荡的霜鬃伏击者。",["O"]="杀死在王者大道上游荡的霜鬃伏击者。",["T"]="夺回王者大道"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175051]=nil end
pfDB["quests"]["enUS"][175052]={["D"]="Kill the Frostmane trolls within the ruins and cave of Zuramunda.",["O"]="Kill the Frostmane trolls within the ruins and cave of Zuramunda.",["T"]="Fangs of Zuramunda"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175052]=nil end
pfDB["quests"]["zhCN"][175052]={["D"]="杀死祖拉蒙达废墟与洞窟中的霜鬃巨魔。",["O"]="杀死祖拉蒙达废墟与洞窟中的霜鬃巨魔。",["T"]="祖拉蒙达之獠"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175052]=nil end
pfDB["quests"]["enUS"][175053]={["D"]="Obtain the master key and free the hostages within the Zuramunda cave.",["O"]="Obtain the master key and free the hostages within the Zuramunda cave.",["T"]="A Troll's Grim Mercy"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175053]=nil end
pfDB["quests"]["zhCN"][175053]={["D"]="取得万能钥匙，解救祖拉蒙达洞窟内的人质。",["O"]="取得万能钥匙，解救祖拉蒙达洞窟内的人质。",["T"]="巨魔的残酷仁慈"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175053]=nil end
pfDB["quests"]["enUS"][175054]={["D"]="Deliver Agramor's head to Lieutenant Frieren.",["O"]="Deliver Agramor's head to Lieutenant Frieren.",["T"]="War's True Ambition"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175054]=nil end
pfDB["quests"]["zhCN"][175054]={["D"]="将阿格拉莫尔的头颅交给弗里伦中尉。",["O"]="将阿格拉莫尔的头颅交给弗里伦中尉。",["T"]="战争的真实野心"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175054]=nil end
pfDB["quests"]["enUS"][175055]={["D"]="Contact Sister Sarah at the old watchtower.",["O"]="Contact Sister Sarah at the old watchtower.",["T"]="Shelter in the Watchtower"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175055]=nil end
pfDB["quests"]["zhCN"][175055]={["D"]="前往旧哨塔与莎拉修女联系。",["O"]="前往旧哨塔与莎拉修女联系。",["T"]="哨塔中的庇护"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175055]=nil end
pfDB["quests"]["enUS"][175056]={["D"]="Pray to the Light to bring comfort to the wounded and feed the bonfire by tossing in wooden logs.",["O"]="Pray to the Light to bring comfort to the wounded and feed the bonfire by tossing in wooden logs.",["T"]="Light’s Warmth"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175056]=nil end
pfDB["quests"]["zhCN"][175056]={["D"]="向圣光祈祷，为伤者带来慰藉，并向篝火中投入木柴。",["O"]="向圣光祈祷，为伤者带来慰藉，并向篝火中投入木柴。",["T"]="圣光的温暖"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175056]=nil end
pfDB["quests"]["enUS"][175057]={["D"]="Slay Alta'zin the Ascended at the Kharadol Bridge.",["O"]="Slay Alta'zin the Ascended at the Kharadol Bridge.",["T"]="The Beast When I Close My Eyes"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175057]=nil end
pfDB["quests"]["zhCN"][175057]={["D"]="在卡拉多尔桥击杀飞升者阿尔塔津。",["O"]="在卡拉多尔桥击杀飞升者阿尔塔津。",["T"]="闭眼时的野兽"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175057]=nil end
pfDB["quests"]["enUS"][175058]={["D"]="Collect the medical crates, weapons, and ammunition inside Kharadol Bridge.",["O"]="Collect the medical crates, weapons, and ammunition inside Kharadol Bridge.",["T"]="Kharadol Supplies"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175058]=nil end
pfDB["quests"]["zhCN"][175058]={["D"]="收集卡拉多尔桥内的医疗物资箱、武器与弹药。",["O"]="收集卡拉多尔桥内的医疗物资箱、武器与弹药。",["T"]="卡拉多尔补给"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175058]=nil end
pfDB["quests"]["enUS"][175059]={["D"]="Inform Sir Draewyn of all that has transpired.",["O"]="Inform Sir Draewyn of all that has transpired.",["T"]="The Hand Guiding the Frostmane"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175059]=nil end
pfDB["quests"]["zhCN"][175059]={["D"]="向德雷温爵士禀报一切经过。",["O"]="向德雷温爵士禀报一切经过。",["T"]="操纵霜鬃的黑手"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175059]=nil end
pfDB["quests"]["enUS"][175060]={["D"]="Set fire to the human and troll corpses around the Kingsway.",["O"]="Set fire to the human and troll corpses around the Kingsway.",["T"]="Cinders of Tragedy"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175060]=nil end
pfDB["quests"]["zhCN"][175060]={["D"]="焚烧王者大道沿途的人类与巨魔尸体。",["O"]="焚烧王者大道沿途的人类与巨魔尸体。",["T"]="悲剧的余烬"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175060]=nil end
pfDB["quests"]["enUS"][175061]={["D"]="Locate Scaidern Village, eliminate the Ealdir presence, and deliver their leader's head to Sir Draewyn.",["O"]="Locate Scaidern Village, eliminate the Ealdir presence, and deliver their leader's head to Sir Draewyn.",["T"]="Scaidern Village"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175061]=nil end
pfDB["quests"]["zhCN"][175061]={["D"]="找到斯凯德恩村，清除此地的艾尔迪尔，并将他们首领的头颅交给德雷温爵士。",["O"]="找到斯凯德恩村，清除此地的艾尔迪尔，并将他们首领的头颅交给德雷温爵士。",["T"]="斯凯德恩村"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175061]=nil end
pfDB["quests"]["enUS"][175062]={["D"]="Defeat the Dark Druids lurking by the river near Scaidern Village.",["O"]="Defeat the Dark Druids lurking by the river near Scaidern Village.",["T"]="Three Sisters Cry"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175062]=nil end
pfDB["quests"]["zhCN"][175062]={["D"]="击败潜伏在斯凯德恩村附近河边的黑暗德鲁伊。",["O"]="击败潜伏在斯凯德恩村附近河边的黑暗德鲁伊。",["T"]="三姐妹之泣"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175062]=nil end
pfDB["quests"]["enUS"][175063]={["D"]="Locate Galdaern Village, eliminate the Ealdir presence, and deliver their leader's head to Sir Draewyn.",["O"]="Locate Galdaern Village, eliminate the Ealdir presence, and deliver their leader's head to Sir Draewyn.",["T"]="Galdaern Village"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175063]=nil end
pfDB["quests"]["zhCN"][175063]={["D"]="找到加尔代恩村，清除此地的艾尔迪尔，并将他们首领的头颅交给德雷温爵士。",["O"]="找到加尔代恩村，清除此地的艾尔迪尔，并将他们首领的头颅交给德雷温爵士。",["T"]="加尔代恩村"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175063]=nil end
pfDB["quests"]["enUS"][175064]={["D"]="Collect boar meat from Daumor Peak.",["O"]="Collect boar meat from Daumor Peak.",["T"]="Gryphon Appetizer"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175064]=nil end
pfDB["quests"]["zhCN"][175064]={["D"]="从道莫尔峰收集野猪的肉。",["O"]="从道莫尔峰收集野猪的肉。",["T"]="狮鹫的开胃菜"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175064]=nil end
pfDB["quests"]["enUS"][175065]={["D"]="Clean the gryphon nests at Daumor Peak and collect the fallen feathers.",["O"]="Clean the gryphon nests at Daumor Peak and collect the fallen feathers.",["T"]="Nests and Feathers"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175065]=nil end
pfDB["quests"]["zhCN"][175065]={["D"]="清理道莫尔峰的狮鹫巢穴，并收集掉落的羽毛。",["O"]="清理道莫尔峰的狮鹫巢穴，并收集掉落的羽毛。",["T"]="巢穴与羽毛"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175065]=nil end
pfDB["quests"]["enUS"][175066]={["D"]="Mount Daarn the gryphon at Daumor Peak and fly over Scadeald.",["O"]="Mount Daarn the gryphon at Daumor Peak and fly over Scadeald.",["T"]="Upon Daarn's Wings"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175066]=nil end
pfDB["quests"]["zhCN"][175066]={["D"]="在道莫尔峰骑上名为达恩的狮鹫，飞越斯卡德尔德。",["O"]="在道莫尔峰骑上名为达恩的狮鹫，飞越斯卡德尔德。",["T"]="乘达恩之翼"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175066]=nil end
pfDB["quests"]["enUS"][175067]={["D"]="Speak with Ralda at the lonely house by Shadewell Lake.",["O"]="Speak with Ralda at the lonely house by Shadewell Lake.",["T"]="Her Dark Days"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175067]=nil end
pfDB["quests"]["zhCN"][175067]={["D"]="与影井湖畔孤屋中的拉尔达交谈。",["O"]="与影井湖畔孤屋中的拉尔达交谈。",["T"]="她的至暗时刻"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175067]=nil end
pfDB["quests"]["enUS"][175068]={["D"]="Slay 9 Shadewell Murloc Warriors and 5 Shadewell Murloc Augurs.",["O"]="Slay 9 Shadewell Murloc Warriors and 5 Shadewell Murloc Augurs.",["T"]="A Toll in Murloc Blood"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175068]=nil end
pfDB["quests"]["zhCN"][175068]={["D"]="杀死9名影井鱼人战士和5名影井鱼人占卜师。",["O"]="杀死9名影井鱼人战士和5名影井鱼人占卜师。",["T"]="以鱼人之血为代价"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175068]=nil end
pfDB["quests"]["enUS"][175069]={["D"]="Search for clues regarding Dorothy's whereabouts at the Shadewell Falls.",["O"]="Search for clues regarding Dorothy's whereabouts at the Shadewell Falls.",["T"]="They Grabbed Her By The Ankle"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175069]=nil end
pfDB["quests"]["zhCN"][175069]={["D"]="在影井瀑布搜寻多萝西下落的线索。",["O"]="在影井瀑布搜寻多萝西下落的线索。",["T"]="他们抓住了她的脚踝"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175069]=nil end
pfDB["quests"]["enUS"][175070]={["D"]="Deal with the kobold threat in the vicinity of Shadewell.",["O"]="Deal with the kobold threat in the vicinity of Shadewell.",["T"]="A Toll in Kobold Blood"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175070]=nil end
pfDB["quests"]["zhCN"][175070]={["D"]="解决影井一带的狗头人威胁。",["O"]="解决影井一带的狗头人威胁。",["T"]="以狗头人之血为代价"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175070]=nil end
pfDB["quests"]["enUS"][175071]={["D"]="Search for clues regarding Dorothy's whereabouts within the Shadewell Cave.",["O"]="Search for clues regarding Dorothy's whereabouts within the Shadewell Cave.",["T"]="The Kobolds Have Her"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175071]=nil end
pfDB["quests"]["zhCN"][175071]={["D"]="在影井洞窟中搜寻多萝西下落的线索。",["O"]="在影井洞窟中搜寻多萝西下落的线索。",["T"]="狗头人抓走了她"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175071]=nil end
pfDB["quests"]["enUS"][175072]={["D"]="Confront Rothfuss, Dorothy's father, at Windswept Watch.",["O"]="Confront Rothfuss, Dorothy's father, at Windswept Watch.",["T"]="That Monster, My Husband"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175072]=nil end
pfDB["quests"]["zhCN"][175072]={["D"]="到风袭哨塔质问多萝西的父亲罗斯弗斯。",["O"]="到风袭哨塔质问多萝西的父亲罗斯弗斯。",["T"]="那个怪物，我的丈夫"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175072]=nil end
pfDB["quests"]["enUS"][175073]={["D"]="Speak with Cheese Master Almo in Shadewell Village.",["O"]="Speak with Cheese Master Almo in Shadewell Village.",["T"]="Graysky's Cheese Platter"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175073]=nil end
pfDB["quests"]["zhCN"][175073]={["D"]="与影井村的奶酪大师阿尔莫交谈。",["O"]="与影井村的奶酪大师阿尔莫交谈。",["T"]="格雷斯基的奶酪拼盘"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175073]=nil end
pfDB["quests"]["enUS"][175074]={["D"]="Fill buckets with fresh milk from the Windswept cows.",["O"]="Fill buckets with fresh milk from the Windswept cows.",["T"]="Windswept Milk"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175074]=nil end
pfDB["quests"]["zhCN"][175074]={["D"]="从风袭的奶牛身上挤满几桶鲜奶。",["O"]="从风袭的奶牛身上挤满几桶鲜奶。",["T"]="风袭鲜奶"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175074]=nil end
pfDB["quests"]["enUS"][175075]={["D"]="Gather Fresh Mold from the Windswept Cave.",["O"]="Gather Fresh Mold from the Windswept Cave.",["T"]="Windswept Mold"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175075]=nil end
pfDB["quests"]["zhCN"][175075]={["D"]="从风袭洞窟采集新鲜霉菌。",["O"]="从风袭洞窟采集新鲜霉菌。",["T"]="风袭霉菌"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175075]=nil end
pfDB["quests"]["enUS"][175076]={["D"]="Shear the Windswept sheep and collect bundles of wool.",["O"]="Shear the Windswept sheep and collect bundles of wool.",["T"]="To Shear and Return with Wool"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175076]=nil end
pfDB["quests"]["zhCN"][175076]={["D"]="为风袭的绵羊剪毛，收集成捆的羊毛。",["O"]="为风袭的绵羊剪毛，收集成捆的羊毛。",["T"]="剪毛归来"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175076]=nil end
pfDB["quests"]["enUS"][175077]={["D"]="Slay the Highwind wolves and their alpha, Skymaw.",["O"]="Slay the Highwind wolves and their alpha, Skymaw.",["T"]="Windswept Alpha Wolf"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175077]=nil end
pfDB["quests"]["zhCN"][175077]={["D"]="杀死高风狼群，以及它们的头狼天喉。",["O"]="杀死高风狼群，以及它们的头狼天喉。",["T"]="风袭头狼"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175077]=nil end
pfDB["quests"]["enUS"][175078]={["D"]="Visit Arathel's camp at the foot of the tower, on the embankment.",["O"]="Visit Arathel's camp at the foot of the tower, on the embankment.",["T"]="Arathel’s Camp"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175078]=nil end
pfDB["quests"]["zhCN"][175078]={["D"]="前往塔脚下堤岸旁的阿拉塞尔营地。",["O"]="前往塔脚下堤岸旁的阿拉塞尔营地。",["T"]="阿拉塞尔的营地"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175078]=nil end
pfDB["quests"]["enUS"][175079]={["D"]="Defeat the Blackrock orc warriors besieging the Fortress of Andraste from the rear.",["O"]="Defeat the Blackrock orc warriors besieging the Fortress of Andraste from the rear.",["T"]="Broad, Generous Backs"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175079]=nil end
pfDB["quests"]["zhCN"][175079]={["D"]="从后方击败围攻安德拉斯特要塞的黑石兽人战士。",["O"]="从后方击败围攻安德拉斯特要塞的黑石兽人战士。",["T"]="宽厚的后背"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175079]=nil end
pfDB["quests"]["enUS"][175080]={["D"]="Destroy the Blackrock orc siege engines.",["O"]="Destroy the Blackrock orc siege engines.",["T"]="Blackrock Catapults"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175080]=nil end
pfDB["quests"]["zhCN"][175080]={["D"]="摧毁黑石兽人的攻城器械。",["O"]="摧毁黑石兽人的攻城器械。",["T"]="黑石投石车"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175080]=nil end
pfDB["quests"]["enUS"][175081]={["D"]="Look for Ketheric Sadson, the Master of the Hunt of Andraste's Stronghold, in the nearby woodlands.",["O"]="Look for Ketheric Sadson, the Master of the Hunt of Andraste's Stronghold, in the nearby woodlands.",["T"]="Victors' Hunger"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175081]=nil end
pfDB["quests"]["zhCN"][175081]={["D"]="在附近的林地中寻找安德拉斯特要塞的狩猎大师凯瑟里克·萨德森。",["O"]="在附近的林地中寻找安德拉斯特要塞的狩猎大师凯瑟里克·萨德森。",["T"]="胜利者的饥饿"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175081]=nil end
pfDB["quests"]["enUS"][175082]={["D"]="Collect yak meat from the forest of the Crooked Hills to feed the soldiers of the stronghold.",["O"]="Collect yak meat from the forest of the Crooked Hills to feed the soldiers of the stronghold.",["T"]="Yak Hunt"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175082]=nil end
pfDB["quests"]["zhCN"][175082]={["D"]="在崎岖丘陵的森林中收集牦牛肉，以供养要塞的士兵。",["O"]="在崎岖丘陵的森林中收集牦牛肉，以供养要塞的士兵。",["T"]="猎取牦牛"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175082]=nil end
pfDB["quests"]["enUS"][175083]={["D"]="Locate the High Elves at the spring and secure a supply of enchanted water.",["O"]="Locate the High Elves at the spring and secure a supply of enchanted water.",["T"]="Ask Not The Elves For Advice"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175083]=nil end
pfDB["quests"]["zhCN"][175083]={["D"]="找到泉水旁的高等精灵，取得一批魔法之水。",["O"]="找到泉水旁的高等精灵，取得一批魔法之水。",["T"]="莫向精灵求忠告"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175083]=nil end
pfDB["quests"]["enUS"][175084]={["D"]="Fill the amphora with enchanted water, defeat the spring's guardian spirit, and carry it back to Andraste's Stronghold to heal the wounded soldiers.",["O"]="Fill the amphora with enchanted water, defeat the spring's guardian spirit, and carry it back to Andraste's Stronghold to heal the wounded soldiers.",["T"]="Amphora From The Spring"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175084]=nil end
pfDB["quests"]["zhCN"][175084]={["D"]="用魔法之水装满陶瓮，击败泉水的守护之灵，再把它带回安德拉斯特要塞治愈受伤的士兵。",["O"]="用魔法之水装满陶瓮，击败泉水的守护之灵，再把它带回安德拉斯特要塞治愈受伤的士兵。",["T"]="泉中陶瓮"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175084]=nil end
pfDB["quests"]["enUS"][175085]={["D"]="Challenge the newly arrived recruits at Andraste's Stronghold to a duel.",["O"]="Challenge the newly arrived recruits at Andraste's Stronghold to a duel.",["T"]="A Harsh Lesson"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175085]=nil end
pfDB["quests"]["zhCN"][175085]={["D"]="向安德拉斯特要塞新到的士兵发起决斗。",["O"]="向安德拉斯特要塞新到的士兵发起决斗。",["T"]="残酷的一课"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175085]=nil end
pfDB["quests"]["enUS"][175086]={["D"]="Locate the SI:7 agents in the outskirts of Fort Kerebor.",["O"]="Locate the SI:7 agents in the outskirts of Fort Kerebor.",["T"]="Shadows of Kerebor"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175086]=nil end
pfDB["quests"]["zhCN"][175086]={["D"]="在凯雷博尔堡垒外郊找到军情七处的特工。",["O"]="在凯雷博尔堡垒外郊找到军情七处的特工。",["T"]="凯雷博尔的阴影"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175086]=nil end
pfDB["quests"]["enUS"][175087]={["D"]="Slip into Fort Kerebor and eliminate Stable Master Weevil, Butcher Eigor, and Warlock Karegor.",["O"]="Slip into Fort Kerebor and eliminate Stable Master Weevil, Butcher Eigor, and Warlock Karegor.",["T"]="The Three of Kerebor"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175087]=nil end
pfDB["quests"]["zhCN"][175087]={["D"]="潜入凯雷博尔堡垒，除掉兽栏管理员维维尔、屠夫艾戈尔和术士卡雷戈尔。",["O"]="潜入凯雷博尔堡垒，除掉兽栏管理员维维尔、屠夫艾戈尔和术士卡雷戈尔。",["T"]="凯雷博尔三害"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175087]=nil end
pfDB["quests"]["enUS"][175088]={["D"]="Kill the Blackrock Champion Kurgan in the bastion of Fort Kerebor.",["O"]="Kill the Blackrock Champion Kurgan in the bastion of Fort Kerebor.",["T"]="Kerebor's Glue"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175088]=nil end
pfDB["quests"]["zhCN"][175088]={["D"]="在凯雷博尔堡垒的棱堡中杀死黑石勇士库尔甘。",["O"]="在凯雷博尔堡垒的棱堡中杀死黑石勇士库尔甘。",["T"]="凯雷博尔的黏合剂"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175088]=nil end
pfDB["quests"]["enUS"][175089]={["D"]="Defeat the Blackrock ambushers lurking within the Shadewell.",["O"]="Defeat the Blackrock ambushers lurking within the Shadewell.",["T"]="Ambush in Shadewell"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175089]=nil end
pfDB["quests"]["zhCN"][175089]={["D"]="击败潜伏在影井中的黑石伏击者。",["O"]="击败潜伏在影井中的黑石伏击者。",["T"]="影井伏击"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175089]=nil end
pfDB["quests"]["enUS"][175090]={["D"]="Return to Commander Moore at Andraste's Fortress.",["O"]="Return to Commander Moore at Andraste's Fortress.",["T"]="In Time to Avert Tragedy"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175090]=nil end
pfDB["quests"]["zhCN"][175090]={["D"]="回到安德拉斯特要塞，向指挥官摩尔复命。",["O"]="回到安德拉斯特要塞，向指挥官摩尔复命。",["T"]="及时阻止悲剧"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175090]=nil end
pfDB["quests"]["enUS"][175091]={["D"]="Find Darvin in the ruins outside the walls of the stronghold.",["O"]="Find Darvin in the ruins outside the walls of the stronghold.",["T"]="When the Horns Blew"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175091]=nil end
pfDB["quests"]["zhCN"][175091]={["D"]="在要塞城墙外的废墟中找到达文。",["O"]="在要塞城墙外的废墟中找到达文。",["T"]="号角响起之时"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175091]=nil end
pfDB["quests"]["enUS"][175092]={["D"]="Defeat the Dark Iron dwarves near Andraste's Stronghold and uncover their plans. Collect their notes, then piece them together to decipher their plans.",["O"]="Defeat the Dark Iron dwarves near Andraste's Stronghold and uncover their plans. Collect their notes, then piece them together to decipher their plans.",["T"]="Dark Iron Dwarf"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175092]=nil end
pfDB["quests"]["zhCN"][175092]={["D"]="击败安德拉斯特要塞附近的黑铁矮人，弄清他们的图谋。收集他们留下的笔记，再将其拼合整理，以破解他们的计划。",["O"]="击败安德拉斯特要塞附近的黑铁矮人，弄清他们的图谋。收集他们留下的笔记，再将其拼合整理，以破解他们的计划。",["T"]="黑铁矮人"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175092]=nil end
pfDB["quests"]["enUS"][175093]={["D"]="Inform Senator Barin Redstone in Ironforge.",["O"]="Inform Senator Barin Redstone in Ironforge.",["T"]="Notify the Senator"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175093]=nil end
pfDB["quests"]["zhCN"][175093]={["D"]="通知铁炉堡的参议员巴林·红石。",["O"]="通知铁炉堡的参议员巴林·红石。",["T"]="通知参议员"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175093]=nil end
pfDB["quests"]["enUS"][175094]={["D"]="Find Meredyl Sunheart in the Gilded Vale and ensure she is safe.",["O"]="Find Meredyl Sunheart in the Gilded Vale and ensure she is safe.",["T"]="The Danger Lurking in the Woods"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175094]=nil end
pfDB["quests"]["zhCN"][175094]={["D"]="在镀金谷找到梅瑞迪尔·日心，并确认她平安无事。",["O"]="在镀金谷找到梅瑞迪尔·日心，并确认她平安无事。",["T"]="林中潜伏的危机"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175094]=nil end
pfDB["quests"]["enUS"][175095]={["D"]="Gather Belorite flowers for Meredyl Sunheart in the Gilded Vale.",["O"]="Gather Belorite flowers for Meredyl Sunheart in the Gilded Vale.",["T"]="Belorite Sprites"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175095]=nil end
pfDB["quests"]["zhCN"][175095]={["D"]="在镀金谷为梅瑞迪尔·日心采集贝洛莱特花。",["O"]="在镀金谷为梅瑞迪尔·日心采集贝洛莱特花。",["T"]="贝洛莱特妖精"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175095]=nil end
pfDB["quests"]["enUS"][175096]={["D"]="Use the Namarien Crystal to pacify Furious Treants and then find Cauranos.",["O"]="Use the Namarien Crystal to pacify Furious Treants and then find Cauranos.",["T"]="Anger Not Easily Appeased"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175096]=nil end
pfDB["quests"]["zhCN"][175096]={["D"]="使用纳玛丽恩水晶安抚愤怒树人，然后找到考拉诺斯。",["O"]="使用纳玛丽恩水晶安抚愤怒树人，然后找到考拉诺斯。",["T"]="难平的怒火"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175096]=nil end
pfDB["quests"]["enUS"][175097]={["D"]="Slay the Blood Elf Magisters and destroy their Demonic Crystals in the Gilded Vale.",["O"]="Slay the Blood Elf Magisters and destroy their Demonic Crystals in the Gilded Vale.",["T"]="A Debt They Can Only Repay With Their Lives"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175097]=nil end
pfDB["quests"]["zhCN"][175097]={["D"]="在镀金谷杀死血精灵魔导师，摧毁他们的恶魔水晶。",["O"]="在镀金谷杀死血精灵魔导师，摧毁他们的恶魔水晶。",["T"]="以命偿债"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175097]=nil end
pfDB["quests"]["enUS"][175098]={["D"]="Use the Druidic Amber to heal the wounded Dryads in the Gilded Vale.",["O"]="Use the Druidic Amber to heal the wounded Dryads in the Gilded Vale.",["T"]="Amber for the Dryads"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175098]=nil end
pfDB["quests"]["zhCN"][175098]={["D"]="使用德鲁伊琥珀治疗镀金谷中受伤的树妖。",["O"]="使用德鲁伊琥珀治疗镀金谷中受伤的树妖。",["T"]="树妖的琥珀"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175098]=nil end
pfDB["quests"]["enUS"][175099]={["D"]="Return to Lady Amaranthe Naemyl and warn her about the threat beneath the forest.",["O"]="Return to Lady Amaranthe Naemyl and warn her about the threat beneath the forest.",["T"]="All A Distraction"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175099]=nil end
pfDB["quests"]["zhCN"][175099]={["D"]="回到阿玛兰瑟·奈米尔女士身边，警告她森林之下潜藏的威胁。",["O"]="回到阿玛兰瑟·奈米尔女士身边，警告她森林之下潜藏的威胁。",["T"]="全是障眼法"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175099]=nil end
pfDB["quests"]["enUS"][175100]={["D"]="Dive into the lake beneath the Sanctuary, find the submerged entrance, and enter the Chambers of Erdaya.",["O"]="Dive into the lake beneath the Sanctuary, find the submerged entrance, and enter the Chambers of Erdaya.",["T"]="The Chambers of Erdaya"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175100]=nil end
pfDB["quests"]["zhCN"][175100]={["D"]="潜入圣所之下的湖泊，找到水下的入口，进入厄尔达娅之厅。",["O"]="潜入圣所之下的湖泊，找到水下的入口，进入厄尔达娅之厅。",["T"]="厄尔达娅之厅"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175100]=nil end
pfDB["quests"]["enUS"][175101]={["D"]="Slay the cultists of The Family within the Chambers of Erdaya.",["O"]="Slay the cultists of The Family within the Chambers of Erdaya.",["T"]="A Cult Within the Embassy"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175101]=nil end
pfDB["quests"]["zhCN"][175101]={["D"]="杀死厄尔达娅之厅内家族的教徒。",["O"]="杀死厄尔达娅之厅内家族的教徒。",["T"]="使馆内的教派"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175101]=nil end
pfDB["quests"]["enUS"][175102]={["D"]="Confront Patriarch Tharion in the depths of the Chambers of Erdaya and end his madness.",["O"]="Confront Patriarch Tharion in the depths of the Chambers of Erdaya and end his madness.",["T"]="The Cult Patriarch"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175102]=nil end
pfDB["quests"]["zhCN"][175102]={["D"]="在厄尔达娅之厅深处与塔里昂族长对峙，终结他的疯狂。",["O"]="在厄尔达娅之厅深处与塔里昂族长对峙，终结他的疯狂。",["T"]="教派族长"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175102]=nil end
pfDB["quests"]["enUS"][175103]={["D"]="Take the Blessed Golden Seed to Alto Bilberg in the mining village and plant it near the mine.",["O"]="Take the Blessed Golden Seed to Alto Bilberg in the mining village and plant it near the mine.",["T"]="Blessed Seed of a New Beginning"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175103]=nil end
pfDB["quests"]["zhCN"][175103]={["D"]="把受祝福的金色种子交给矿村里的阿尔托·比尔伯格，并将它种在矿洞旁。",["O"]="把受祝福的金色种子交给矿村里的阿尔托·比尔伯格，并将它种在矿洞旁。",["T"]="新生的祝福之种"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175103]=nil end
pfDB["quests"]["enUS"][175104]={["D"]="Gather Enchanted Pinecones from the forest floor in the Gilded Vale and bring them to Celedorn.",["O"]="Gather Enchanted Pinecones from the forest floor in the Gilded Vale and bring them to Celedorn.",["T"]="What We Take from the Woods"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175104]=nil end
pfDB["quests"]["zhCN"][175104]={["D"]="在镀金谷的林地上采集附魔松果，交给塞勒多恩。",["O"]="在镀金谷的林地上采集附魔松果，交给塞勒多恩。",["T"]="取自林间之物"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175104]=nil end
pfDB["quests"]["enUS"][175105]={["D"]="Distribute Celedorn's Enchanted Bread to the inhabitants of Namarien Sanctuary.",["O"]="Distribute Celedorn's Enchanted Bread to the inhabitants of Namarien Sanctuary.",["T"]="Celedorn’s Bread"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175105]=nil end
pfDB["quests"]["zhCN"][175105]={["D"]="把塞勒多恩的附魔面包分发给纳玛丽恩圣所的居民。",["O"]="把塞勒多恩的附魔面包分发给纳玛丽恩圣所的居民。",["T"]="塞勒多恩的面包"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175105]=nil end
pfDB["quests"]["enUS"][175106]={["D"]="Clear the Ealdir camp located beneath Kharadol Bridge, north of the Sanctuary.",["O"]="Clear the Ealdir camp located beneath Kharadol Bridge, north of the Sanctuary.",["T"]="Enemies Under the Bridge"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175106]=nil end
pfDB["quests"]["zhCN"][175106]={["D"]="清剿圣所以北、卡拉多尔桥下的艾尔迪尔营地。",["O"]="清剿圣所以北、卡拉多尔桥下的艾尔迪尔营地。",["T"]="桥下之敌"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175106]=nil end
pfDB["quests"]["enUS"][175107]={["D"]="Travel to the ruins of Rockrend and report to Ranger Thandel to investigate the Ealdir attack.",["O"]="Travel to the ruins of Rockrend and report to Ranger Thandel to investigate the Ealdir attack.",["T"]="The Doom of Rockrend"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175107]=nil end
pfDB["quests"]["zhCN"][175107]={["D"]="前往碎岩废墟，向游侠坦德尔报到并调查艾尔迪尔人的袭击。",["O"]="前往碎岩废墟，向游侠坦德尔报到并调查艾尔迪尔人的袭击。",["T"]="碎岩之劫"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175107]=nil end
pfDB["quests"]["enUS"][175108]={["D"]="Search the depths of the mine for any villagers who might have survived the Ealdir onslaught.",["O"]="Search the depths of the mine for any villagers who might have survived the Ealdir onslaught.",["T"]="Those Who Fled"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175108]=nil end
pfDB["quests"]["zhCN"][175108]={["D"]="深入矿洞深处，寻找可能在艾尔迪尔袭击中幸存的村民。",["O"]="深入矿洞深处，寻找可能在艾尔迪尔袭击中幸存的村民。",["T"]="逃亡之人"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175108]=nil end
pfDB["quests"]["enUS"][175109]={["D"]="Investigate the mine for survivors and eliminate any threats you encounter.",["O"]="Investigate the mine for survivors and eliminate any threats you encounter.",["T"]="Shadows in the Mine"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175109]=nil end
pfDB["quests"]["zhCN"][175109]={["D"]="在矿洞中搜寻幸存者，并消灭你遇到的所有威胁。",["O"]="在矿洞中搜寻幸存者，并消灭你遇到的所有威胁。",["T"]="矿洞中的阴影"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175109]=nil end
pfDB["quests"]["enUS"][175110]={["D"]="Report what happened in the mine to Thandel.",["O"]="Report what happened in the mine to Thandel.",["T"]="That Fateful Night"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175110]=nil end
pfDB["quests"]["zhCN"][175110]={["D"]="向坦德尔报告矿洞里发生的事。",["O"]="向坦德尔报告矿洞里发生的事。",["T"]="那个宿命之夜"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175110]=nil end
pfDB["quests"]["enUS"][175111]={["D"]="Find Laurelin and Telperion's camp within the woods.",["O"]="Find Laurelin and Telperion's camp within the woods.",["T"]="Laurelin and Telperion"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175111]=nil end
pfDB["quests"]["zhCN"][175111]={["D"]="在森林中找到劳瑞林与泰尔佩瑞昂的营地。",["O"]="在森林中找到劳瑞林与泰尔佩瑞昂的营地。",["T"]="劳瑞林与泰尔佩瑞昂"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175111]=nil end
pfDB["quests"]["enUS"][175112]={["D"]="Defeat the Ealdir at Braicag Heights.",["O"]="Defeat the Ealdir at Braicag Heights.",["T"]="Ealdir from Braicag Heights"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175112]=nil end
pfDB["quests"]["zhCN"][175112]={["D"]="击败布赖卡格高地的艾尔迪尔。",["O"]="击败布赖卡格高地的艾尔迪尔。",["T"]="布赖卡格高地的艾尔迪尔"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175112]=nil end
pfDB["quests"]["enUS"][175113]={["D"]="Use Laurelin's Explosive Charges to destroy the Braicag Heights watchtower.",["O"]="Use Laurelin's Explosive Charges to destroy the Braicag Heights watchtower.",["T"]="Braicag Heights Watchtower"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175113]=nil end
pfDB["quests"]["zhCN"][175113]={["D"]="使用劳瑞林的炸药包摧毁布赖卡格高地哨塔。",["O"]="使用劳瑞林的炸药包摧毁布赖卡格高地哨塔。",["T"]="布赖卡格高地哨塔"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175113]=nil end
pfDB["quests"]["enUS"][175114]={["D"]="Defeat Chieftain Saidarn in Braicag Heights",["O"]="Defeat Chieftain Saidarn in Braicag Heights",["T"]="Chieftain Saidarn"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175114]=nil end
pfDB["quests"]["zhCN"][175114]={["D"]="在布赖卡格高地击败赛达恩酋长",["O"]="在布赖卡格高地击败赛达恩酋长",["T"]="赛达恩酋长"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175114]=nil end
pfDB["quests"]["enUS"][175115]={["D"]="Gather runic pebbles from the monoliths near Cair Cragg.",["O"]="Gather runic pebbles from the monoliths near Cair Cragg.",["T"]="Ealdir Runes"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175115]=nil end
pfDB["quests"]["zhCN"][175115]={["D"]="在凯尔克拉格附近的巨石碑上收集符文卵石。",["O"]="在凯尔克拉格附近的巨石碑上收集符文卵石。",["T"]="艾尔迪尔符文"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175115]=nil end
pfDB["quests"]["enUS"][175116]={["D"]="Find and defeat the witch Bagga Darma in the village of Cair Cragg.",["O"]="Find and defeat the witch Bagga Darma in the village of Cair Cragg.",["T"]="The Witch of My Nightmares"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175116]=nil end
pfDB["quests"]["zhCN"][175116]={["D"]="在凯尔克拉格村找到并击败女巫巴加·达尔玛。",["O"]="在凯尔克拉格村找到并击败女巫巴加·达尔玛。",["T"]="我梦魇中的女巫"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175116]=nil end
pfDB["quests"]["enUS"][175117]={["D"]="Use Telperion's Feline Amulet to infiltrate Baile Escada and uncover the Ealdir's plans.",["O"]="Use Telperion's Feline Amulet to infiltrate Baile Escada and uncover the Ealdir's plans.",["T"]="The Ealdir of Baile Escada"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175117]=nil end
pfDB["quests"]["zhCN"][175117]={["D"]="使用泰尔佩瑞昂的猫形护符潜入巴列斯卡达，查明艾尔迪尔的计划。",["O"]="使用泰尔佩瑞昂的猫形护符潜入巴列斯卡达，查明艾尔迪尔的计划。",["T"]="巴列斯卡达的艾尔迪尔"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175117]=nil end
pfDB["quests"]["enUS"][175118]={["D"]="Speak with Deirdre to discover the fate of the people of Rockrend.",["O"]="Speak with Deirdre to discover the fate of the people of Rockrend.",["T"]="A Renegade Witch"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175118]=nil end
pfDB["quests"]["zhCN"][175118]={["D"]="与黛尔德丽交谈，了解碎岩百姓的命运。",["O"]="与黛尔德丽交谈，了解碎岩百姓的命运。",["T"]="叛离的女巫"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175118]=nil end
pfDB["quests"]["enUS"][175119]={["D"]="Free Morgwena's Hushed by shattering their masks on the hill above Baile Escada.",["O"]="Free Morgwena's Hushed by shattering their masks on the hill above Baile Escada.",["T"]="Morgwena's Hushed Ones"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175119]=nil end
pfDB["quests"]["zhCN"][175119]={["D"]="在巴列斯卡达上方的山丘上击碎面具，解救摩根娜的寂静者。",["O"]="在巴列斯卡达上方的山丘上击碎面具，解救摩根娜的寂静者。",["T"]="摩根娜的寂静者"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175119]=nil end
pfDB["quests"]["enUS"][175120]={["D"]="Visit the Altar of the Great Stag and offer the bone amulet to obtain his blessing.",["O"]="Visit the Altar of the Great Stag and offer the bone amulet to obtain his blessing.",["T"]="Great Stag Blessing"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175120]=nil end
pfDB["quests"]["zhCN"][175120]={["D"]="前往巨鹿祭坛，献上骨制护符以求得他的祝福。",["O"]="前往巨鹿祭坛，献上骨制护符以求得他的祝福。",["T"]="巨鹿的祝福"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175120]=nil end
pfDB["quests"]["enUS"][175121]={["D"]="Deliver Deirdre's poison to Hagrond Doroth in the Graysky Castle kitchens.",["O"]="Deliver Deirdre's poison to Hagrond Doroth in the Graysky Castle kitchens.",["T"]="Death to the Rook"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175121]=nil end
pfDB["quests"]["zhCN"][175121]={["D"]="把黛尔德丽的毒药交给格雷斯基城堡厨房里的哈格隆德·多罗斯。",["O"]="把黛尔德丽的毒药交给格雷斯基城堡厨房里的哈格隆德·多罗斯。",["T"]="白嘴鸦必须死"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175121]=nil end
pfDB["quests"]["enUS"][175122]={["D"]="Deliver the poisoned snack to Lady Serenya in her private chambers.",["O"]="Deliver the poisoned snack to Lady Serenya in her private chambers.",["T"]="Serenya's Final Bite"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175122]=nil end
pfDB["quests"]["zhCN"][175122]={["D"]="把毒点心送到瑟蕾妮娅女士的私人内室。",["O"]="把毒点心送到瑟蕾妮娅女士的私人内室。",["T"]="塞伦娅的最后一口"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175122]=nil end
pfDB["quests"]["enUS"][175123]={["D"]="Listen to Lady Serenya Coldmere's confession.",["O"]="Listen to Lady Serenya Coldmere's confession.",["T"]="Posthumous Confession"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175123]=nil end
pfDB["quests"]["zhCN"][175123]={["D"]="聆听瑟蕾妮娅·冷泉女士的忏悔。",["O"]="聆听瑟蕾妮娅·冷泉女士的忏悔。",["T"]="身后忏悔"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175123]=nil end
pfDB["quests"]["enUS"][175124]={["D"]="Deliver Lady Serenya's ring to Deirdre in Baile Escada.",["O"]="Deliver Lady Serenya's ring to Deirdre in Baile Escada.",["T"]="The Assassination That Wasn't"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175124]=nil end
pfDB["quests"]["zhCN"][175124]={["D"]="把瑟蕾妮娅女士的戒指交给巴列斯卡达的黛尔德丽。",["O"]="把瑟蕾妮娅女士的戒指交给巴列斯卡达的黛尔德丽。",["T"]="未遂的暗杀"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175124]=nil end
pfDB["quests"]["enUS"][175125]={["D"]="Enter Morgwena's hut and recover her grimoire.",["O"]="Enter Morgwena's hut and recover her grimoire.",["T"]="Grimoire of The Witch Mother"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175125]=nil end
pfDB["quests"]["zhCN"][175125]={["D"]="进入摩根娜的小屋，取回她的魔典。",["O"]="进入摩根娜的小屋，取回她的魔典。",["T"]="巫母的魔典"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175125]=nil end
pfDB["quests"]["enUS"][175126]={["D"]="Enter the Shadowbone Depths and defeat Morgwena before she completes the ritual.",["O"]="Enter the Shadowbone Depths and defeat Morgwena before she completes the ritual.",["T"]="Shadowbone Depths"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175126]=nil end
pfDB["quests"]["zhCN"][175126]={["D"]="进入影骨深渊，在摩根娜完成仪式之前击败她。",["O"]="进入影骨深渊，在摩根娜完成仪式之前击败她。",["T"]="影骨深渊"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175126]=nil end
pfDB["quests"]["enUS"][175127]={["D"]="Discover the fate of the Rockrend refugees who fled to the Fading Shore.",["O"]="Discover the fate of the Rockrend refugees who fled to the Fading Shore.",["T"]="Those Who Fled to the Sea"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175127]=nil end
pfDB["quests"]["zhCN"][175127]={["D"]="查明逃往褪色海岸的碎岩难民的下落。",["O"]="查明逃往褪色海岸的碎岩难民的下落。",["T"]="逃向大海的人"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175127]=nil end
pfDB["quests"]["enUS"][175128]={["D"]="Venture into the murloc village, in the Fading Shore, rescue the Rockrend prisoners, and then report to Thandel.",["O"]="Venture into the murloc village, in the Fading Shore, rescue the Rockrend prisoners, and then report to Thandel.",["T"]="The Last Captives"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175128]=nil end
pfDB["quests"]["zhCN"][175128]={["D"]="深入褪色海岸的鱼人村落，救出碎岩的俘虏，然后向坦德尔复命。",["O"]="深入褪色海岸的鱼人村落，救出碎岩的俘虏，然后向坦德尔复命。",["T"]="最后的俘虏"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175128]=nil end
pfDB["quests"]["enUS"][175129]={["D"]="Eliminate the Quillscale Murlocs threat on the Fading Shore.",["O"]="Eliminate the Quillscale Murlocs threat on the Fading Shore.",["T"]="Quillscale Murlocs"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175129]=nil end
pfDB["quests"]["zhCN"][175129]={["D"]="消灭褪色海岸的刺鳞鱼人威胁。",["O"]="消灭褪色海岸的刺鳞鱼人威胁。",["T"]="刺鳞鱼人"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175129]=nil end
pfDB["quests"]["enUS"][175130]={["D"]="Deliver the unknown murloc quill to Alcarian in Graysky.",["O"]="Deliver the unknown murloc quill to Alcarian in Graysky.",["T"]="Mutant Murloc Quill"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175130]=nil end
pfDB["quests"]["zhCN"][175130]={["D"]="把来历不明的鱼人棘刺交给格雷斯基的阿尔卡里安。",["O"]="把来历不明的鱼人棘刺交给格雷斯基的阿尔卡里安。",["T"]="变异鱼人棘刺"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175130]=nil end
pfDB["quests"]["enUS"][175131]={["D"]="Scout the ambush site on the Winding Road, investigate what happened, and track down Ambassador Thargas Anvilmar.",["O"]="Scout the ambush site on the Winding Road, investigate what happened, and track down Ambassador Thargas Anvilmar.",["T"]="Bitter Legacy of the War"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175131]=nil end
pfDB["quests"]["zhCN"][175131]={["D"]="侦察蜿蜒之路上的埋伏现场，调查事情的经过，并找到塔加斯·安威玛尔大使。",["O"]="侦察蜿蜒之路上的埋伏现场，调查事情的经过，并找到塔加斯·安威玛尔大使。",["T"]="战争的苦涩遗产"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175131]=nil end
pfDB["quests"]["enUS"][175132]={["D"]="Speak with Dalignir, the innkeeper of Nivelarn, and ask for his help in finding someone capable of deciphering the encrypted content of the missive.",["O"]="Speak with Dalignir, the innkeeper of Nivelarn, and ask for his help in finding someone capable of deciphering the encrypted content of the missive.",["T"]="An Encrypted Message"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175132]=nil end
pfDB["quests"]["zhCN"][175132]={["D"]="与尼维拉恩的旅店老板达利格尼尔交谈，请他帮忙找出能够破译信件加密内容的人。",["O"]="与尼维拉恩的旅店老板达利格尼尔交谈，请他帮忙找出能够破译信件加密内容的人。",["T"]="加密的讯息"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175132]=nil end
pfDB["quests"]["enUS"][175133]={["D"]="Feed the yaks at the Nivelarn farms and clean the dirty straw from their stables.",["O"]="Feed the yaks at the Nivelarn farms and clean the dirty straw from their stables.",["T"]="Woolly Pride"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175133]=nil end
pfDB["quests"]["zhCN"][175133]={["D"]="喂养尼维拉恩农场的牦牛，并清理它们畜栏里的脏稻草。",["O"]="喂养尼维拉恩农场的牦牛，并清理它们畜栏里的脏稻草。",["T"]="牦牛之傲"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175133]=nil end
pfDB["quests"]["enUS"][175134]={["D"]="Talk to Dalignir at the inn and help him serve beer to the thirsty patrons on Gorlin's behalf.",["O"]="Talk to Dalignir at the inn and help him serve beer to the thirsty patrons on Gorlin's behalf.",["T"]="Quenching The Thirst"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175134]=nil end
pfDB["quests"]["zhCN"][175134]={["D"]="在旅店里与达利格尼尔交谈，代戈林帮他给口渴的客人上酒。",["O"]="在旅店里与达利格尼尔交谈，代戈林帮他给口渴的客人上酒。",["T"]="一解干渴"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175134]=nil end
pfDB["quests"]["enUS"][175135]={["D"]="Search Dun Kazad for Senator Thargas Anvilmar, head of the Ironforge diplomatic convoy, and update him on what you have discovered.",["O"]="Search Dun Kazad for Senator Thargas Anvilmar, head of the Ironforge diplomatic convoy, and update him on what you have discovered.",["T"]="Deciphering The Code"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175135]=nil end
pfDB["quests"]["zhCN"][175135]={["D"]="在丹卡扎德寻找铁炉堡外交车队的首领、参议员塔加斯·安威玛尔，向他禀报你的发现。",["O"]="在丹卡扎德寻找铁炉堡外交车队的首领、参议员塔加斯·安威玛尔，向他禀报你的发现。",["T"]="破译密文"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175135]=nil end
pfDB["quests"]["enUS"][175136]={["D"]="Present yourself to Thane Azaghal Stonesong at the Audience Plaza in the city of Dun Kazad.",["O"]="Present yourself to Thane Azaghal Stonesong at the Audience Plaza in the city of Dun Kazad.",["T"]="Ironforge Special Envoy"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175136]=nil end
pfDB["quests"]["zhCN"][175136]={["D"]="前往丹卡扎德的觐见广场，向阿扎加尔·石歌领主报到。",["O"]="前往丹卡扎德的觐见广场，向阿扎加尔·石歌领主报到。",["T"]="铁炉堡特使"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175136]=nil end
pfDB["quests"]["enUS"][175137]={["D"]="Speak with General Baugwolf in Dun Kazad to see how you can assist with the city's defense.",["O"]="Speak with General Baugwolf in Dun Kazad to see how you can assist with the city's defense.",["T"]="Under the General's Command"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175137]=nil end
pfDB["quests"]["zhCN"][175137]={["D"]="与丹卡扎德的鲍格沃夫将军交谈，看看你能如何协助城防。",["O"]="与丹卡扎德的鲍格沃夫将军交谈，看看你能如何协助城防。",["T"]="在将军麾下"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175137]=nil end
pfDB["quests"]["enUS"][175138]={["D"]="Travel to Metantenna Outpost and speak with Mekengineer Naudin Screwdriver.",["O"]="Travel to Metantenna Outpost and speak with Mekengineer Naudin Screwdriver.",["T"]="Assist At Metantenna Outpost"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175138]=nil end
pfDB["quests"]["zhCN"][175138]={["D"]="前往麦坦泰纳前哨，与机械师诺丁·螺丝刀交谈。",["O"]="前往麦坦泰纳前哨，与机械师诺丁·螺丝刀交谈。",["T"]="援助麦坦泰纳前哨"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175138]=nil end
pfDB["quests"]["enUS"][175139]={["D"]="Don the diving suit, repair the exterior of the Deeprun Tram's glass, and slay Frosty Crabs",["O"]="Don the diving suit, repair the exterior of the Deeprun Tram's glass, and slay Frosty Crabs",["T"]="Outer Crystal of the Deeprun Tram"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175139]=nil end
pfDB["quests"]["zhCN"][175139]={["D"]="穿上潜水服，修补矿道地铁玻璃的外部，并杀死霜冻螃蟹。",["O"]="穿上潜水服，修补矿道地铁玻璃的外部，并杀死霜冻螃蟹。",["T"]="矿道地铁外层水晶"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175139]=nil end
pfDB["quests"]["enUS"][175140]={["D"]="Travel to Metantenna Station and discover what is happening.",["O"]="Travel to Metantenna Station and discover what is happening.",["T"]="Metantenna Station Alerts!"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175140]=nil end
pfDB["quests"]["zhCN"][175140]={["D"]="前往麦坦泰纳站，查明那里正在发生什么。",["O"]="前往麦坦泰纳站，查明那里正在发生什么。",["T"]="麦坦泰纳站警报！"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175140]=nil end
pfDB["quests"]["enUS"][175141]={["D"]="Defeat the Antennasplitter Troggs at Metantenna Station.",["O"]="Defeat the Antennasplitter Troggs at Metantenna Station.",["T"]="WARNING! DANGER!"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175141]=nil end
pfDB["quests"]["zhCN"][175141]={["D"]="击败麦坦泰纳站的天线撕裂者穴居人。",["O"]="击败麦坦泰纳站的天线撕裂者穴居人。",["T"]="警告！危险！"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175141]=nil end
pfDB["quests"]["enUS"][175142]={["D"]="Gather Metantenna Parts at Metantenna Station.",["O"]="Gather Metantenna Parts at Metantenna Station.",["T"]="WARNING! COLLECT!"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175142]=nil end
pfDB["quests"]["zhCN"][175142]={["D"]="在麦坦泰纳站收集麦坦泰纳零件。",["O"]="在麦坦泰纳站收集麦坦泰纳零件。",["T"]="警告！收集！"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175142]=nil end
pfDB["quests"]["enUS"][175143]={["D"]="Defeat the Dark Iron dwarf leading the troggs at Metantenna Station.",["O"]="Defeat the Dark Iron dwarf leading the troggs at Metantenna Station.",["T"]="WARNING! KILL!"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175143]=nil end
pfDB["quests"]["zhCN"][175143]={["D"]="击败在麦坦泰纳站率领穴居怪的黑铁矮人。",["O"]="击败在麦坦泰纳站率领穴居怪的黑铁矮人。",["T"]="警告！杀戮！"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175143]=nil end
pfDB["quests"]["enUS"][175144]={["D"]="Carry the Alarm-o-Bot to Metantenna Outpost.",["O"]="Carry the Alarm-o-Bot to Metantenna Outpost.",["T"]="PROTECT! DATA!"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175144]=nil end
pfDB["quests"]["zhCN"][175144]={["D"]="把报警机器人搬运到麦坦泰纳前哨。",["O"]="把报警机器人搬运到麦坦泰纳前哨。",["T"]="保护！数据！"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175144]=nil end
pfDB["quests"]["enUS"][175145]={["D"]="Travel to Dun Kazad and inform Baugwolf of the events at the Metantenna Station.",["O"]="Travel to Dun Kazad and inform Baugwolf of the events at the Metantenna Station.",["T"]="Generosity and Duty"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175145]=nil end
pfDB["quests"]["zhCN"][175145]={["D"]="前往丹卡扎德，把麦坦泰纳站发生的事告知鲍格沃夫。",["O"]="前往丹卡扎德，把麦坦泰纳站发生的事告知鲍格沃夫。",["T"]="慷慨与职责"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175145]=nil end
pfDB["quests"]["enUS"][175146]={["D"]="Travel the Winter's Path to Fort Boreos and report to Guard Captain Erdruin.",["O"]="Travel the Winter's Path to Fort Boreos and report to Guard Captain Erdruin.",["T"]="Boreos Fort"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175146]=nil end
pfDB["quests"]["zhCN"][175146]={["D"]="沿寒冬之路前往博雷奥斯堡，向卫兵队长埃尔德鲁因报到。",["O"]="沿寒冬之路前往博雷奥斯堡，向卫兵队长埃尔德鲁因报到。",["T"]="博雷奥斯堡"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175146]=nil end
pfDB["quests"]["enUS"][175147]={["D"]="Defeat the Frostmane trolls prowling around Fort Boreos.",["O"]="Defeat the Frostmane trolls prowling around Fort Boreos.",["T"]="Stain The Snow With Their Blood"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175147]=nil end
pfDB["quests"]["zhCN"][175147]={["D"]="击败在博雷奥斯堡附近游荡的霜鬃巨魔。",["O"]="击败在博雷奥斯堡附近游荡的霜鬃巨魔。",["T"]="让雪地染满他们的血"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175147]=nil end
pfDB["quests"]["enUS"][175148]={["D"]="Recover Gryphon Eggs from the nests around Fort Boreos on the Winter's Path.",["O"]="Recover Gryphon Eggs from the nests around Fort Boreos on the Winter's Path.",["T"]="The Gryphon Eggs"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175148]=nil end
pfDB["quests"]["zhCN"][175148]={["D"]="从寒冬之路上博雷奥斯堡周边的巢穴中取回狮鹫蛋。",["O"]="从寒冬之路上博雷奥斯堡周边的巢穴中取回狮鹫蛋。",["T"]="狮鹫蛋"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175148]=nil end
pfDB["quests"]["enUS"][175149]={["D"]="Defeat the leader of the Frostmane raiders and deliver his head to Dargran.",["O"]="Defeat the leader of the Frostmane raiders and deliver his head to Dargran.",["T"]="Hold the Head High"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175149]=nil end
pfDB["quests"]["zhCN"][175149]={["D"]="击败霜鬃劫掠者的首领，把他的头颅交给达格兰。",["O"]="击败霜鬃劫掠者的首领，把他的头颅交给达格兰。",["T"]="昂首挺胸"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175149]=nil end
pfDB["quests"]["enUS"][175150]={["D"]="Destroy the Horde supplies at the Frostmane camp along the Winter's Path.",["O"]="Destroy the Horde supplies at the Frostmane camp along the Winter's Path.",["T"]="Horde Intervention"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175150]=nil end
pfDB["quests"]["zhCN"][175150]={["D"]="摧毁寒冬之路上霜鬃营地里的部落补给品。",["O"]="摧毁寒冬之路上霜鬃营地里的部落补给品。",["T"]="部落干预"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175150]=nil end
pfDB["quests"]["enUS"][175151]={["D"]="Slay the Horde agents at the Frostmane camp along the Winter's Path.",["O"]="Slay the Horde agents at the Frostmane camp along the Winter's Path.",["T"]="Horde Meddling"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175151]=nil end
pfDB["quests"]["zhCN"][175151]={["D"]="杀死寒冬之路上霜鬃营地里的部落密探。",["O"]="杀死寒冬之路上霜鬃营地里的部落密探。",["T"]="部落插手"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175151]=nil end
pfDB["quests"]["enUS"][175152]={["D"]="Travel the Winter's Path to the summit of Moroduin and protect Thrymus from the trolls.",["O"]="Travel the Winter's Path to the summit of Moroduin and protect Thrymus from the trolls.",["T"]="The Winter's Path"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175152]=nil end
pfDB["quests"]["zhCN"][175152]={["D"]="沿寒冬之路前往莫罗杜因山顶，保护斯里姆斯不受巨魔侵害。",["O"]="沿寒冬之路前往莫罗杜因山顶，保护斯里姆斯不受巨魔侵害。",["T"]="寒冬之路"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175152]=nil end
pfDB["quests"]["enUS"][175153]={["D"]="Obtain Spiritual Incense from the trolls at the Frostmane camp on the Winter's Path, and travel to the summit of Crippled Peak.",["O"]="Obtain Spiritual Incense from the trolls at the Frostmane camp on the Winter's Path, and travel to the summit of Crippled Peak.",["T"]="A Near-Forgotten Altar"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175153]=nil end
pfDB["quests"]["zhCN"][175153]={["D"]="从寒冬之路霜鬃营地的巨魔手中取得灵魂熏香，并前往瘸峰之巅。",["O"]="从寒冬之路霜鬃营地的巨魔手中取得灵魂熏香，并前往瘸峰之巅。",["T"]="几近遗忘的祭坛"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175153]=nil end
pfDB["quests"]["enUS"][175154]={["D"]="Speak with Anzuldin to travel to the Temple of the Snow Leopard. Defeat the Sickly Slimes and find the Loa's altar.",["O"]="Speak with Anzuldin to travel to the Temple of the Snow Leopard. Defeat the Sickly Slimes and find the Loa's altar.",["T"]="A Temple in Ruins"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175154]=nil end
pfDB["quests"]["zhCN"][175154]={["D"]="与安祖尔丁交谈以前往雪豹神殿。击败病态软泥怪，找到洛阿的祭坛。",["O"]="与安祖尔丁交谈以前往雪豹神殿。击败病态软泥怪，找到洛阿的祭坛。",["T"]="废墟中的神殿"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175154]=nil end
pfDB["quests"]["enUS"][175155]={["D"]="Ask Zuraniz about the strange, toxic trolls that were attacking Thrymus's temple.",["O"]="Ask Zuraniz about the strange, toxic trolls that were attacking Thrymus's temple.",["T"]="Voice of the Snow Loa"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175155]=nil end
pfDB["quests"]["zhCN"][175155]={["D"]="向祖拉尼兹打听那些袭击斯里姆斯神庙的怪异毒化巨魔。",["O"]="向祖拉尼兹打听那些袭击斯里姆斯神庙的怪异毒化巨魔。",["T"]="雪洛阿之声"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175155]=nil end
pfDB["quests"]["enUS"][175156]={["D"]="Return to Dun Kazad and inform Baugwolf of the threat posed by the Sicklight Children.",["O"]="Return to Dun Kazad and inform Baugwolf of the threat posed by the Sicklight Children.",["T"]="The Sicklight Children"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175156]=nil end
pfDB["quests"]["zhCN"][175156]={["D"]="返回丹卡扎德，向鲍格沃夫告知病光之子带来的威胁。",["O"]="返回丹卡扎德，向鲍格沃夫告知病光之子带来的威胁。",["T"]="病光之子"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175156]=nil end
pfDB["quests"]["enUS"][175157]={["D"]="Defeat the Frostmane trolls entrenched within the Anzurak Caverns.",["O"]="Defeat the Frostmane trolls entrenched within the Anzurak Caverns.",["T"]="Bonesurper Trolls"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175157]=nil end
pfDB["quests"]["zhCN"][175157]={["D"]="击败盘踞在安祖拉克洞窟中的霜鬃巨魔。",["O"]="击败盘踞在安祖拉克洞窟中的霜鬃巨魔。",["T"]="噬骨者巨魔"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175157]=nil end
pfDB["quests"]["enUS"][175158]={["D"]="Defeat the Frostmane trolls entrenched within the Anzurak Caverns.",["O"]="Defeat the Frostmane trolls entrenched within the Anzurak Caverns.",["T"]="Bonesurper Trolls"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175158]=nil end
pfDB["quests"]["zhCN"][175158]={["D"]="击败盘踞在安祖拉克洞窟中的霜鬃巨魔。",["O"]="击败盘踞在安祖拉克洞窟中的霜鬃巨魔。",["T"]="噬骨者巨魔"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175158]=nil end
pfDB["quests"]["enUS"][175159]={["D"]="Defeat the witch leading the Bonesurper trolls within the Anzurak Caverns.",["O"]="Defeat the witch leading the Bonesurper trolls within the Anzurak Caverns.",["T"]="Necrosis in Anzurak"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175159]=nil end
pfDB["quests"]["zhCN"][175159]={["D"]="击败在安祖拉克洞窟中统领噬骨者巨魔的女巫。",["O"]="击败在安祖拉克洞窟中统领噬骨者巨魔的女巫。",["T"]="安祖拉克之坏死"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175159]=nil end
pfDB["quests"]["enUS"][175160]={["D"]="Defeat the witch leading the Bonesurper trolls within the Anzurak Caverns.",["O"]="Defeat the witch leading the Bonesurper trolls within the Anzurak Caverns.",["T"]="Necrosis in Anzurak"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175160]=nil end
pfDB["quests"]["zhCN"][175160]={["D"]="击败在安祖拉克洞窟中统领噬骨者巨魔的女巫。",["O"]="击败在安祖拉克洞窟中统领噬骨者巨魔的女巫。",["T"]="安祖拉克之坏死"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175160]=nil end
pfDB["quests"]["enUS"][175161]={["D"]="Hunt goats in the vicinity of the frozen lake of Kheled-Zaram and collect their meat.",["O"]="Hunt goats in the vicinity of the frozen lake of Kheled-Zaram and collect their meat.",["T"]="A Hundred Mouths To Feed"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175161]=nil end
pfDB["quests"]["zhCN"][175161]={["D"]="在凯莱德-扎拉姆冰湖附近猎杀山羊并收集它们的肉。",["O"]="在凯莱德-扎拉姆冰湖附近猎杀山羊并收集它们的肉。",["T"]="百口待哺"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175161]=nil end
pfDB["quests"]["enUS"][175162]={["D"]="Mount the Smart Steam Tank and deliver it to Mekgineer Naudin Screwdriver at the Metantenna Outpost.",["O"]="Mount the Smart Steam Tank and deliver it to Mekgineer Naudin Screwdriver at the Metantenna Outpost.",["T"]="A \"Smart\" Steam Tank?"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175162]=nil end
pfDB["quests"]["zhCN"][175162]={["D"]="登上智能蒸汽坦克，把它送到麦坦泰纳前哨的机械师诺丁·螺丝刀那里。",["O"]="登上智能蒸汽坦克，把它送到麦坦泰纳前哨的机械师诺丁·螺丝刀那里。",["T"]="“智能”蒸汽坦克？"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175162]=nil end
pfDB["quests"]["enUS"][175163]={["D"]="Gather Old Tank Modules and recover the Rotary Gyro-gnomic Part from the bottom of the frozen lake.",["O"]="Gather Old Tank Modules and recover the Rotary Gyro-gnomic Part from the bottom of the frozen lake.",["T"]="Like All That Turns"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175163]=nil end
pfDB["quests"]["zhCN"][175163]={["D"]="收集旧坦克模块，并从冰湖底取回旋转陀螺侏儒零件。",["O"]="收集旧坦克模块，并从冰湖底取回旋转陀螺侏儒零件。",["T"]="凡转动之物皆如此"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175163]=nil end
pfDB["quests"]["enUS"][175164]={["D"]="Drive the Smart Steam Turbo-Tank to Fortress Andraste",["O"]="Drive the Smart Steam Turbo-Tank to Fortress Andraste",["T"]="Andraste's Tithe"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175164]=nil end
pfDB["quests"]["zhCN"][175164]={["D"]="驾驶智能蒸汽涡轮坦克前往安德拉斯特要塞",["O"]="驾驶智能蒸汽涡轮坦克前往安德拉斯特要塞",["T"]="安德拉斯特的贡赋"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175164]=nil end
pfDB["quests"]["enUS"][175165]={["D"]="Activate the fishing devices and collect Kazadmere fish.",["O"]="Activate the fishing devices and collect Kazadmere fish.",["T"]="Fishing With Flags"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175165]=nil end
pfDB["quests"]["zhCN"][175165]={["D"]="启动钓鱼装置，收集卡扎德米尔鱼。",["O"]="启动钓鱼装置，收集卡扎德米尔鱼。",["T"]="插旗垂钓"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175165]=nil end
pfDB["quests"]["enUS"][175166]={["D"]="Attend the funeral of the champion Holdor Stonefist at the Snowveil Cemetery and speak with his widow.",["O"]="Attend the funeral of the champion Holdor Stonefist at the Snowveil Cemetery and speak with his widow.",["T"]="A Champion's Burial"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175166]=nil end
pfDB["quests"]["zhCN"][175166]={["D"]="前往雪幕墓地参加勇士霍尔多尔·石拳的葬礼，并与他的遗孀交谈。",["O"]="前往雪幕墓地参加勇士霍尔多尔·石拳的葬礼，并与他的遗孀交谈。",["T"]="勇士之葬"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175166]=nil end
pfDB["quests"]["enUS"][175167]={["D"]="Speak with Bishop Beorn and Patriarch Khazemil to learn about their beliefs and tenets.",["O"]="Speak with Bishop Beorn and Patriarch Khazemil to learn about their beliefs and tenets.",["T"]="Two Faiths, One People"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175167]=nil end
pfDB["quests"]["zhCN"][175167]={["D"]="与贝奥恩主教和卡泽米尔族长交谈，了解他们的信仰与教义。",["O"]="与贝奥恩主教和卡泽米尔族长交谈，了解他们的信仰与教义。",["T"]="两种信仰，一个民族"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175167]=nil end
pfDB["quests"]["enUS"][175168]={["D"]="Inform Bishop Beorn of your willingness to assist with the ceremony.",["O"]="Inform Bishop Beorn of your willingness to assist with the ceremony.",["T"]="A Leap of Faith"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175168]=nil end
pfDB["quests"]["zhCN"][175168]={["D"]="告知贝奥恩主教你愿意协助这场仪式。",["O"]="告知贝奥恩主教你愿意协助这场仪式。",["T"]="信仰之跃"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175168]=nil end
pfDB["quests"]["enUS"][175169]={["D"]="Inform Patriarch Khazemil of your willingness to assist with the ceremony.",["O"]="Inform Patriarch Khazemil of your willingness to assist with the ceremony.",["T"]="A Leap of Faith"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175169]=nil end
pfDB["quests"]["zhCN"][175169]={["D"]="告知卡泽米尔族长你愿意协助这场仪式。",["O"]="告知卡泽米尔族长你愿意协助这场仪式。",["T"]="信仰之跃"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175169]=nil end
pfDB["quests"]["enUS"][175170]={["D"]="Help tidy up Snowveil Cemetery.",["O"]="Help tidy up Snowveil Cemetery.",["T"]="The Dignity of the Dead"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175170]=nil end
pfDB["quests"]["zhCN"][175170]={["D"]="帮忙清理雪幕墓地。",["O"]="帮忙清理雪幕墓地。",["T"]="逝者的尊严"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175170]=nil end
pfDB["quests"]["enUS"][175171]={["D"]="Help tidy up Snowveil Cemetery",["O"]="Help tidy up Snowveil Cemetery",["T"]="The Dignity of the Dead"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175171]=nil end
pfDB["quests"]["zhCN"][175171]={["D"]="帮忙清理雪幕墓地",["O"]="帮忙清理雪幕墓地",["T"]="逝者的尊严"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175171]=nil end
pfDB["quests"]["enUS"][175172]={["D"]="Investigate the outskirts of the cemetery to find the source of the threat. Then, neutralize it.",["O"]="Investigate the outskirts of the cemetery to find the source of the threat. Then, neutralize it.",["T"]="Funereal Marauders"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175172]=nil end
pfDB["quests"]["zhCN"][175172]={["D"]="前往墓地外围调查，找出威胁的源头，然后将其消除。",["O"]="前往墓地外围调查，找出威胁的源头，然后将其消除。",["T"]="墓地劫掠者"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175172]=nil end
pfDB["quests"]["enUS"][175173]={["D"]="Investigate the outskirts of the cemetery to find the source of the threat. Then, neutralize it.",["O"]="Investigate the outskirts of the cemetery to find the source of the threat. Then, neutralize it.",["T"]="Funereal Marauders"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175173]=nil end
pfDB["quests"]["zhCN"][175173]={["D"]="前往墓地外围调查，找出威胁的源头，然后将其消除。",["O"]="前往墓地外围调查，找出威胁的源头，然后将其消除。",["T"]="墓地劫掠者"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175173]=nil end
pfDB["quests"]["enUS"][175174]={["D"]="Follow the path that ascends to Helgen Peak and present yourself to Flamekeeper Enril.",["O"]="Follow the path that ascends to Helgen Peak and present yourself to Flamekeeper Enril.",["T"]="A Centuries-Old Tradition"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175174]=nil end
pfDB["quests"]["zhCN"][175174]={["D"]="沿着通往赫尔根峰的山路前行，向守焰者恩瑞尔报到。",["O"]="沿着通往赫尔根峰的山路前行，向守焰者恩瑞尔报到。",["T"]="百年传承"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175174]=nil end
pfDB["quests"]["enUS"][175175]={["D"]="Follow the path that ascends to Helgen Peak and present yourself to Flamekeeper Enril.",["O"]="Follow the path that ascends to Helgen Peak and present yourself to Flamekeeper Enril.",["T"]="A Centuries-Old Tradition"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175175]=nil end
pfDB["quests"]["zhCN"][175175]={["D"]="沿着通往赫尔根峰的山路前行，向守焰者恩瑞尔报到。",["O"]="沿着通往赫尔根峰的山路前行，向守焰者恩瑞尔报到。",["T"]="百年传承"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175175]=nil end
pfDB["quests"]["enUS"][175176]={["D"]="Defeat the Frost Elementals roaming Helgen Peak.",["O"]="Defeat the Frost Elementals roaming Helgen Peak.",["T"]="Frost Cohort"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175176]=nil end
pfDB["quests"]["zhCN"][175176]={["D"]="击败在赫尔根峰游荡的冰霜元素。",["O"]="击败在赫尔根峰游荡的冰霜元素。",["T"]="寒霜之群"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175176]=nil end
pfDB["quests"]["enUS"][175177]={["D"]="Gather wooden stumps from Enril's camp and throw them into the Brazier of Unity to feed the flames.",["O"]="Gather wooden stumps from Enril's camp and throw them into the Brazier of Unity to feed the flames.",["T"]="Offering of Wood"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175177]=nil end
pfDB["quests"]["zhCN"][175177]={["D"]="从恩里尔的营地收集木桩，投入团结火盆中为火焰添柴。",["O"]="从恩里尔的营地收集木桩，投入团结火盆中为火焰添柴。",["T"]="木柴之祭"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175177]=nil end
pfDB["quests"]["enUS"][175178]={["D"]="Wait for the Spirit of Unity to light the candle, and carry it back to the cemetery.",["O"]="Wait for the Spirit of Unity to light the candle, and carry it back to the cemetery.",["T"]="Candle of Unity"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175178]=nil end
pfDB["quests"]["zhCN"][175178]={["D"]="等待团结之灵点燃蜡烛，再把它带回墓地。",["O"]="等待团结之灵点燃蜡烛，再把它带回墓地。",["T"]="团结之烛"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175178]=nil end
pfDB["quests"]["enUS"][175179]={["D"]="Inform Bishop Beorn that the ceremony may commence.",["O"]="Inform Bishop Beorn that the ceremony may commence.",["T"]="The Farewell Ceremony"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175179]=nil end
pfDB["quests"]["zhCN"][175179]={["D"]="通知贝奥恩主教，仪式可以开始了。",["O"]="通知贝奥恩主教，仪式可以开始了。",["T"]="告别仪式"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175179]=nil end
pfDB["quests"]["enUS"][175180]={["D"]="Inform Patriarch Khazemil that the ceremony may commence.",["O"]="Inform Patriarch Khazemil that the ceremony may commence.",["T"]="The Farewell Ceremony"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175180]=nil end
pfDB["quests"]["zhCN"][175180]={["D"]="通知卡泽米尔族长，仪式可以开始了。",["O"]="通知卡泽米尔族长，仪式可以开始了。",["T"]="告别仪式"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175180]=nil end
pfDB["quests"]["enUS"][175181]={["D"]="Travel to Dun Kazad and inform Bishop Degarn of the Stonefist family's conversion to the Holy Light.",["O"]="Travel to Dun Kazad and inform Bishop Degarn of the Stonefist family's conversion to the Holy Light.",["T"]="The Congregation Grows"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175181]=nil end
pfDB["quests"]["zhCN"][175181]={["D"]="前往丹卡扎德，向德加恩主教禀报石拳家族已皈依圣光。",["O"]="前往丹卡扎德，向德加恩主教禀报石拳家族已皈依圣光。",["T"]="信众渐增"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175181]=nil end
pfDB["quests"]["enUS"][175182]={["D"]="Travel to Dun Kazad and inform Patriarch Arbilun of the Stonefist family's conversion to the Creed of the Pantheon.",["O"]="Travel to Dun Kazad and inform Patriarch Arbilun of the Stonefist family's conversion to the Creed of the Pantheon.",["T"]="The Congregation Grows"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175182]=nil end
pfDB["quests"]["zhCN"][175182]={["D"]="前往丹卡扎德，向阿比伦族长禀报石拳家族已皈依万神殿信条。",["O"]="前往丹卡扎德，向阿比伦族长禀报石拳家族已皈依万神殿信条。",["T"]="信众渐增"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175182]=nil end
pfDB["quests"]["enUS"][175183]={["D"]="Report to the Mountaineer Captain at Ada-Gumbad Fortress and sound the alarm regarding the Thane's plans.",["O"]="Report to the Mountaineer Captain at Ada-Gumbad Fortress and sound the alarm regarding the Thane's plans.",["T"]="The Thane's Inner Circle"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175183]=nil end
pfDB["quests"]["zhCN"][175183]={["D"]="向艾达·冈巴德要塞的登山队长报到，并就领主的图谋发出警报。",["O"]="向艾达·冈巴德要塞的登山队长报到，并就领主的图谋发出警报。",["T"]="领主的亲信"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175183]=nil end
pfDB["quests"]["enUS"][175184]={["D"]="Help defeat the Shadowburn Guild Scouts and Outriders in the vicinity of Ada-Gumbad Fortress.",["O"]="Help defeat the Shadowburn Guild Scouts and Outriders in the vicinity of Ada-Gumbad Fortress.",["T"]="Where Snow Meets Ash"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175184]=nil end
pfDB["quests"]["zhCN"][175184]={["D"]="协助击败艾达·冈巴德要塞附近的影燃公会斥候与游骑兵。",["O"]="协助击败艾达·冈巴德要塞附近的影燃公会斥候与游骑兵。",["T"]="雪与灰之交"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175184]=nil end
pfDB["quests"]["enUS"][175185]={["D"]="Collect embers from the Guild's enslaved elementals and use them to cauterize the wounds of the Ada-Gumbad Mountaineers.",["O"]="Collect embers from the Guild's enslaved elementals and use them to cauterize the wounds of the Ada-Gumbad Mountaineers.",["T"]="Fire's Unwitting Bounty"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175185]=nil end
pfDB["quests"]["zhCN"][175185]={["D"]="从公会奴役的元素身上收集余烬，用它灼烧愈合艾达·冈巴德登山者的伤口。",["O"]="从公会奴役的元素身上收集余烬，用它灼烧愈合艾达·冈巴德登山者的伤口。",["T"]="火焰的无心馈赠"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175185]=nil end
pfDB["quests"]["enUS"][175186]={["D"]="Search for Engrym, the Guild informant, in the vicinity of Flamehowl Cave.",["O"]="Search for Engrym, the Guild informant, in the vicinity of Flamehowl Cave.",["T"]="A Friend in Hell"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175186]=nil end
pfDB["quests"]["zhCN"][175186]={["D"]="在焰嚎洞穴附近寻找公会的线人恩格里姆。",["O"]="在焰嚎洞穴附近寻找公会的线人恩格里姆。",["T"]="深渊中的朋友"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175186]=nil end
pfDB["quests"]["enUS"][175187]={["D"]="Eliminate the yetis of the Shadowburn tribe within Flamehowl Cave.",["O"]="Eliminate the yetis of the Shadowburn tribe within Flamehowl Cave.",["T"]="Ashenshade"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175187]=nil end
pfDB["quests"]["zhCN"][175187]={["D"]="消灭焰嚎洞穴内影燃部落的雪人。",["O"]="消灭焰嚎洞穴内影燃部落的雪人。",["T"]="灰烬之影"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175187]=nil end
pfDB["quests"]["enUS"][175188]={["D"]="Defeat Warlock Ketheric in the depths of Flamehowl Cave and obtain his Oath Ring.",["O"]="Defeat Warlock Ketheric in the depths of Flamehowl Cave and obtain his Oath Ring.",["T"]="Ketheric, the Cruel"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175188]=nil end
pfDB["quests"]["zhCN"][175188]={["D"]="在焰嚎洞穴深处击败术士凯瑟里克，取得他的誓约之戒。",["O"]="在焰嚎洞穴深处击败术士凯瑟里克，取得他的誓约之戒。",["T"]="残暴的凯瑟里克"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175188]=nil end
pfDB["quests"]["enUS"][175189]={["D"]="Recover Dark Sorcery Artifacts from within Flamehowl Cave.",["O"]="Recover Dark Sorcery Artifacts from within Flamehowl Cave.",["T"]="Where Shadowflame Was Born"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175189]=nil end
pfDB["quests"]["zhCN"][175189]={["D"]="从焰嚎洞穴内取回黑暗魔法器物。",["O"]="从焰嚎洞穴内取回黑暗魔法器物。",["T"]="暗影烈焰之源"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175189]=nil end
pfDB["quests"]["enUS"][175190]={["D"]="Explore Thaurgrim's Wound and gather evidence of the plot linking the Shadowburn Guild to the Thane of Dun Kazad.",["O"]="Explore Thaurgrim's Wound and gather evidence of the plot linking the Shadowburn Guild to the Thane of Dun Kazad.",["T"]="Thaurgrim's Wound"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175190]=nil end
pfDB["quests"]["zhCN"][175190]={["D"]="探索陶尔格里姆之殇，收集影燃公会与丹卡扎德领主勾结的证据。",["O"]="探索陶尔格里姆之殇，收集影燃公会与丹卡扎德领主勾结的证据。",["T"]="陶尔格里姆之殇"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175190]=nil end
pfDB["quests"]["enUS"][175191]={["D"]="Report to Blackfathom Hold to hear the Guild's new orders.",["O"]="Report to Blackfathom Hold to hear the Guild's new orders.",["T"]="New and Sinister Orders"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175191]=nil end
pfDB["quests"]["zhCN"][175191]={["D"]="前往黑渊堡垒，听取公会的新命令。",["O"]="前往黑渊堡垒，听取公会的新命令。",["T"]="阴险的新命令"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175191]=nil end
pfDB["quests"]["enUS"][175192]={["D"]="Challenge the Guild recruits to combat and defeat them.",["O"]="Challenge the Guild recruits to combat and defeat them.",["T"]="Brutal Discipline"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175192]=nil end
pfDB["quests"]["zhCN"][175192]={["D"]="向公会的招募兵发起挑战并击败他们。",["O"]="向公会的招募兵发起挑战并击败他们。",["T"]="残酷纪律"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175192]=nil end
pfDB["quests"]["enUS"][175193]={["D"]="Discipline the Blackrock slaves of Thaurgrim's Wound.",["O"]="Discipline the Blackrock slaves of Thaurgrim's Wound.",["T"]="Blackrock Slaves"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175193]=nil end
pfDB["quests"]["zhCN"][175193]={["D"]="惩戒陶尔格里姆之殇的黑石奴隶。",["O"]="惩戒陶尔格里姆之殇的黑石奴隶。",["T"]="黑石奴隶"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175193]=nil end
pfDB["quests"]["enUS"][175194]={["D"]="Defeat the Shadowburn Spirit in Thaurgrim's Wound.",["O"]="Defeat the Shadowburn Spirit in Thaurgrim's Wound.",["T"]="Tormented Fire"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175194]=nil end
pfDB["quests"]["zhCN"][175194]={["D"]="击败陶尔格里姆之殇中的影燃之灵。",["O"]="击败陶尔格里姆之殇中的影燃之灵。",["T"]="受折磨的火焰"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175194]=nil end
pfDB["quests"]["enUS"][175195]={["D"]="Leave Thaurgrim's Wound and inform Engrym of everything you have discovered regarding the Guild's plot and Thorazin Anvilmar's involvement.",["O"]="Leave Thaurgrim's Wound and inform Engrym of everything you have discovered regarding the Guild's plot and Thorazin Anvilmar's involvement.",["T"]="The Board is Set"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175195]=nil end
pfDB["quests"]["zhCN"][175195]={["D"]="离开陶尔格里姆之殇，将你发现的关于公会阴谋以及索拉津·安威玛尔涉入其中的一切告知恩格里姆。",["O"]="离开陶尔格里姆之殇，将你发现的关于公会阴谋以及索拉津·安威玛尔涉入其中的一切告知恩格里姆。",["T"]="棋局已定"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175195]=nil end
pfDB["quests"]["enUS"][175196]={["D"]="Travel to Dun Kazad and inform Thane Azaghal Stonesong directly.",["O"]="Travel to Dun Kazad and inform Thane Azaghal Stonesong directly.",["T"]="Treacherous Ambitions"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175196]=nil end
pfDB["quests"]["zhCN"][175196]={["D"]="前往丹卡扎德，直接告知阿扎加尔·石歌领主。",["O"]="前往丹卡扎德，直接告知阿扎加尔·石歌领主。",["T"]="奸诈的野心"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175196]=nil end
pfDB["quests"]["enUS"][175198]={["D"]="Inform the concerned citizens in Stormwind's Dwarven District that the House of Nobles has heard their pleas.",["O"]="Inform the concerned citizens in Stormwind's Dwarven District that the House of Nobles has heard their pleas.",["T"]="Voices at the North Gate"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175198]=nil end
pfDB["quests"]["zhCN"][175198]={["D"]="告知暴风城矮人区那些忧心的市民，贵族议会已经听到了他们的诉求。",["O"]="告知暴风城矮人区那些忧心的市民，贵族议会已经听到了他们的诉求。",["T"]="北门之声"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175198]=nil end
pfDB["quests"]["enUS"][175200]={["D"]="Kill Brother Aldren, Paladin Abigail, and Samuel Crowe in and around Hallow Wind Abbey.",["O"]="Kill Brother Aldren, Paladin Abigail, and Samuel Crowe in and around Hallow Wind Abbey.",["T"]="Sins Beyond Mercy"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175200]=nil end
pfDB["quests"]["zhCN"][175200]={["D"]="在圣风修道院内外杀死奥尔德伦修士、圣骑士阿比盖尔和塞缪尔·克罗。",["O"]="在圣风修道院内外杀死奥尔德伦修士、圣骑士阿比盖尔和塞缪尔·克罗。",["T"]="罪无可恕"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175200]=nil end
pfDB["quests"]["enUS"][175201]={["D"]="Inform Captain Amros Dhagor of what happened in Ironbough Mine.",["O"]="Inform Captain Amros Dhagor of what happened in Ironbough Mine.",["T"]="What the Mine Hid"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175201]=nil end
pfDB["quests"]["zhCN"][175201]={["D"]="将铁枝矿洞中发生的事告知阿姆罗斯·达戈尔队长。",["O"]="将铁枝矿洞中发生的事告知阿姆罗斯·达戈尔队长。",["T"]="矿洞所藏"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175201]=nil end
pfDB["quests"]["enUS"][175202]={["D"]="Travel to Graysky and report to Sir Draewyn.",["O"]="Travel to Graysky and report to Sir Draewyn.",["T"]="Report to Graysky"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175202]=nil end
pfDB["quests"]["zhCN"][175202]={["D"]="前往格雷斯基，向德雷温爵士汇报。",["O"]="前往格雷斯基，向德雷温爵士汇报。",["T"]="向格雷斯基汇报"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175202]=nil end
pfDB["quests"]["enUS"][175203]={["D"]="Sneak into the cellar of Grandmother's Remedy and use the secret trapdoor. Then find the Three Sisters.",["O"]="Sneak into the cellar of Grandmother's Remedy and use the secret trapdoor. Then find the Three Sisters.",["T"]="The Three Sisters' Wisdom"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175203]=nil end
pfDB["quests"]["zhCN"][175203]={["D"]="潜入“祖母的良药”的地窖，使用那道暗门。然后找到三姐妹。",["O"]="潜入“祖母的良药”的地窖，使用那道暗门。然后找到三姐妹。",["T"]="三姐妹的智慧"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175203]=nil end
pfDB["quests"]["enUS"][175204]={["D"]="Venture into the crypts of Hallow Wind Abbey, and defeat Cardinal Royce.",["O"]="Venture into the crypts of Hallow Wind Abbey, and defeat Cardinal Royce.",["T"]="Cardinal Sin"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175204]=nil end
pfDB["quests"]["zhCN"][175204]={["D"]="深入圣风修道院的地下墓室，击败罗伊斯枢机主教。",["O"]="深入圣风修道院的地下墓室，击败罗伊斯枢机主教。",["T"]="枢机之罪"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175204]=nil end
pfDB["quests"]["enUS"][175205]={["D"]="Return to Graysky and report what happened in Cresthairn to Sir Draewyn.",["O"]="Return to Graysky and report what happened in Cresthairn to Sir Draewyn.",["T"]="News from Cresthairn"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175205]=nil end
pfDB["quests"]["zhCN"][175205]={["D"]="回到格雷斯基，将克雷斯特海恩发生的事报告给德雷温爵士。",["O"]="回到格雷斯基，将克雷斯特海恩发生的事报告给德雷温爵士。",["T"]="来自克雷斯特海恩的消息"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175205]=nil end
pfDB["quests"]["enUS"][175208]={["D"]="Travel to Kharanos and present yourself before Mountaineer Captain Kildar.",["O"]="Travel to Kharanos and present yourself before Mountaineer Captain Kildar.",["T"]="A Missive From Kharanos"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175208]=nil end
pfDB["quests"]["zhCN"][175208]={["D"]="前往卡拉诺斯，到巡山人队长基尔达面前报到。",["O"]="前往卡拉诺斯，到巡山人队长基尔达面前报到。",["T"]="来自卡拉诺斯的信"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175208]=nil end
pfDB["quests"]["enUS"][175323]={["D"]="Obtain a Scadeald Fox heart.",["O"]="Obtain a Scadeald Fox heart.",["T"]="Change of Heart"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175323]=nil end
pfDB["quests"]["zhCN"][175323]={["D"]="取得一颗斯卡德尔德狐狸的狐狸之心。",["O"]="取得一颗斯卡德尔德狐狸的狐狸之心。",["T"]="回心转意"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175323]=nil end
pfDB["quests"]["enUS"][175324]={["D"]="Collect fifty bear teeth from the bears prowling Oldmist Forest.",["O"]="Collect fifty bear teeth from the bears prowling Oldmist Forest.",["T"]="A Tooth for a Song"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175324]=nil end
pfDB["quests"]["zhCN"][175324]={["D"]="从旧雾森林游荡的熊身上收集五十颗熊牙。",["O"]="从旧雾森林游荡的熊身上收集五十颗熊牙。",["T"]="以牙换歌"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175324]=nil end
pfDB["quests"]["enUS"][175325]={["D"]="Obtain an Possessed Crow Eye in Oldmist Forest.",["O"]="Obtain an Possessed Crow Eye in Oldmist Forest.",["T"]="Blinding the Black Rook"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175325]=nil end
pfDB["quests"]["zhCN"][175325]={["D"]="在旧雾森林取得一只被附身的乌鸦之眼。",["O"]="在旧雾森林取得一只被附身的乌鸦之眼。",["T"]="蒙蔽黑鸦"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175325]=nil end
pfDB["quests"]["enUS"][175326]={["D"]="Slay the wolves prowling around Dunshire, at the foot of the cliff.",["O"]="Slay the wolves prowling around Dunshire, at the foot of the cliff.",["T"]="Wolves Nearby"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175326]=nil end
pfDB["quests"]["zhCN"][175326]={["D"]="杀死在崖底邓希尔一带徘徊的狼。",["O"]="杀死在崖底邓希尔一带徘徊的狼。",["T"]="狼群逼近"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175326]=nil end
pfDB["quests"]["enUS"][175327]={["D"]="Find the remains of Petunia the hen in the stomach of one of the foxes prowling around Dunshire.",["O"]="Find the remains of Petunia the hen in the stomach of one of the foxes prowling around Dunshire.",["T"]="Poor Petunia"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175327]=nil end
pfDB["quests"]["zhCN"][175327]={["D"]="在邓希尔一带徘徊的某只狐狸腹中，找到母鸡佩图尼亚的遗骸。",["O"]="在邓希尔一带徘徊的某只狐狸腹中，找到母鸡佩图尼亚的遗骸。",["T"]="可怜的佩图尼亚"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175327]=nil end
pfDB["quests"]["enUS"][175328]={["D"]="Inform Chaplain Conther, at the Church of Graysky, of what took place in the crypts of Cresthairn.",["O"]="Inform Chaplain Conther, at the Church of Graysky, of what took place in the crypts of Cresthairn.",["T"]="Nothing More Than Necromancy"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175328]=nil end
pfDB["quests"]["zhCN"][175328]={["D"]="向格雷斯基教堂的牧师康瑟尔禀报克雷斯特海恩地穴里发生的事。",["O"]="向格雷斯基教堂的牧师康瑟尔禀报克雷斯特海恩地穴里发生的事。",["T"]="不过死灵法术"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175328]=nil end
pfDB["quests"]["enUS"][175329]={["D"]="Bring Ravia Velmor's locket to Sacristan Tareth at Hallow Wind Abbey.",["O"]="Bring Ravia Velmor's locket to Sacristan Tareth at Hallow Wind Abbey.",["T"]="Deferred Blessing"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175329]=nil end
pfDB["quests"]["zhCN"][175329]={["D"]="把拉维娅·维尔莫的吊坠带到圣风修道院，交给圣器保管人塔雷斯。",["O"]="把拉维娅·维尔莫的吊坠带到圣风修道院，交给圣器保管人塔雷斯。",["T"]="迟来的祝福"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175329]=nil end
pfDB["quests"]["enUS"][175330]={["D"]="Deliver Durghain Golar's scroll to the bailiff of Cresthairn.",["O"]="Deliver Durghain Golar's scroll to the bailiff of Cresthairn.",["T"]="Mine And Fuel for the Fire"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175330]=nil end
pfDB["quests"]["zhCN"][175330]={["D"]="把杜尔盖恩·戈拉尔的卷轴交给克雷斯特海恩的村长。",["O"]="把杜尔盖恩·戈拉尔的卷轴交给克雷斯特海恩的村长。",["T"]="矿脉与燃料"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175330]=nil end
pfDB["quests"]["enUS"][175331]={["D"]="Deliver the Snowsong Flowers to Aisling in Cresthairn.",["O"]="Deliver the Snowsong Flowers to Aisling in Cresthairn.",["T"]="The Flowers That Sing"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175331]=nil end
pfDB["quests"]["zhCN"][175331]={["D"]="把雪歌花送到克雷斯特海恩的艾什琳手中。",["O"]="把雪歌花送到克雷斯特海恩的艾什琳手中。",["T"]="歌唱的花"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175331]=nil end
pfDB["quests"]["enUS"][175332]={["D"]="Collect ten Enchanted Trinkets from Frostmane Ambushers in Snowsong Valley.",["O"]="Collect ten Enchanted Trinkets from Frostmane Ambushers in Snowsong Valley.",["T"]="Enchanted Trinkets"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175332]=nil end
pfDB["quests"]["zhCN"][175332]={["D"]="从雪歌谷的霜鬃伏击者身上收集十件附魔饰品。",["O"]="从雪歌谷的霜鬃伏击者身上收集十件附魔饰品。",["T"]="附魔饰品"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175332]=nil end
pfDB["quests"]["enUS"][175333]={["D"]="Bring the Frostmane Idol to Edren Nublar in Graysky.",["O"]="Bring the Frostmane Idol to Edren Nublar in Graysky.",["T"]="The Bone-Headed Bird"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175333]=nil end
pfDB["quests"]["zhCN"][175333]={["D"]="把霜鬃神像带到格雷斯基，交给埃德伦·努布拉尔。",["O"]="把霜鬃神像带到格雷斯基，交给埃德伦·努布拉尔。",["T"]="骨首之鸟"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175333]=nil end
pfDB["quests"]["enUS"][175334]={["D"]="Collect Beast Meat in Snowsong Valley.",["O"]="Collect Beast Meat in Snowsong Valley.",["T"]="Meat for the Plucked Rook"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175334]=nil end
pfDB["quests"]["zhCN"][175334]={["D"]="在雪歌谷收集野兽肉。",["O"]="在雪歌谷收集野兽肉。",["T"]="为拔毛乌鸦备肉"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175334]=nil end
pfDB["quests"]["enUS"][175335]={["D"]="Gather venison from the Scadeald Barrows.",["O"]="Gather venison from the Scadeald Barrows.",["T"]="The Price of Welcome"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175335]=nil end
pfDB["quests"]["zhCN"][175335]={["D"]="从斯卡德尔德墓冢一带收集鹿肉。",["O"]="从斯卡德尔德墓冢一带收集鹿肉。",["T"]="欢迎的代价"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175335]=nil end
pfDB["quests"]["enUS"][175336]={["D"]="Gather dark moss from the cave above Baile Escada and bring it to Deirdre.",["O"]="Gather dark moss from the cave above Baile Escada and bring it to Deirdre.",["T"]="Moss for the Witch"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175336]=nil end
pfDB["quests"]["zhCN"][175336]={["D"]="从巴列斯卡达上方的洞窟中采集暗色苔藓，带给黛尔德丽。",["O"]="从巴列斯卡达上方的洞窟中采集暗色苔藓，带给黛尔德丽。",["T"]="女巫的苔藓"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175336]=nil end
pfDB["quests"]["enUS"][175337]={["D"]="Bring the bucket of yak milk to Innkeeper Stonebraid in Dun Kazad.",["O"]="Bring the bucket of yak milk to Innkeeper Stonebraid in Dun Kazad.",["T"]="Milk for Beer"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175337]=nil end
pfDB["quests"]["zhCN"][175337]={["D"]="把那一桶牦牛奶带去丹卡扎德，交给旅店老板石辫。",["O"]="把那一桶牦牛奶带去丹卡扎德，交给旅店老板石辫。",["T"]="以奶换酒"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175337]=nil end
pfDB["quests"]["enUS"][175338]={["D"]="Deliver Gorlin's scroll to Ergrain Tattersail in Dun Kazad.",["O"]="Deliver Gorlin's scroll to Ergrain Tattersail in Dun Kazad.",["T"]="Gorlin's Scroll"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175338]=nil end
pfDB["quests"]["zhCN"][175338]={["D"]="把戈林的卷轴交给丹卡扎德的埃尔格兰·破帆。",["O"]="把戈林的卷轴交给丹卡扎德的埃尔格兰·破帆。",["T"]="戈林的卷轴"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175338]=nil end
pfDB["quests"]["enUS"][175339]={["D"]="Obtain a flawless Ealdfrost fox pelt in the area around Dun Kazad.",["O"]="Obtain a flawless Ealdfrost fox pelt in the area around Dun Kazad.",["T"]="White as Ealdfrost"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175339]=nil end
pfDB["quests"]["zhCN"][175339]={["D"]="在丹卡扎德一带取得一张无瑕的艾尔德弗罗斯特狐皮。",["O"]="在丹卡扎德一带取得一张无瑕的艾尔德弗罗斯特狐皮。",["T"]="白如艾尔德弗罗斯特"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175339]=nil end
pfDB["quests"]["enUS"][175340]={["D"]="Bring Durak's flowers to Martha Argos's grave in the cemetery of Kheled-Zaram.",["O"]="Bring Durak's flowers to Martha Argos's grave in the cemetery of Kheled-Zaram.",["T"]="No One to Bring Her Flowers"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175340]=nil end
pfDB["quests"]["zhCN"][175340]={["D"]="把杜拉克的花送到凯莱德-扎拉姆墓园中玛莎·阿戈斯的墓前。",["O"]="把杜拉克的花送到凯莱德-扎拉姆墓园中玛莎·阿戈斯的墓前。",["T"]="无人为她献花"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175340]=nil end
pfDB["quests"]["enUS"][175341]={["D"]="Gather Snowmirror Flowers in the area around Kheled-Zaram",["O"]="Gather Snowmirror Flowers in the area around Kheled-Zaram",["T"]="Hands That Heal"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175341]=nil end
pfDB["quests"]["zhCN"][175341]={["D"]="在凯莱德-扎拉姆一带采集雪镜花",["O"]="在凯莱德-扎拉姆一带采集雪镜花",["T"]="治愈之手"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175341]=nil end
pfDB["quests"]["enUS"][175342]={["D"]="Collect black warg pelts in the area around Andraste and Kerebor.",["O"]="Collect black warg pelts in the area around Andraste and Kerebor.",["T"]="A Rug, Most Likely"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175342]=nil end
pfDB["quests"]["zhCN"][175342]={["D"]="在安德拉斯特和凯雷博尔一带收集黑座狼皮。",["O"]="在安德拉斯特和凯雷博尔一带收集黑座狼皮。",["T"]="多半是块地毯"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175342]=nil end
pfDB["quests"]["enUS"][175343]={["D"]="Bring Vaelor's letter to Alcarian in Graysky.",["O"]="Bring Vaelor's letter to Alcarian in Graysky.",["T"]="Boring Peace"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175343]=nil end
pfDB["quests"]["zhCN"][175343]={["D"]="把瓦洛尔的信交给格雷斯基的阿尔卡里安。",["O"]="把瓦洛尔的信交给格雷斯基的阿尔卡里安。",["T"]="无聊的和平"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175343]=nil end
pfDB["quests"]["enUS"][175344]={["D"]="Defeat the undead monstrosities wandering the crypts of Hallow Wind.",["O"]="Defeat the undead monstrosities wandering the crypts of Hallow Wind.",["T"]="No Holy Dead"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175344]=nil end
pfDB["quests"]["zhCN"][175344]={["D"]="击败游荡在圣风地下墓穴中的亡灵怪物。",["O"]="击败游荡在圣风地下墓穴中的亡灵怪物。",["T"]="圣光之下无亡者"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175344]=nil end
pfDB["quests"]["enUS"][175345]={["D"]="Defeat the eagles prowling around Hallow Wind Abbey",["O"]="Defeat the eagles prowling around Hallow Wind Abbey",["T"]="Justice May Be Blind, But It Is Not Deaf"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175345]=nil end
pfDB["quests"]["zhCN"][175345]={["D"]="击败在圣风修道院周围盘旋的鹰",["O"]="击败在圣风修道院周围盘旋的鹰",["T"]="正义虽盲却不聋"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175345]=nil end
pfDB["quests"]["enUS"][175346]={["D"]="Report to Mountaineer Captain Kildar in Kharanos, so he may pass word to Ada Gumbad and alert Ironforge’s agents along the border.",["O"]="Report to Mountaineer Captain Kildar in Kharanos, so he may pass word to Ada Gumbad and alert Ironforge’s agents along the border.",["T"]="Agents Along The Border"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175346]=nil end
pfDB["quests"]["zhCN"][175346]={["D"]="向卡拉诺斯的巡山人队长基尔达报到，以便他把消息转达给艾达·冈巴德，并提醒铁炉堡在边境一带的眼线。",["O"]="向卡拉诺斯的巡山人队长基尔达报到，以便他把消息转达给艾达·冈巴德，并提醒铁炉堡在边境一带的眼线。",["T"]="边境上的眼线"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175346]=nil end
pfDB["quests"]["enUS"][175347]={["D"]="Collect Shadowed Ore in Ironbough Mine and find someone who can analyze it.",["O"]="Collect Shadowed Ore in Ironbough Mine and find someone who can analyze it.",["T"]="Shadowed Ore"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175347]=nil end
pfDB["quests"]["zhCN"][175347]={["D"]="在铁枝矿洞收集影蚀矿石，并找到能分析它的人。",["O"]="在铁枝矿洞收集影蚀矿石，并找到能分析它的人。",["T"]="影蚀矿石"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175347]=nil end
pfDB["quests"]["enUS"][175348]={["D"]="Report to Sir Draewyn at Graysky, and inform him of Dun Kazad's situation and the troubles they are facing.",["O"]="Report to Sir Draewyn at Graysky, and inform him of Dun Kazad's situation and the troubles they are facing.",["T"]="News for Graysky"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175348]=nil end
pfDB["quests"]["zhCN"][175348]={["D"]="向格雷斯基的德雷温爵士报到，向他禀明丹卡扎德的处境以及他们面临的麻烦。",["O"]="向格雷斯基的德雷温爵士报到，向他禀明丹卡扎德的处境以及他们面临的麻烦。",["T"]="格雷斯基的消息"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175348]=nil end
pfDB["quests"]["enUS"][175349]={["D"]="Deliver Hilda's Ointment to Ulira Greyvale in Dunshire.",["O"]="Deliver Hilda's Ointment to Ulira Greyvale in Dunshire.",["T"]="An Itch to Remedy"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175349]=nil end
pfDB["quests"]["zhCN"][175349]={["D"]="把希尔达的药膏送给邓希尔的乌莉拉·灰谷。",["O"]="把希尔达的药膏送给邓希尔的乌莉拉·灰谷。",["T"]="止痒良方"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175349]=nil end
pfDB["quests"]["enUS"][175350]={["D"]="Take Zelda's amulet to the cow in Cedwyn's stable, in Shadewell.",["O"]="Take Zelda's amulet to the cow in Cedwyn's stable, in Shadewell.",["T"]="Gentle Herd"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][175350]=nil end
pfDB["quests"]["zhCN"][175350]={["D"]="把泽尔达的护符送给影井塞德温马厩里的那头奶牛。",["O"]="把泽尔达的护符送给影井塞德温马厩里的那头奶牛。",["T"]="温顺的牛群"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175350]=nil end
pfDB["quests"]["enUS"][176000]={["D"]="Take the Strange Piece of Scrap to the salvage engineer at the Rebel Camp or at Grom'gol Base Camp.",["O"]="Take the Strange Piece of Scrap to the salvage engineer at the Rebel Camp or at Grom'gol Base Camp.",["T"]="A Strange Piece of Scrap"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][176000]=nil end
pfDB["quests"]["zhCN"][176000]={["D"]="把这块奇怪的废料交给叛军营或格罗姆高营地的回收工程师。",["O"]="把这块奇怪的废料交给叛军营或格罗姆高营地的回收工程师。",["T"]="一块奇怪的废料"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][176000]=nil end
pfDB["quests"]["enUS"][176001]={["D"]="Bring Fizzlebolt Gearwhistle 6 Salvaged Gearboxes from the Venture Co. in northern Stranglethorn, a Shredder Power Core from a Venture Co. Shredder and a Volatile Fuel Canister from the Venture Co. Base Camp.",["O"]="Bring Fizzlebolt Gearwhistle 6 Salvaged Gearboxes from the Venture Co. in northern Stranglethorn, a Shredder Power Core from a Venture Co. Shredder and a Volatile Fuel Canister from the Venture Co. Base Camp.",["T"]="One Goblin's Junk"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][176001]=nil end
pfDB["quests"]["zhCN"][176001]={["D"]="为菲兹尔博尔特·齿轮哨从荆棘谷北部的风险投资公司带回 6 个回收的齿轮箱、从风险投资公司伐木机取下一个伐木机动力核心，再从风险投资公司营地取下一只易挥发燃料罐。",["O"]="为菲兹尔博尔特·齿轮哨从荆棘谷北部的风险投资公司带回 6 个回收的齿轮箱、从风险投资公司伐木机取下一个伐木机动力核心，再从风险投资公司营地取下一只易挥发燃料罐。",["T"]="一只地精的破烂"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][176001]=nil end
pfDB["quests"]["enUS"][176002]={["D"]="Destroy the Haywire Lootbot Prototype at the Venture Co. Base Camp and bring its Calibrated Logic Core to Fizzlebolt Gearwhistle.",["O"]="Destroy the Haywire Lootbot Prototype at the Venture Co. Base Camp and bring its Calibrated Logic Core to Fizzlebolt Gearwhistle.",["T"]="Assembly Required"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][176002]=nil end
pfDB["quests"]["zhCN"][176002]={["D"]="摧毁风险投资公司营地的失控拾取机器人原型机，把它的校准逻辑核心带给菲兹尔博尔特·齿轮哨。",["O"]="摧毁风险投资公司营地的失控拾取机器人原型机，把它的校准逻辑核心带给菲兹尔博尔特·齿轮哨。",["T"]="需要组装"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][176002]=nil end
pfDB["quests"]["enUS"][176003]={["D"]="Use the Lootbot Field Remote, then let the Lootbot collect 8 Field Test Samples from Venture Co. workers you defeat in Stranglethorn.",["O"]="Use the Lootbot Field Remote, then let the Lootbot collect 8 Field Test Samples from Venture Co. workers you defeat in Stranglethorn.",["T"]="Field Testing"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][176003]=nil end
pfDB["quests"]["zhCN"][176003]={["D"]="使用拾取机器人实地遥控器，让拾取机器人从你在荆棘谷击败的风险投资公司工人身上采集 8 份实地测试样本。",["O"]="使用拾取机器人实地遥控器，让拾取机器人从你在荆棘谷击败的风险投资公司工人身上采集 8 份实地测试样本。",["T"]="实地测试"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][176003]=nil end
pfDB["quests"]["enUS"][176004]={["D"]="Take the Salvage License Application to Baron Revilgaz in Booty Bay.",["O"]="Take the Salvage License Application to Baron Revilgaz in Booty Bay.",["T"]="Licensed Salvage Assistant"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][176004]=nil end
pfDB["quests"]["zhCN"][176004]={["D"]="把回收许可证申请书交给藏宝海湾的雷维尔加兹男爵。",["O"]="把回收许可证申请书交给藏宝海湾的雷维尔加兹男爵。",["T"]="有照回收助手"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][176004]=nil end
pfDB["quests"]["enUS"][176011]={["D"]="Bring Grizzik Scrapsnatch 6 Salvaged Gearboxes from the Venture Co. in northern Stranglethorn, a Shredder Power Core from a Venture Co. Shredder and a Volatile Fuel Canister from the Venture Co. Base Camp.",["O"]="Bring Grizzik Scrapsnatch 6 Salvaged Gearboxes from the Venture Co. in northern Stranglethorn, a Shredder Power Core from a Venture Co. Shredder and a Volatile Fuel Canister from the Venture Co. Base Camp.",["T"]="One Goblin's Junk"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][176011]=nil end
pfDB["quests"]["zhCN"][176011]={["D"]="为格里兹克·拾荒者从荆棘谷北部的风险投资公司带回 6 个回收的齿轮箱、从风险投资公司伐木机取下一个伐木机动力核心，再从风险投资公司营地取下一只易挥发燃料罐。",["O"]="为格里兹克·拾荒者从荆棘谷北部的风险投资公司带回 6 个回收的齿轮箱、从风险投资公司伐木机取下一个伐木机动力核心，再从风险投资公司营地取下一只易挥发燃料罐。",["T"]="一只地精的破烂"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][176011]=nil end
pfDB["quests"]["enUS"][176012]={["D"]="Destroy the Haywire Lootbot Prototype at the Venture Co. Base Camp and bring its Calibrated Logic Core to Grizzik Scrapsnatch.",["O"]="Destroy the Haywire Lootbot Prototype at the Venture Co. Base Camp and bring its Calibrated Logic Core to Grizzik Scrapsnatch.",["T"]="Assembly Required"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][176012]=nil end
pfDB["quests"]["zhCN"][176012]={["D"]="摧毁风险投资公司营地的失控拾取机器人原型机，把它的校准逻辑核心带给格里兹克·拾荒者。",["O"]="摧毁风险投资公司营地的失控拾取机器人原型机，把它的校准逻辑核心带给格里兹克·拾荒者。",["T"]="需要组装"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][176012]=nil end
pfDB["quests"]["enUS"][176013]={["D"]="Use the Lootbot Field Remote, then let the Lootbot collect 8 Field Test Samples from Venture Co. workers you defeat in Stranglethorn.",["O"]="Use the Lootbot Field Remote, then let the Lootbot collect 8 Field Test Samples from Venture Co. workers you defeat in Stranglethorn.",["T"]="Field Testing"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][176013]=nil end
pfDB["quests"]["zhCN"][176013]={["D"]="使用拾取机器人实地遥控器，让拾取机器人从你在荆棘谷击败的风险投资公司工人身上采集 8 份实地测试样本。",["O"]="使用拾取机器人实地遥控器，让拾取机器人从你在荆棘谷击败的风险投资公司工人身上采集 8 份实地测试样本。",["T"]="实地测试"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][176013]=nil end
pfDB["quests"]["enUS"][176014]={["D"]="Take the Salvage License Application to Baron Revilgaz in Booty Bay.",["O"]="Take the Salvage License Application to Baron Revilgaz in Booty Bay.",["T"]="Licensed Salvage Assistant"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][176014]=nil end
pfDB["quests"]["zhCN"][176014]={["D"]="把回收许可证申请书交给藏宝海湾的雷维尔加兹男爵。",["O"]="把回收许可证申请书交给藏宝海湾的雷维尔加兹男爵。",["T"]="有照回收助手"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][176014]=nil end
pfDB["quests"]["enUS"][420458]={["D"]="Slay 3 players in 1v1 Honorable Combat in Winterspring. You and your target must have Treasure Hunter: Outland Dungeon active to receive kill credit.",["O"]="Slay 3 players in 1v1 Honorable Combat in Winterspring. You and your target must have Treasure Hunter: Outland Dungeon active to receive kill credit.",["T"]="Honorable Combat: Outland Dungeon [High Risk]"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][420458]=nil end
pfDB["quests"]["zhCN"][420458]={["D"]="在冬泉谷的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：外域地下城”才能获得击杀 credit。",["O"]="在冬泉谷的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：外域地下城”才能获得击杀 credit。",["T"]="荣誉战斗：外域地下城（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][420458]=nil end
pfDB["quests"]["enUS"][420459]={["D"]="Slay 3 players in 1v1 Honorable Combat in Winterspring. You and your target must have Treasure Hunter: Heroic Outland Dungeon active to receive kill credit.",["O"]="Slay 3 players in 1v1 Honorable Combat in Winterspring. You and your target must have Treasure Hunter: Heroic Outland Dungeon active to receive kill credit.",["T"]="Honorable Combat: Heroic Outland Dungeon [High Risk]"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][420459]=nil end
pfDB["quests"]["zhCN"][420459]={["D"]="在冬泉谷的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：英雄外域地下城”才能获得击杀 credit。",["O"]="在冬泉谷的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：英雄外域地下城”才能获得击杀 credit。",["T"]="荣誉战斗：英雄外域地下城（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][420459]=nil end
pfDB["quests"]["enUS"][420460]={["D"]="Slay 3 players in 1v1 Honorable Combat in Winterspring. You and your target must have Treasure Hunter: Karazhan active to receive kill credit.",["O"]="Slay 3 players in 1v1 Honorable Combat in Winterspring. You and your target must have Treasure Hunter: Karazhan active to receive kill credit.",["T"]="Honorable Combat: Karazhan [High Risk]"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][420460]=nil end
pfDB["quests"]["zhCN"][420460]={["D"]="在冬泉谷的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：卡拉赞”才能获得击杀 credit。",["O"]="在冬泉谷的1v1荣誉战斗中击杀3名玩家。你和目标都必须激活“寻宝猎人：卡拉赞”才能获得击杀 credit。",["T"]="荣誉战斗：卡拉赞（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][420460]=nil end
pfDB["quests"]["enUS"][967082]={["D"]="Travel to Plaguewood in Eastern Plaguelands and destroy the Scourge. You MUST have For the Alliance! enabled to progress this quest.",["O"]="Travel to Plaguewood in Eastern Plaguelands and destroy the Scourge. You MUST have For the Alliance! enabled to progress this quest.",["T"]="Alliance Expedition: Plaguewood Burnout (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][967082]=nil end
pfDB["quests"]["zhCN"][967082]={["D"]="前往东瘟疫之地的病木林并消灭天灾。你必须启用“为了联盟！”才能推进此任务。",["O"]="前往东瘟疫之地的病木林并消灭天灾。你必须启用“为了联盟！”才能推进此任务。",["T"]="联盟远征：病木林焚毁（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][967082]=nil end
pfDB["quests"]["enUS"][967083]={["D"]="Travel to Tyr's Hand in Eastern Plaguelands and destroy the Scarlet Crusade. You MUST have For the Alliance! enabled to progress this quest.",["O"]="Travel to Tyr's Hand in Eastern Plaguelands and destroy the Scarlet Crusade. You MUST have For the Alliance! enabled to progress this quest.",["T"]="Alliance Expedition: Scarlet Butchery (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][967083]=nil end
pfDB["quests"]["zhCN"][967083]={["D"]="前往东瘟疫之地的提尔之手并消灭血色十字军。你必须启用“为了联盟！”才能推进此任务。",["O"]="前往东瘟疫之地的提尔之手并消灭血色十字军。你必须启用“为了联盟！”才能推进此任务。",["T"]="联盟远征：血色屠杀（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][967083]=nil end
pfDB["quests"]["enUS"][967084]={["D"]="Travel to Winterfall Village in Winterspring and destroy the Winterfall Furbolgs. You MUST have For the Alliance! enabled to progress this quest.",["O"]="Travel to Winterfall Village in Winterspring and destroy the Winterfall Furbolgs. You MUST have For the Alliance! enabled to progress this quest.",["T"]="Alliance Expedition: Winterfall Maul (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][967084]=nil end
pfDB["quests"]["zhCN"][967084]={["D"]="前往冬泉谷的冬泉村并消灭冬泉熊怪。你必须启用“为了联盟！”才能推进此任务。",["O"]="前往冬泉谷的冬泉村并消灭冬泉熊怪。你必须启用“为了联盟！”才能推进此任务。",["T"]="联盟远征：冬泉重击（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][967084]=nil end
pfDB["quests"]["enUS"][967085]={["D"]="Travel to Frostsaber Rock in Winterspring and destroy the Frostsabers. You MUST have For the Alliance! enabled to progress this quest.",["O"]="Travel to Frostsaber Rock in Winterspring and destroy the Frostsabers. You MUST have For the Alliance! enabled to progress this quest.",["T"]="Alliance Expedition: Frostsaber Fray (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][967085]=nil end
pfDB["quests"]["zhCN"][967085]={["D"]="前往冬泉谷的霜刃石并消灭霜刃豹。你必须启用“为了联盟！”才能推进此任务。",["O"]="前往冬泉谷的霜刃石并消灭霜刃豹。你必须启用“为了联盟！”才能推进此任务。",["T"]="联盟远征：霜刃豹争斗（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][967085]=nil end
pfDB["quests"]["enUS"][967097]={["D"]="Travel to Owl Wing Thicket or the Hidden Grove in Winterspring and destroy the Owlbeasts. You MUST have For the Alliance! enabled to progress this quest.",["O"]="Travel to Owl Wing Thicket or the Hidden Grove in Winterspring and destroy the Owlbeasts. You MUST have For the Alliance! enabled to progress this quest.",["T"]="Alliance Expedition: Owlbeast Onslaught (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][967097]=nil end
pfDB["quests"]["zhCN"][967097]={["D"]="前往冬泉谷的枭翼丛林或隐秘林地并消灭枭兽。你必须启用“为了联盟！”才能推进此任务。",["O"]="前往冬泉谷的枭翼丛林或隐秘林地并消灭枭兽。你必须启用“为了联盟！”才能推进此任务。",["T"]="联盟远征：枭兽猛攻（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][967097]=nil end
pfDB["quests"]["enUS"][967098]={["D"]="Travel to Mazthoril in Winterspring and destroy the Cobalt Wyrmkin. You MUST have For the Alliance! enabled to progress this quest.",["O"]="Travel to Mazthoril in Winterspring and destroy the Cobalt Wyrmkin. You MUST have For the Alliance! enabled to progress this quest.",["T"]="Alliance Expedition: Cobalt Culling (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][967098]=nil end
pfDB["quests"]["zhCN"][967098]={["D"]="前往冬泉谷的麦索瑞尔并消灭钴蓝龙人。你必须启用“为了联盟！”才能推进此任务。",["O"]="前往冬泉谷的麦索瑞尔并消灭钴蓝龙人。你必须启用“为了联盟！”才能推进此任务。",["T"]="联盟远征：钴蓝清除（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][967098]=nil end
pfDB["quests"]["enUS"][980019]={["D"]="Slay Zaxxis Raiders and obtain Ethereal Technology from The Heap.",["O"]="Slay Zaxxis Raiders and obtain Ethereal Technology from The Heap.",["T"]="For The Alliance: A Heap of... (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980019]=nil end
pfDB["quests"]["zhCN"][980019]={["D"]="杀死扎克斯突袭者并从废料堆获取虚灵科技。",["O"]="杀死扎克斯突袭者并从废料堆获取虚灵科技。",["T"]="为了联盟：一堆……（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980019]=nil end
pfDB["quests"]["enUS"][980104]={["D"]="Assassinate Subjugator Vaz'shir and kill Terrorguards inside Oshu'gun.",["O"]="Assassinate Subjugator Vaz'shir and kill Terrorguards inside Oshu'gun.",["T"]="War in Nagrand: Terrifying Descent (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980104]=nil end
pfDB["quests"]["zhCN"][980104]={["D"]="刺杀征服者瓦兹希尔并杀死奥舒冈内的恐怖守卫。",["O"]="刺杀征服者瓦兹希尔并杀死奥舒冈内的恐怖守卫。",["T"]="纳格兰之战：恐怖下降（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980104]=nil end
pfDB["quests"]["enUS"][980105]={["D"]="Assassinate Zorbo the Advisor and the Warmaul Ogres in Laughing Skull Ruins.",["O"]="Assassinate Zorbo the Advisor and the Warmaul Ogres in Laughing Skull Ruins.",["T"]="War in Nagrand: Bad Advice (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980105]=nil end
pfDB["quests"]["zhCN"][980105]={["D"]="刺杀顾问佐尔博以及大笑骷髅废墟中的战槌食人魔。",["O"]="刺杀顾问佐尔博以及大笑骷髅废墟中的战槌食人魔。",["T"]="纳格兰之战：糟糕的建议（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980105]=nil end
pfDB["quests"]["enUS"][980106]={["D"]="Kill the Deathshadow Cultists at Twilight Ridge.",["O"]="Kill the Deathshadow Cultists at Twilight Ridge.",["T"]="War in Nagrand: War of the Ridge (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980106]=nil end
pfDB["quests"]["zhCN"][980106]={["D"]="杀死暮光岭的死亡之影邪教徒。",["O"]="杀死暮光岭的死亡之影邪教徒。",["T"]="纳格兰之战：山脊之战（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980106]=nil end
pfDB["quests"]["enUS"][980107]={["D"]="Slay Forge Camp Overseers and their followers in Forge Camp: Hate and Forge Camp: Fear.",["O"]="Slay Forge Camp Overseers and their followers in Forge Camp: Hate and Forge Camp: Fear.",["T"]="War in Nagrand: Hate and Fear (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980107]=nil end
pfDB["quests"]["zhCN"][980107]={["D"]="杀死仇恨锻造营地和恐惧锻造营地的锻造营地监工及其追随者。",["O"]="杀死仇恨锻造营地和恐惧锻造营地的锻造营地监工及其追随者。",["T"]="纳格兰之战：仇恨与恐惧（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980107]=nil end
pfDB["quests"]["enUS"][980112]={["D"]="Assassinate the Bladespire Ogres outside Gruul's Lair.",["O"]="Assassinate the Bladespire Ogres outside Gruul's Lair.",["T"]="War in Blade's Edge: A Gruuling Task (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980112]=nil end
pfDB["quests"]["zhCN"][980112]={["D"]="刺杀格鲁尔巢穴外的刀塔食人魔。",["O"]="刺杀格鲁尔巢穴外的刀塔食人魔。",["T"]="刀锋山之战：格鲁尔的任务（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980112]=nil end
pfDB["quests"]["enUS"][980113]={["D"]="Execute Baelmon the Hound-Master and his minions in Death's Door.",["O"]="Execute Baelmon the Hound-Master and his minions in Death's Door.",["T"]="War in Blade's Edge: Death Trap (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980113]=nil end
pfDB["quests"]["zhCN"][980113]={["D"]="在死亡之门处决猎犬大师贝尔蒙及其爪牙。",["O"]="在死亡之门处决猎犬大师贝尔蒙及其爪牙。",["T"]="刀锋山之战：死亡陷阱（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980113]=nil end
pfDB["quests"]["enUS"][980114]={["D"]="Destroy the Abyssal Flamebringes, Shard-Hide Boars and Wrath Hounds atop the Vortex Pinnacle.",["O"]="Destroy the Abyssal Flamebringes, Shard-Hide Boars and Wrath Hounds atop the Vortex Pinnacle.",["T"]="War in Blade's Edge: An Ogri'normous Hunt (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980114]=nil end
pfDB["quests"]["zhCN"][980114]={["D"]="消灭旋涡尖塔顶部的深渊烈焰使者、碎皮野猪和愤怒猎犬。",["O"]="消灭旋涡尖塔顶部的深渊烈焰使者、碎皮野猪和愤怒猎犬。",["T"]="刀锋山之战：巨大的狩猎（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980114]=nil end
pfDB["quests"]["enUS"][980115]={["D"]="Collect the bounty on Grishna Scorncrows, Grishna Harbingers and the Grishna Matriarch.",["O"]="Collect the bounty on Grishna Scorncrows, Grishna Harbingers and the Grishna Matriarch.",["T"]="War in Blade's Edge: Crow's Catch (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980115]=nil end
pfDB["quests"]["zhCN"][980115]={["D"]="收集格里什纳蔑鸦、格里什纳先驱和格里什纳女族长的赏金。",["O"]="收集格里什纳蔑鸦、格里什纳先驱和格里什纳女族长的赏金。",["T"]="刀锋山之战：乌鸦的捕获（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980115]=nil end
pfDB["quests"]["enUS"][980120]={["D"]="Hunt down the wildlife inside Eco-Dome Midrealm.",["O"]="Hunt down the wildlife inside Eco-Dome Midrealm.",["T"]="War in Netherstorm: Enter the Eco-Dome! (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980120]=nil end
pfDB["quests"]["zhCN"][980120]={["D"]="猎杀生态穹顶中间领域内的野生动物。",["O"]="猎杀生态穹顶中间领域内的野生动物。",["T"]="虚空风暴之战：进入生态穹顶！（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980120]=nil end
pfDB["quests"]["enUS"][980121]={["D"]="Slay Cragskaar and the Farahlon Breakers in Netherstone.",["O"]="Slay Cragskaar and the Farahlon Breakers in Netherstone.",["T"]="War in Netherstorm: Break the Breakers (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980121]=nil end
pfDB["quests"]["zhCN"][980121]={["D"]="杀死虚空石的克拉格斯卡尔和法拉隆碎裂者。",["O"]="杀死虚空石的克拉格斯卡尔和法拉隆碎裂者。",["T"]="虚空风暴之战：击破碎裂者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980121]=nil end
pfDB["quests"]["enUS"][980122]={["D"]="Clear out the Trellium Mine below Manaforge Ara and Access Shaft Zeon below Manaforge Ultris.",["O"]="Clear out the Trellium Mine below Manaforge Ara and Access Shaft Zeon below Manaforge Ultris.",["T"]="War in Netherstorm: What's Yours is Mine (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980122]=nil end
pfDB["quests"]["zhCN"][980122]={["D"]="清空法力熔炉阿拉下方的特雷利姆矿和法力熔炉乌提斯下方的泽恩通道。",["O"]="清空法力熔炉阿拉下方的特雷利姆矿和法力熔炉乌提斯下方的泽恩通道。",["T"]="虚空风暴之战：你的就是我的（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980122]=nil end
pfDB["quests"]["enUS"][980123]={["D"]="Lay waste to the forces in Manaforge Duro and Manaforge Coruu.",["O"]="Lay waste to the forces in Manaforge Duro and Manaforge Coruu.",["T"]="War in Netherstorm: War Forged (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980123]=nil end
pfDB["quests"]["zhCN"][980123]={["D"]="摧毁法力熔炉杜罗和法力熔炉科鲁的部队。",["O"]="摧毁法力熔炉杜罗和法力熔炉科鲁的部队。",["T"]="虚空风暴之战：战争锻造（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980123]=nil end
pfDB["quests"]["enUS"][980128]={["D"]="Exterminate the Naga in Coilskar Cistern.",["O"]="Exterminate the Naga in Coilskar Cistern.",["T"]="War in Shadowmoon: Draining the Cistern (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980128]=nil end
pfDB["quests"]["zhCN"][980128]={["D"]="消灭盘牙蓄水池的纳迦。",["O"]="消灭盘牙蓄水池的纳迦。",["T"]="影月谷之战：排干蓄水池（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980128]=nil end
pfDB["quests"]["enUS"][980131]={["D"]="Slaughter the Dragonmaw Peons and the Dragonmaw Ascendants overseeing them at the Netherwing Ledge",["O"]="Slaughter the Dragonmaw Peons and the Dragonmaw Ascendants overseeing them at the Netherwing Ledge",["T"]="War in Shadowmoon: Work Ascended (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980131]=nil end
pfDB["quests"]["zhCN"][980131]={["D"]="在灵翼浮岛屠杀龙喉苦工和监管他们的龙喉晋升者。",["O"]="在灵翼浮岛屠杀龙喉苦工和监管他们的龙喉晋升者。",["T"]="影月谷之战：工作晋升（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980131]=nil end
pfDB["quests"]["enUS"][980204]={["D"]="Collect the bounty on Subjugator Vaz'shir and Terrorguards.",["O"]="Collect the bounty on Subjugator Vaz'shir and Terrorguards.",["T"]="For The Horde: Terrifying Descent (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980204]=nil end
pfDB["quests"]["zhCN"][980204]={["D"]="收集征服者瓦兹希尔和恐怖守卫的赏金。",["O"]="收集征服者瓦兹希尔和恐怖守卫的赏金。",["T"]="为了部落：恐怖下降（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980204]=nil end
pfDB["quests"]["enUS"][980205]={["D"]="Collect the bounty on Zorbo the Advisor and the Warmaul Ogres.",["O"]="Collect the bounty on Zorbo the Advisor and the Warmaul Ogres.",["T"]="For The Horde: Bad Advice (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980205]=nil end
pfDB["quests"]["zhCN"][980205]={["D"]="收集顾问佐尔博和战槌食人魔的赏金。",["O"]="收集顾问佐尔博和战槌食人魔的赏金。",["T"]="为了部落：糟糕的建议（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980205]=nil end
pfDB["quests"]["enUS"][980206]={["D"]="Collect the bounty on the Deathshadow Followers in Twilight Ridge.",["O"]="Collect the bounty on the Deathshadow Followers in Twilight Ridge.",["T"]="For The Horde: War of the Ridge (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980206]=nil end
pfDB["quests"]["zhCN"][980206]={["D"]="收集暮光岭死亡之影追随者的赏金。",["O"]="收集暮光岭死亡之影追随者的赏金。",["T"]="为了部落：山脊之战（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980206]=nil end
pfDB["quests"]["enUS"][980207]={["D"]="Collect the bounty on Forge Camp Overseers and their followers.",["O"]="Collect the bounty on Forge Camp Overseers and their followers.",["T"]="For The Horde: Hate and Fear (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980207]=nil end
pfDB["quests"]["zhCN"][980207]={["D"]="收集锻造营地监工及其追随者的赏金。",["O"]="收集锻造营地监工及其追随者的赏金。",["T"]="为了部落：仇恨与恐惧（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980207]=nil end
pfDB["quests"]["enUS"][980212]={["D"]="Collect the bounty on the Bladespire Ogres outside Gruul's Lair.",["O"]="Collect the bounty on the Bladespire Ogres outside Gruul's Lair.",["T"]="For The Horde: A Gruuling Task (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980212]=nil end
pfDB["quests"]["zhCN"][980212]={["D"]="收集格鲁尔巢穴外刀塔食人魔的赏金。",["O"]="收集格鲁尔巢穴外刀塔食人魔的赏金。",["T"]="为了部落：格鲁尔的任务（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980212]=nil end
pfDB["quests"]["enUS"][980213]={["D"]="Collect the bounty on Baelmon the Hound-Master and his minions in Death's Door.",["O"]="Collect the bounty on Baelmon the Hound-Master and his minions in Death's Door.",["T"]="For The Horde: Death Trap (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980213]=nil end
pfDB["quests"]["zhCN"][980213]={["D"]="收集死亡之门处猎犬大师贝尔蒙及其爪牙的赏金。",["O"]="收集死亡之门处猎犬大师贝尔蒙及其爪牙的赏金。",["T"]="为了部落：死亡陷阱（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980213]=nil end
pfDB["quests"]["enUS"][980214]={["D"]="Collect the bounty on Abyssal Flamebringes, Shard-Hide Boars and Wrath Hounds atop the Vortex Pinnacle.",["O"]="Collect the bounty on Abyssal Flamebringes, Shard-Hide Boars and Wrath Hounds atop the Vortex Pinnacle.",["T"]="For The Horde: An Ogri'normous Hunt (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980214]=nil end
pfDB["quests"]["zhCN"][980214]={["D"]="收集旋涡尖塔顶部深渊烈焰使者、碎皮野猪和愤怒猎犬的赏金。",["O"]="收集旋涡尖塔顶部深渊烈焰使者、碎皮野猪和愤怒猎犬的赏金。",["T"]="为了部落：巨大的狩猎（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980214]=nil end
pfDB["quests"]["enUS"][980215]={["D"]="Collect the bounty on Grishna Scorncrows, Grishna Harbingers and the Grishna Matriarch.",["O"]="Collect the bounty on Grishna Scorncrows, Grishna Harbingers and the Grishna Matriarch.",["T"]="For The Horde: Crow's Catch (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980215]=nil end
pfDB["quests"]["zhCN"][980215]={["D"]="收集格里什纳蔑鸦、格里什纳先驱和格里什纳女族长的赏金。",["O"]="收集格里什纳蔑鸦、格里什纳先驱和格里什纳女族长的赏金。",["T"]="为了部落：乌鸦的捕获（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980215]=nil end
pfDB["quests"]["enUS"][980220]={["D"]="Hunt down the wildlife inside Eco-Dome Midrealm.",["O"]="Hunt down the wildlife inside Eco-Dome Midrealm.",["T"]="For The Horde: Enter the Eco-Dome! (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980220]=nil end
pfDB["quests"]["zhCN"][980220]={["D"]="猎杀生态穹顶中间领域内的野生动物。",["O"]="猎杀生态穹顶中间领域内的野生动物。",["T"]="为了部落：进入生态穹顶！（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980220]=nil end
pfDB["quests"]["enUS"][980221]={["D"]="Slay Cragskaar and the Farahlon Breakers in Netherstone.",["O"]="Slay Cragskaar and the Farahlon Breakers in Netherstone.",["T"]="For The Horde: Break the Breakers (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980221]=nil end
pfDB["quests"]["zhCN"][980221]={["D"]="杀死虚空石的克拉格斯卡尔和法拉隆碎裂者。",["O"]="杀死虚空石的克拉格斯卡尔和法拉隆碎裂者。",["T"]="为了部落：击破碎裂者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980221]=nil end
pfDB["quests"]["enUS"][980222]={["D"]="Clear out the Trellium Mine below Manaforge Ara and Access Shaft Zeon below Manaforge Ultris.",["O"]="Clear out the Trellium Mine below Manaforge Ara and Access Shaft Zeon below Manaforge Ultris.",["T"]="For The Horde: What's Yours is Mine (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980222]=nil end
pfDB["quests"]["zhCN"][980222]={["D"]="清空法力熔炉阿拉下方的特雷利姆矿和法力熔炉乌提斯下方的泽恩通道。",["O"]="清空法力熔炉阿拉下方的特雷利姆矿和法力熔炉乌提斯下方的泽恩通道。",["T"]="为了部落：你的就是我的（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980222]=nil end
pfDB["quests"]["enUS"][980223]={["D"]="Lay waste to the forces in Manaforge Duro and Manaforge Coruu.",["O"]="Lay waste to the forces in Manaforge Duro and Manaforge Coruu.",["T"]="For The Horde: War Forged (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980223]=nil end
pfDB["quests"]["zhCN"][980223]={["D"]="摧毁法力熔炉杜罗和法力熔炉科鲁的部队。",["O"]="摧毁法力熔炉杜罗和法力熔炉科鲁的部队。",["T"]="为了部落：战争锻造（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980223]=nil end
pfDB["quests"]["enUS"][980228]={["D"]="Exterminate the Naga in Coilskar Cistern.",["O"]="Exterminate the Naga in Coilskar Cistern.",["T"]="For The Horde: Draining the Cistern (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980228]=nil end
pfDB["quests"]["zhCN"][980228]={["D"]="消灭盘牙蓄水池的纳迦。",["O"]="消灭盘牙蓄水池的纳迦。",["T"]="为了部落：排干蓄水池（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980228]=nil end
pfDB["quests"]["enUS"][980231]={["D"]="Slaughter the Dragonmaw Peons and the Dragonmaw Ascendants overseeing them at the Netherwing Ledge",["O"]="Slaughter the Dragonmaw Peons and the Dragonmaw Ascendants overseeing them at the Netherwing Ledge",["T"]="For The Horde: Work Ascended (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980231]=nil end
pfDB["quests"]["zhCN"][980231]={["D"]="在灵翼浮岛屠杀龙喉苦工和监管他们的龙喉晋升者。",["O"]="在灵翼浮岛屠杀龙喉苦工和监管他们的龙喉晋升者。",["T"]="为了部落：工作晋升（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980231]=nil end
pfDB["quests"]["enUS"][980232]={["D"]="Eliminate the Vir'aani ethereals outside Oshu'gun.",["O"]="Eliminate the Vir'aani ethereals outside Oshu'gun.",["T"]="War in Nagrand: Crystal Clear Solution (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980232]=nil end
pfDB["quests"]["zhCN"][980232]={["D"]="消灭奥舒冈外的维拉尼虚灵。",["O"]="消灭奥舒冈外的维拉尼虚灵。",["T"]="纳格兰之战：水晶般清晰的解决方案（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980232]=nil end
pfDB["quests"]["enUS"][980233]={["D"]="Slay Voidspawn outside Oshu'gun.",["O"]="Slay Voidspawn outside Oshu'gun.",["T"]="War in Nagrand: Fields of Shadow (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980233]=nil end
pfDB["quests"]["zhCN"][980233]={["D"]="杀死奥舒冈外的虚空生物。",["O"]="杀死奥舒冈外的虚空生物。",["T"]="纳格兰之战：暗影之野（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980233]=nil end
pfDB["quests"]["enUS"][980234]={["D"]="Kill the Boulderfist Ogres at Northwind Cleft and Southwind Cleft.",["O"]="Kill the Boulderfist Ogres at Northwind Cleft and Southwind Cleft.",["T"]="War in Nagrand: Bury the Boulderfist (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980234]=nil end
pfDB["quests"]["zhCN"][980234]={["D"]="杀死北风裂谷和南风裂谷的石拳食人魔。",["O"]="杀死北风裂谷和南风裂谷的石拳食人魔。",["T"]="纳格兰之战：埋葬石拳（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980234]=nil end
pfDB["quests"]["enUS"][980235]={["D"]="Exterminate the Muck Spawn below Halaa.",["O"]="Exterminate the Muck Spawn below Halaa.",["T"]="War in Nagrand: Muck This (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980235]=nil end
pfDB["quests"]["zhCN"][980235]={["D"]="消灭哈兰下方的泥浆生物。",["O"]="消灭哈兰下方的泥浆生物。",["T"]="纳格兰之战：清理泥浆（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980235]=nil end
pfDB["quests"]["enUS"][980239]={["D"]="Exterminate the Lesser Nether Drake and Crystal Flayer residing in Singing Ridge.",["O"]="Exterminate the Lesser Nether Drake and Crystal Flayer residing in Singing Ridge.",["T"]="War in Blade's Edge: Silence Singing Ridge (High Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980239]=nil end
pfDB["quests"]["zhCN"][980239]={["D"]="消灭居住在歌唱山脊的小型虚空龙和水晶剥皮者。",["O"]="消灭居住在歌唱山脊的小型虚空龙和水晶剥皮者。",["T"]="刀锋山之战：沉默歌唱山脊（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980239]=nil end
pfDB["quests"]["enUS"][980242]={["D"]="Slay the Gan'arg Engineers and Mo'arg Doomsmiths",["O"]="Slay the Gan'arg Engineers and Mo'arg Doomsmiths",["T"]="War in Netherstorm: 100% Quality Engineering (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980242]=nil end
pfDB["quests"]["zhCN"][980242]={["D"]="杀死甘纳尔工程师和莫尔戈末日铁匠。",["O"]="杀死甘纳尔工程师和莫尔戈末日铁匠。",["T"]="虚空风暴之战：100%优质工程（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980242]=nil end
pfDB["quests"]["enUS"][980243]={["D"]="Exact revenge on the Hound of Culuthas and Eye of Culuthas residing in the Ruins of Farahlon.",["O"]="Exact revenge on the Hound of Culuthas and Eye of Culuthas residing in the Ruins of Farahlon.",["T"]="War in Netherstorm: The Ruins Have Eyes (High Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980243]=nil end
pfDB["quests"]["zhCN"][980243]={["D"]="向居住在法拉隆废墟的库鲁萨斯猎犬和库鲁萨斯之眼复仇。",["O"]="向居住在法拉隆废墟的库鲁萨斯猎犬和库鲁萨斯之眼复仇。",["T"]="虚空风暴之战：废墟有眼（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980243]=nil end
pfDB["quests"]["enUS"][980248]={["D"]="Slay the Coilskar Sirens residing in Coilskar Point.",["O"]="Slay the Coilskar Sirens residing in Coilskar Point.",["T"]="War in Shadowmoon: Siren Alarm (High Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980248]=nil end
pfDB["quests"]["zhCN"][980248]={["D"]="杀死居住在盘牙哨站的盘牙海妖。",["O"]="杀死居住在盘牙哨站的盘牙海妖。",["T"]="影月谷之战：海妖警报（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980248]=nil end
pfDB["quests"]["enUS"][980249]={["D"]="Slaughter the Felfire Diemetradons and Felboars residing in the Magma Fields.",["O"]="Slaughter the Felfire Diemetradons and Felboars residing in the Magma Fields.",["T"]="War in Shadowmoon: Magmafied Hunt (High Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980249]=nil end
pfDB["quests"]["zhCN"][980249]={["D"]="屠杀居住在岩浆之地的魔火双帆龙和魔猪。",["O"]="屠杀居住在岩浆之地的魔火双帆龙和魔猪。",["T"]="影月谷之战：岩浆化狩猎（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980249]=nil end
pfDB["quests"]["enUS"][980252]={["D"]="Assassinate the Feralfen denziens within Zangarmarsh.",["O"]="Assassinate the Feralfen denziens within Zangarmarsh.",["T"]="War in Zangarmarsh: Lost Tribes (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980252]=nil end
pfDB["quests"]["zhCN"][980252]={["D"]="刺杀赞加沼泽内的费拉芬居民。",["O"]="刺杀赞加沼泽内的费拉芬居民。",["T"]="赞加沼泽之战：失落部族（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980252]=nil end
pfDB["quests"]["enUS"][980253]={["D"]="Assassinate the Darkcrest denziens within Zangarmarsh.",["O"]="Assassinate the Darkcrest denziens within Zangarmarsh.",["T"]="War in Zangarmarsh: The Darkcrest (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980253]=nil end
pfDB["quests"]["zhCN"][980253]={["D"]="刺杀赞加沼泽内的暗冠居民。",["O"]="刺杀赞加沼泽内的暗冠居民。",["T"]="赞加沼泽之战：暗冠（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980253]=nil end
pfDB["quests"]["enUS"][980254]={["D"]="Assassinate denziens of the Dead Mire within Zangarmarsh.",["O"]="Assassinate denziens of the Dead Mire within Zangarmarsh.",["T"]="War in Zangarmarsh: The Dead Mire (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980254]=nil end
pfDB["quests"]["zhCN"][980254]={["D"]="刺杀赞加沼泽内死亡泥沼的居民。",["O"]="刺杀赞加沼泽内死亡泥沼的居民。",["T"]="赞加沼泽之战：死亡泥沼（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980254]=nil end
pfDB["quests"]["enUS"][980255]={["D"]="Assassinate the Bloodscale Grounds denziens within Zangarmarsh.",["O"]="Assassinate the Bloodscale Grounds denziens within Zangarmarsh.",["T"]="War in Zangarmarsh: Bloodscale Nagas (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980255]=nil end
pfDB["quests"]["zhCN"][980255]={["D"]="刺杀赞加沼泽内血鳞之地的居民。",["O"]="刺杀赞加沼泽内血鳞之地的居民。",["T"]="赞加沼泽之战：血鳞纳迦（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980255]=nil end
pfDB["quests"]["enUS"][980256]={["D"]="Assassinate denziens of the The Spawning Glen within Zangarmarsh.",["O"]="Assassinate denziens of the The Spawning Glen within Zangarmarsh.",["T"]="War in Zangarmarsh: The Spawning Glen (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980256]=nil end
pfDB["quests"]["zhCN"][980256]={["D"]="刺杀赞加沼泽内产卵林地的居民。",["O"]="刺杀赞加沼泽内产卵林地的居民。",["T"]="赞加沼泽之战：产卵林地（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980256]=nil end
pfDB["quests"]["enUS"][980257]={["D"]="Assassinate denziens of Ango'rosh within Zangarmarsh.",["O"]="Assassinate denziens of Ango'rosh within Zangarmarsh.",["T"]="War in Zangarmarsh: The Ango'rosh Grounds (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980257]=nil end
pfDB["quests"]["zhCN"][980257]={["D"]="刺杀赞加沼泽内安戈罗什的居民。",["O"]="刺杀赞加沼泽内安戈罗什的居民。",["T"]="赞加沼泽之战：安戈罗什营地（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980257]=nil end
pfDB["quests"]["enUS"][980258]={["D"]="Assassinate denziens of Ango'rosh within Zangarmarsh.",["O"]="Assassinate denziens of Ango'rosh within Zangarmarsh.",["T"]="War in Zangarmarsh: The Ango'rosh Stronghold (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980258]=nil end
pfDB["quests"]["zhCN"][980258]={["D"]="刺杀赞加沼泽内安戈罗什的居民。",["O"]="刺杀赞加沼泽内安戈罗什的居民。",["T"]="赞加沼泽之战：安戈罗什要塞（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980258]=nil end
pfDB["quests"]["enUS"][980259]={["D"]="Assassinate denziens of Barrier Hills within Terokkar.",["O"]="Assassinate denziens of Barrier Hills within Terokkar.",["T"]="War in Terokkar: The Barrier Hills (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980259]=nil end
pfDB["quests"]["zhCN"][980259]={["D"]="刺杀泰罗卡内屏障山丘的居民。",["O"]="刺杀泰罗卡内屏障山丘的居民。",["T"]="泰罗卡之战：屏障山丘（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980259]=nil end
pfDB["quests"]["enUS"][980260]={["D"]="Assassinate denziens of Tuurem within Terokkar.",["O"]="Assassinate denziens of Tuurem within Terokkar.",["T"]="War in Terokkar: Tuurem (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980260]=nil end
pfDB["quests"]["zhCN"][980260]={["D"]="刺杀泰罗卡内图雷姆的居民。",["O"]="刺杀泰罗卡内图雷姆的居民。",["T"]="泰罗卡之战：图雷姆（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980260]=nil end
pfDB["quests"]["enUS"][980261]={["D"]="Assassinate denziens of Firewing Point within Terokkar.",["O"]="Assassinate denziens of Firewing Point within Terokkar.",["T"]="War in Terokkar: Firewing Point (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980261]=nil end
pfDB["quests"]["zhCN"][980261]={["D"]="刺杀泰罗卡内火翼岗哨的居民。",["O"]="刺杀泰罗卡内火翼岗哨的居民。",["T"]="泰罗卡之战：火翼岗哨（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980261]=nil end
pfDB["quests"]["enUS"][980262]={["D"]="Assassinate denziens of Skettis within Terrokar.",["O"]="Assassinate denziens of Skettis within Terrokar.",["T"]="War in Terokkar: Skettis (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980262]=nil end
pfDB["quests"]["zhCN"][980262]={["D"]="刺杀泰罗卡内斯克提斯的居民。",["O"]="刺杀泰罗卡内斯克提斯的居民。",["T"]="泰罗卡之战：斯克提斯（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980262]=nil end
pfDB["quests"]["enUS"][980263]={["D"]="Assassinate denziens of Veil Shalas within Terokkar.",["O"]="Assassinate denziens of Veil Shalas within Terokkar.",["T"]="War in Terokkar: Veil Shalas (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980263]=nil end
pfDB["quests"]["zhCN"][980263]={["D"]="刺杀泰罗卡内沙拉斯面纱的居民。",["O"]="刺杀泰罗卡内沙拉斯面纱的居民。",["T"]="泰罗卡之战：沙拉斯面纱（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980263]=nil end
pfDB["quests"]["enUS"][980264]={["D"]="Assassinate denziens of Tomb of Lights within Terokkar.",["O"]="Assassinate denziens of Tomb of Lights within Terokkar.",["T"]="War in Terokkar: Tomb of Lights (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980264]=nil end
pfDB["quests"]["zhCN"][980264]={["D"]="刺杀泰罗卡内光明之墓的居民。",["O"]="刺杀泰罗卡内光明之墓的居民。",["T"]="泰罗卡之战：光明之墓（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980264]=nil end
pfDB["quests"]["enUS"][980265]={["D"]="Assassinate denziens of Bleeding Hollow Ruins within Terokkar.",["O"]="Assassinate denziens of Bleeding Hollow Ruins within Terokkar.",["T"]="War in Terokkar: Bleeding Hollow Ruins (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980265]=nil end
pfDB["quests"]["zhCN"][980265]={["D"]="刺杀泰罗卡内血环废墟的居民。",["O"]="刺杀泰罗卡内血环废墟的居民。",["T"]="泰罗卡之战：血环废墟（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980265]=nil end
pfDB["quests"]["enUS"][980266]={["D"]="Assassinate denziens of Bonechewer Ruins within Terokkar.",["O"]="Assassinate denziens of Bonechewer Ruins within Terokkar.",["T"]="War in Terokkar: Bonechewer Ruins (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980266]=nil end
pfDB["quests"]["zhCN"][980266]={["D"]="刺杀泰罗卡内噬骨废墟的居民。",["O"]="刺杀泰罗卡内噬骨废墟的居民。",["T"]="泰罗卡之战：噬骨废墟（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980266]=nil end
pfDB["quests"]["enUS"][980267]={["D"]="Assassinate denziens of the Shadow Tomb within Terokkar.",["O"]="Assassinate denziens of the Shadow Tomb within Terokkar.",["T"]="War in Terokkar: Shadow Tomb (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980267]=nil end
pfDB["quests"]["zhCN"][980267]={["D"]="刺杀泰罗卡内暗影墓穴的居民。",["O"]="刺杀泰罗卡内暗影墓穴的居民。",["T"]="泰罗卡之战：暗影墓穴（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980267]=nil end
pfDB["quests"]["enUS"][980268]={["D"]="Assassinate denziens of Umbrafen Village within Zangarmarsh.",["O"]="Assassinate denziens of Umbrafen Village within Zangarmarsh.",["T"]="War in Zangarmarsh: Umbrafen Village (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980268]=nil end
pfDB["quests"]["zhCN"][980268]={["D"]="刺杀赞加沼泽内暗泽村的居民。",["O"]="刺杀赞加沼泽内暗泽村的居民。",["T"]="赞加沼泽之战：暗泽村（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980268]=nil end
pfDB["quests"]["enUS"][980269]={["D"]="Assassinate denziens of Daggerfen Village within Zangamarsh.",["O"]="Assassinate denziens of Daggerfen Village within Zangamarsh.",["T"]="War in Zangarmarsh: Daggerfen Village (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][980269]=nil end
pfDB["quests"]["zhCN"][980269]={["D"]="刺杀赞加沼泽内匕潭村的居民。",["O"]="刺杀赞加沼泽内匕潭村的居民。",["T"]="赞加沼泽之战：匕潭村（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][980269]=nil end
pfDB["quests"]["enUS"][982019]={["D"]="Slay Zaxxis Raiders and obtain Ethereal Technology from The Heap.",["O"]="Slay Zaxxis Raiders and obtain Ethereal Technology from The Heap.",["T"]="For The Legion: A Heap of... (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][982019]=nil end
pfDB["quests"]["zhCN"][982019]={["D"]="消灭扎克希斯袭击者，并从废料堆中收集虚灵科技。",["O"]="消灭扎克希斯袭击者，并从废料堆中收集虚灵科技。",["T"]="为了军团：堆积如山……（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][982019]=nil end
pfDB["quests"]["enUS"][1660082]={["D"]="Slay the undead that dwell within the Vaults of Inquisition on Normal difficulty.",["O"]="Slay the undead that dwell within the Vaults of Inquisition on Normal difficulty.",["T"]="What Levels Us All"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1660082]=nil end
pfDB["quests"]["zhCN"][1660082]={["D"]="在普通难度下杀死居住在审判庭秘库中的亡灵。",["O"]="在普通难度下杀死居住在审判庭秘库中的亡灵。",["T"]="众生平等"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660082]=nil end
pfDB["quests"]["enUS"][1660083]={["D"]="Defeat Vol'zeen, the dire undead troll on Normal difficulty.",["O"]="Defeat Vol'zeen, the dire undead troll on Normal difficulty.",["T"]="The Will of the Loa of Death"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1660083]=nil end
pfDB["quests"]["zhCN"][1660083]={["D"]="在普通难度下击败沃尔辛，那个可怕的亡灵巨魔。",["O"]="在普通难度下击败沃尔辛，那个可怕的亡灵巨魔。",["T"]="死亡洛阿的意志"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660083]=nil end
pfDB["quests"]["enUS"][1660084]={["D"]="Defeat the bats, spiders, and hissers on the Road to De Other Side on Normal difficulty.",["O"]="Defeat the bats, spiders, and hissers on the Road to De Other Side on Normal difficulty.",["T"]="A Sinister Family"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1660084]=nil end
pfDB["quests"]["zhCN"][1660084]={["D"]="在普通难度下击败通往彼界之路上的蝙蝠、蜘蛛和嘶嘶者。",["O"]="在普通难度下击败通往彼界之路上的蝙蝠、蜘蛛和嘶嘶者。",["T"]="邪恶家族"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660084]=nil end
pfDB["quests"]["enUS"][4420431]={["D"]="Learn how to ride and claim your first mount.",["O"]="Learn how to ride and claim your first mount.",["T"]="Path to Ascension: Novice Rider"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4420431]=nil end
pfDB["quests"]["zhCN"][4420431]={["D"]="学习如何骑乘并领取你的第一匹坐骑。",["O"]="学习如何骑乘并领取你的第一匹坐骑。",["T"]="飞升之路：新手骑手"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4420431]=nil end
pfDB["quests"]["enUS"][4420433]={["D"]="Learn how to ride and claim your first mount.",["O"]="Learn how to ride and claim your first mount.",["T"]="Path to Ascension: Novice Rider"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4420433]=nil end
pfDB["quests"]["zhCN"][4420433]={["D"]="学习如何骑乘并领取你的第一匹坐骑。",["O"]="学习如何骑乘并领取你的第一匹坐骑。",["T"]="飞升之路：新手骑手"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4420433]=nil end
pfDB["quests"]["enUS"][4420436]={["D"]="Learn how to ride and claim your first mount.",["O"]="Learn how to ride and claim your first mount.",["T"]="Path to Ascension: Novice Rider"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4420436]=nil end
pfDB["quests"]["zhCN"][4420436]={["D"]="学习如何骑乘并领取你的第一匹坐骑。",["O"]="学习如何骑乘并领取你的第一匹坐骑。",["T"]="飞升之路：新手骑手"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4420436]=nil end
pfDB["quests"]["enUS"][4420438]={["D"]="Learn how to ride and claim your first mount.",["O"]="Learn how to ride and claim your first mount.",["T"]="Path to Ascension: Novice Rider"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4420438]=nil end
pfDB["quests"]["zhCN"][4420438]={["D"]="学习如何骑乘并领取你的第一匹坐骑。",["O"]="学习如何骑乘并领取你的第一匹坐骑。",["T"]="飞升之路：新手骑手"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4420438]=nil end
pfDB["quests"]["enUS"][8200169]={["D"]="Slay 8 Catacylsm Overseers and 6 Fel Reaver Sentinels.",["O"]="Slay 8 Catacylsm Overseers and 6 Fel Reaver Sentinels.",["T"]="Keeping Evil At Bay: Invasion Point: Cataclysm (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200169]=nil end
pfDB["quests"]["zhCN"][8200169]={["D"]="杀死8名大灾变监工和6名魔能机甲哨兵。",["O"]="杀死8名大灾变监工和6名魔能机甲哨兵。",["T"]="遏制邪恶：入侵点：大灾变（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200169]=nil end
pfDB["quests"]["enUS"][8200170]={["D"]="Slay 5 Crazed Colossus.",["O"]="Slay 5 Crazed Colossus.",["T"]="Keeping Evil At Bay: Eclipsion Fields (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200170]=nil end
pfDB["quests"]["zhCN"][8200170]={["D"]="杀死5只疯狂巨像。",["O"]="杀死5只疯狂巨像。",["T"]="遏制邪恶：日蚀原野（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200170]=nil end
pfDB["quests"]["enUS"][8200171]={["D"]="Slay 8 Sons of Gordok and 4 Illidari Watchers.",["O"]="Slay 8 Sons of Gordok and 4 Illidari Watchers.",["T"]="Keeping Evil At Bay: The Path of Conquest (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200171]=nil end
pfDB["quests"]["zhCN"][8200171]={["D"]="杀死8名戈多克之子 and 4名伊利达雷监视者。",["O"]="杀死8名戈多克之子 and 4名伊利达雷监视者。",["T"]="遏制邪恶：征服之路（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200171]=nil end
pfDB["quests"]["enUS"][8200172]={["D"]="Slay 6 Farahlon Giants.",["O"]="Slay 6 Farahlon Giants.",["T"]="Keeping Evil At Bay: Arklonis Ridge (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200172]=nil end
pfDB["quests"]["zhCN"][8200172]={["D"]="杀死6名法拉隆巨人。",["O"]="杀死6名法拉隆巨人。",["T"]="遏制邪恶：阿尔克隆尼斯山脊（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200172]=nil end
pfDB["quests"]["enUS"][8200173]={["D"]="Slay 12 Farahlon Breakers.",["O"]="Slay 12 Farahlon Breakers.",["T"]="Keeping Evil At Bay: Netherstone (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200173]=nil end
pfDB["quests"]["zhCN"][8200173]={["D"]="杀死12名法拉隆碎裂者。",["O"]="杀死12名法拉隆碎裂者。",["T"]="遏制邪恶：虚空石（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200173]=nil end
pfDB["quests"]["enUS"][8200174]={["D"]="Slay 20 Raging Colossus.",["O"]="Slay 20 Raging Colossus.",["T"]="Keeping Evil At Bay: Fallen Sky Ridge (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200174]=nil end
pfDB["quests"]["zhCN"][8200174]={["D"]="杀死20只狂暴巨像。",["O"]="杀死20只狂暴巨像。",["T"]="遏制邪恶：坠天岭（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200174]=nil end
pfDB["quests"]["enUS"][8200175]={["D"]="Destroy 8 Felguard Legionnaires and 8 Mo'arg Engineers.",["O"]="Destroy 8 Felguard Legionnaires and 8 Mo'arg Engineers.",["T"]="Keeping Evil At Bay: The Forge Camps (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200175]=nil end
pfDB["quests"]["zhCN"][8200175]={["D"]="摧毁8名恶魔卫士军团士兵和8名莫尔戈工程师。",["O"]="摧毁8名恶魔卫士军团士兵和8名莫尔戈工程师。",["T"]="遏制邪恶：锻造营地（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200175]=nil end
pfDB["quests"]["enUS"][8200177]={["D"]="Slay 5 Deathshadow Overlords and 12 Deathshadow Warlocks.",["O"]="Slay 5 Deathshadow Overlords and 12 Deathshadow Warlocks.",["T"]="Keeping Evil At Bay: The Twilight Ridge (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200177]=nil end
pfDB["quests"]["zhCN"][8200177]={["D"]="杀死5名死亡之影霸主和12名死亡之影术士。",["O"]="杀死5名死亡之影霸主和12名死亡之影术士。",["T"]="遏制邪恶：暮光岭（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200177]=nil end
pfDB["quests"]["enUS"][8200178]={["D"]="Travel to The Bone Wastes and cull 30 Broken Skeletons.",["O"]="Travel to The Bone Wastes and cull 30 Broken Skeletons.",["T"]="Population Control: Broken Skeleton (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200178]=nil end
pfDB["quests"]["zhCN"][8200178]={["D"]="前往白骨荒野，削减30个破碎骷髅。",["O"]="前往白骨荒野，削减30个破碎骷髅。",["T"]="人口控制：破碎骷髅（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200178]=nil end
pfDB["quests"]["enUS"][8200179]={["D"]="Travel to Hellfire Peninsula and cull 30 Deranged Helboars.",["O"]="Travel to Hellfire Peninsula and cull 30 Deranged Helboars.",["T"]="Population Control: Deranged Helboar (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200179]=nil end
pfDB["quests"]["zhCN"][8200179]={["D"]="前往地狱火半岛，削减30只疯狂地狱野猪。",["O"]="前往地狱火半岛，削减30只疯狂地狱野猪。",["T"]="人口控制：疯狂地狱野猪（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200179]=nil end
pfDB["quests"]["enUS"][8200180]={["D"]="Travel to Hellfire Peninsula and cull 30 Starving Helboars.",["O"]="Travel to Hellfire Peninsula and cull 30 Starving Helboars.",["T"]="Population Control: Starving Helboar (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200180]=nil end
pfDB["quests"]["zhCN"][8200180]={["D"]="前往地狱火半岛，削减30只饥饿地狱野猪。",["O"]="前往地狱火半岛，削减30只饥饿地狱野猪。",["T"]="人口控制：饥饿地狱野猪（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200180]=nil end
pfDB["quests"]["enUS"][8200181]={["D"]="Travel to Hellfire Peninsula and cull 30 Hulking Helboars.",["O"]="Travel to Hellfire Peninsula and cull 30 Hulking Helboars.",["T"]="Population Control: Hulking Helboar (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200181]=nil end
pfDB["quests"]["zhCN"][8200181]={["D"]="前往地狱火半岛，削减30只笨重地狱野猪。",["O"]="前往地狱火半岛，削减30只笨重地狱野猪。",["T"]="人口控制：笨重地狱野猪（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200181]=nil end
pfDB["quests"]["enUS"][8200182]={["D"]="Travel to Expedition Armory and cull 30 Unyielding Footmans.",["O"]="Travel to Expedition Armory and cull 30 Unyielding Footmans.",["T"]="Population Control: Unyielding Footman (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200182]=nil end
pfDB["quests"]["zhCN"][8200182]={["D"]="前往远征军械库，削减30名不屈步兵。",["O"]="前往远征军械库，削减30名不屈步兵。",["T"]="人口控制：不屈步兵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200182]=nil end
pfDB["quests"]["enUS"][8200183]={["D"]="Travel to Expedition Armory and cull 14 Unyielding Sorcerers.",["O"]="Travel to Expedition Armory and cull 14 Unyielding Sorcerers.",["T"]="Population Control: Unyielding Sorcerer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200183]=nil end
pfDB["quests"]["zhCN"][8200183]={["D"]="前往远征军械库，削减14名不屈巫师。",["O"]="前往远征军械库，削减14名不屈巫师。",["T"]="人口控制：不屈巫师（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200183]=nil end
pfDB["quests"]["enUS"][8200184]={["D"]="Travel to Hellfire Peninsula and cull 15 Unyielding Knights.",["O"]="Travel to Hellfire Peninsula and cull 15 Unyielding Knights.",["T"]="Population Control: Unyielding Knight (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200184]=nil end
pfDB["quests"]["zhCN"][8200184]={["D"]="前往地狱火半岛，削减15名不屈骑士。",["O"]="前往地狱火半岛，削减15名不屈骑士。",["T"]="人口控制：不屈骑士（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200184]=nil end
pfDB["quests"]["enUS"][8200185]={["D"]="Travel to Razorthorn Trail and cull 30 Razorfang Hatchlings.",["O"]="Travel to Razorthorn Trail and cull 30 Razorfang Hatchlings.",["T"]="Population Control: Razorfang Hatchling (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200185]=nil end
pfDB["quests"]["zhCN"][8200185]={["D"]="前往剃刀荆棘小径，削减30只剃牙雏鸟。",["O"]="前往剃刀荆棘小径，削减30只剃牙雏鸟。",["T"]="人口控制：剃牙雏鸟（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200185]=nil end
pfDB["quests"]["enUS"][8200186]={["D"]="Travel to Razorthorn Trail and cull 12 Razorfang Ravagers.",["O"]="Travel to Razorthorn Trail and cull 12 Razorfang Ravagers.",["T"]="Population Control: Razorfang Ravager (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200186]=nil end
pfDB["quests"]["zhCN"][8200186]={["D"]="前往剃刀荆棘小径，削减12只剃牙掠夺者。",["O"]="前往剃刀荆棘小径，削减12只剃牙掠夺者。",["T"]="人口控制：剃牙掠夺者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200186]=nil end
pfDB["quests"]["enUS"][8200187]={["D"]="Travel to Dustquill Ravine and cull 6 Quillfang Ravagers.",["O"]="Travel to Dustquill Ravine and cull 6 Quillfang Ravagers.",["T"]="Population Control: Quillfang Ravager (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200187]=nil end
pfDB["quests"]["zhCN"][8200187]={["D"]="前往尘羽峡谷，削减6只刺牙掠夺者。",["O"]="前往尘羽峡谷，削减6只刺牙掠夺者。",["T"]="人口控制：刺牙掠夺者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200187]=nil end
pfDB["quests"]["enUS"][8200188]={["D"]="Travel to Forge Base: Gehenna and cull 30 Cyber-Rage Forgelords.",["O"]="Travel to Forge Base: Gehenna and cull 30 Cyber-Rage Forgelords.",["T"]="Population Control: Cyber-Rage Forgelord (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200188]=nil end
pfDB["quests"]["zhCN"][8200188]={["D"]="前往铸炉基地：盖赫纳，削减30名赛博愤怒铸炉领主。",["O"]="前往铸炉基地：盖赫纳，削减30名赛博愤怒铸炉领主。",["T"]="人口控制：赛博愤怒铸炉领主（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200188]=nil end
pfDB["quests"]["enUS"][8200189]={["D"]="Travel to The Scrap Field and cull 5 Mo'arg Doomsmiths.",["O"]="Travel to The Scrap Field and cull 5 Mo'arg Doomsmiths.",["T"]="Population Control: Mo'arg Doomsmith (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200189]=nil end
pfDB["quests"]["zhCN"][8200189]={["D"]="前往废料场，削减5名莫尔戈末日铁匠。",["O"]="前往废料场，削减5名莫尔戈末日铁匠。",["T"]="人口控制：莫尔戈末日铁匠（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200189]=nil end
pfDB["quests"]["enUS"][8200190]={["D"]="Travel to Forge Camp: Mageddon and cull 6 Mo'arg Forgefiends.",["O"]="Travel to Forge Camp: Mageddon and cull 6 Mo'arg Forgefiends.",["T"]="Population Control: Mo'arg Forgefiend (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200190]=nil end
pfDB["quests"]["zhCN"][8200190]={["D"]="前往铸炉营地：玛戈顿，削减6名莫尔戈铸魔者。",["O"]="前往铸炉营地：玛戈顿，削减6名莫尔戈铸魔者。",["T"]="人口控制：莫尔戈铸魔者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200190]=nil end
pfDB["quests"]["enUS"][8200191]={["D"]="Travel to Forge Camp: Mageddon and cull 30 Gan'arg Servants.",["O"]="Travel to Forge Camp: Mageddon and cull 30 Gan'arg Servants.",["T"]="Population Control: Gan'arg Servant (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200191]=nil end
pfDB["quests"]["zhCN"][8200191]={["D"]="前往铸炉营地：玛戈顿，削减30名甘纳尔仆从。",["O"]="前往铸炉营地：玛戈顿，削减30名甘纳尔仆从。",["T"]="人口控制：甘纳尔仆从（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200191]=nil end
pfDB["quests"]["enUS"][8200192]={["D"]="Travel to The Scrap Field and cull 30 Gan'arg Engineers.",["O"]="Travel to The Scrap Field and cull 30 Gan'arg Engineers.",["T"]="Population Control: Gan'arg Engineer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200192]=nil end
pfDB["quests"]["zhCN"][8200192]={["D"]="前往废料场，削减30名甘纳尔工程师。",["O"]="前往废料场，削减30名甘纳尔工程师。",["T"]="人口控制：甘纳尔工程师（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200192]=nil end
pfDB["quests"]["enUS"][8200193]={["D"]="Travel to Forge Base: Oblivion and cull 30 Gan'arg Mekgineers.",["O"]="Travel to Forge Base: Oblivion and cull 30 Gan'arg Mekgineers.",["T"]="Population Control: Gan'arg Mekgineer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200193]=nil end
pfDB["quests"]["zhCN"][8200193]={["D"]="前往铸炉基地：湮灭，削减30名甘纳尔机械师。",["O"]="前往铸炉基地：湮灭，削减30名甘纳尔机械师。",["T"]="人口控制：甘纳尔机械师（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200193]=nil end
pfDB["quests"]["enUS"][8200194]={["D"]="Travel to The Legion Front and cull 30 Netherhounds.",["O"]="Travel to The Legion Front and cull 30 Netherhounds.",["T"]="Population Control: Netherhound (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200194]=nil end
pfDB["quests"]["zhCN"][8200194]={["D"]="前往军团前线，削减30只虚空猎犬。",["O"]="前往军团前线，削减30只虚空猎犬。",["T"]="人口控制：虚空猎犬（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200194]=nil end
pfDB["quests"]["enUS"][8200195]={["D"]="Travel to Pools of Aggonar and cull 30 Terrorfiends.",["O"]="Travel to Pools of Aggonar and cull 30 Terrorfiends.",["T"]="Population Control: Terrorfiend (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200195]=nil end
pfDB["quests"]["zhCN"][8200195]={["D"]="前往阿戈纳尔之池，削减30只恐惧恶魔。",["O"]="前往阿戈纳尔之池，削减30只恐惧恶魔。",["T"]="人口控制：恐惧恶魔（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200195]=nil end
pfDB["quests"]["enUS"][8200196]={["D"]="Travel to Forge Camp: Anger and cull 9 Anger Guards.",["O"]="Travel to Forge Camp: Anger and cull 9 Anger Guards.",["T"]="Population Control: Anger Guard (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200196]=nil end
pfDB["quests"]["zhCN"][8200196]={["D"]="前往铸炉营地：愤怒，削减9名愤怒守卫。",["O"]="前往铸炉营地：愤怒，削减9名愤怒守卫。",["T"]="人口控制：愤怒守卫（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200196]=nil end
pfDB["quests"]["enUS"][8200197]={["D"]="Travel to Hellfire Peninsula and cull 30 Forge Camp Legionnaires.",["O"]="Travel to Hellfire Peninsula and cull 30 Forge Camp Legionnaires.",["T"]="Population Control: Forge Camp Legionnaire (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200197]=nil end
pfDB["quests"]["zhCN"][8200197]={["D"]="前往地狱火半岛，削减30名铸炉营地军团士兵。",["O"]="前往地狱火半岛，削减30名铸炉营地军团士兵。",["T"]="人口控制：铸炉营地军团士兵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200197]=nil end
pfDB["quests"]["enUS"][8200198]={["D"]="Travel to Forge Camp: Mageddon and cull 30 Sister of Griefs.",["O"]="Travel to Forge Camp: Mageddon and cull 30 Sister of Griefs.",["T"]="Population Control: Sister of Grief (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200198]=nil end
pfDB["quests"]["zhCN"][8200198]={["D"]="前往铸炉营地：玛戈顿，削减30名悲痛姐妹。",["O"]="前往铸炉营地：玛戈顿，削减30名悲痛姐妹。",["T"]="人口控制：悲痛姐妹（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200198]=nil end
pfDB["quests"]["enUS"][8200199]={["D"]="Travel to Valley of Bones and cull 30 Bonestripper Buzzards.",["O"]="Travel to Valley of Bones and cull 30 Bonestripper Buzzards.",["T"]="Population Control: Bonestripper Buzzard (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200199]=nil end
pfDB["quests"]["zhCN"][8200199]={["D"]="前往白骨之谷，削减30只剥骨秃鹫。",["O"]="前往白骨之谷，削减30只剥骨秃鹫。",["T"]="人口控制：剥骨秃鹫（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200199]=nil end
pfDB["quests"]["enUS"][8200200]={["D"]="Travel to The Warp Fields and cull 12 Rogue Voidwalkers.",["O"]="Travel to The Warp Fields and cull 12 Rogue Voidwalkers.",["T"]="Population Control: Rogue Voidwalker (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200200]=nil end
pfDB["quests"]["zhCN"][8200200]={["D"]="前往扭曲场，削减12名 rogue 虚空行者。",["O"]="前往扭曲场，削减12名 rogue 虚空行者。",["T"]="人口控制： rogue 虚空行者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200200]=nil end
pfDB["quests"]["enUS"][8200201]={["D"]="Travel to The Warp Fields and cull 9 Uncontrolled Voidwalkers.",["O"]="Travel to The Warp Fields and cull 9 Uncontrolled Voidwalkers.",["T"]="Population Control: Uncontrolled Voidwalker (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200201]=nil end
pfDB["quests"]["zhCN"][8200201]={["D"]="前往扭曲场，削减9名失控虚空行者。",["O"]="前往扭曲场，削减9名失控虚空行者。",["T"]="人口控制：失控虚空行者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200201]=nil end
pfDB["quests"]["enUS"][8200202]={["D"]="Travel to Void Ridge and cull 30 Collapsing Voidwalkers.",["O"]="Travel to Void Ridge and cull 30 Collapsing Voidwalkers.",["T"]="Population Control: Collapsing Voidwalker (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200202]=nil end
pfDB["quests"]["zhCN"][8200202]={["D"]="前往虚空山脊，削减30名崩解虚空行者。",["O"]="前往虚空山脊，削减30名崩解虚空行者。",["T"]="人口控制：崩解虚空行者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200202]=nil end
pfDB["quests"]["enUS"][8200203]={["D"]="Travel to Haal'eshi Gorge and cull 6 Kaliri Matriarchs.",["O"]="Travel to Haal'eshi Gorge and cull 6 Kaliri Matriarchs.",["T"]="Population Control: Kaliri Matriarch (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200203]=nil end
pfDB["quests"]["zhCN"][8200203]={["D"]="前往哈尔什峡谷，削减6只卡利里女族长。",["O"]="前往哈尔什峡谷，削减6只卡利里女族长。",["T"]="人口控制：卡利里女族长（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200203]=nil end
pfDB["quests"]["enUS"][8200204]={["D"]="Travel to Haal'eshi Gorge and cull 8 Kaliri Swoopers.",["O"]="Travel to Haal'eshi Gorge and cull 8 Kaliri Swoopers.",["T"]="Population Control: Kaliri Swooper (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200204]=nil end
pfDB["quests"]["zhCN"][8200204]={["D"]="前往哈尔什峡谷，削减8只卡利里滑翔者。",["O"]="前往哈尔什峡谷，削减8只卡利里滑翔者。",["T"]="人口控制：卡利里滑翔者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200204]=nil end
pfDB["quests"]["enUS"][8200205]={["D"]="Travel to Sha'naari Wastes and cull 15 Illidari Taskmasters.",["O"]="Travel to Sha'naari Wastes and cull 15 Illidari Taskmasters.",["T"]="Population Control: Illidari Taskmaster (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200205]=nil end
pfDB["quests"]["zhCN"][8200205]={["D"]="前往沙纳尔废土，削减15名伊利达雷监工。",["O"]="前往沙纳尔废土，削减15名伊利达雷监工。",["T"]="人口控制：伊利达雷监工（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200205]=nil end
pfDB["quests"]["enUS"][8200206]={["D"]="Travel to Windyreed Pass and cull 30 Windrocs.",["O"]="Travel to Windyreed Pass and cull 30 Windrocs.",["T"]="Population Control: Windroc (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200206]=nil end
pfDB["quests"]["zhCN"][8200206]={["D"]="前往风芦小径，削减30只风鹏。",["O"]="前往风芦小径，削减30只风鹏。",["T"]="人口控制：风鹏（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200206]=nil end
pfDB["quests"]["enUS"][8200207]={["D"]="Travel to Nagrand and cull 13 Greater Windrocs.",["O"]="Travel to Nagrand and cull 13 Greater Windrocs.",["T"]="Population Control: Greater Windroc (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200207]=nil end
pfDB["quests"]["zhCN"][8200207]={["D"]="前往纳格兰，削减13只大风鹏。",["O"]="前往纳格兰，削减13只大风鹏。",["T"]="人口控制：大风鹏（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200207]=nil end
pfDB["quests"]["enUS"][8200208]={["D"]="Travel to Nagrand and cull 30 Talbuk Stags.",["O"]="Travel to Nagrand and cull 30 Talbuk Stags.",["T"]="Population Control: Talbuk Stag (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200208]=nil end
pfDB["quests"]["zhCN"][8200208]={["D"]="前往纳格兰，削减30只塔布羊公羊。",["O"]="前往纳格兰，削减30只塔布羊公羊。",["T"]="人口控制：塔布羊公羊（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200208]=nil end
pfDB["quests"]["enUS"][8200209]={["D"]="Travel to Nagrand and cull 30 Talbuk Thorngrazers.",["O"]="Travel to Nagrand and cull 30 Talbuk Thorngrazers.",["T"]="Population Control: Talbuk Thorngrazer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200209]=nil end
pfDB["quests"]["zhCN"][8200209]={["D"]="前往纳格兰，削减30只塔布羊食棘者。",["O"]="前往纳格兰，削减30只塔布羊食棘者。",["T"]="人口控制：塔布羊食棘者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200209]=nil end
pfDB["quests"]["enUS"][8200210]={["D"]="Travel to Nagrand and cull 30 Clefthoof Bulls.",["O"]="Travel to Nagrand and cull 30 Clefthoof Bulls.",["T"]="Population Control: Clefthoof Bull (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200210]=nil end
pfDB["quests"]["zhCN"][8200210]={["D"]="前往纳格兰，削减30只裂蹄公牛。",["O"]="前往纳格兰，削减30只裂蹄公牛。",["T"]="人口控制：裂蹄公牛（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200210]=nil end
pfDB["quests"]["enUS"][8200211]={["D"]="Travel to Nagrand and cull 15 Aged Clefthoofs.",["O"]="Travel to Nagrand and cull 15 Aged Clefthoofs.",["T"]="Population Control: Aged Clefthoof (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200211]=nil end
pfDB["quests"]["zhCN"][8200211]={["D"]="前往纳格兰，削减15只老年裂蹄牛。",["O"]="前往纳格兰，削减15只老年裂蹄牛。",["T"]="人口控制：老年裂蹄牛（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200211]=nil end
pfDB["quests"]["enUS"][8200212]={["D"]="Travel to Forge Camp: Hate and cull 30 Gan'arg Tinkerers.",["O"]="Travel to Forge Camp: Hate and cull 30 Gan'arg Tinkerers.",["T"]="Population Control: Gan'arg Tinkerer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200212]=nil end
pfDB["quests"]["zhCN"][8200212]={["D"]="前往仇恨锻造营地，削减30名甘纳尔工匠。",["O"]="前往仇恨锻造营地，削减30名甘纳尔工匠。",["T"]="人口控制：甘纳尔工匠（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200212]=nil end
pfDB["quests"]["enUS"][8200213]={["D"]="Travel to Skysong Lake and cull 30 Lake Spirits.",["O"]="Travel to Skysong Lake and cull 30 Lake Spirits.",["T"]="Population Control: Lake Spirit (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200213]=nil end
pfDB["quests"]["zhCN"][8200213]={["D"]="前往天歌湖，削减30只湖水之灵。",["O"]="前往天歌湖，削减30只湖水之灵。",["T"]="人口控制：湖水之灵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200213]=nil end
pfDB["quests"]["enUS"][8200214]={["D"]="Travel to Halaani Basin and cull 30 Muck Spawns.",["O"]="Travel to Halaani Basin and cull 30 Muck Spawns.",["T"]="Population Control: Muck Spawn (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200214]=nil end
pfDB["quests"]["zhCN"][8200214]={["D"]="前往哈兰盆地，削减30只泥浆 spawn。",["O"]="前往哈兰盆地，削减30只泥浆 spawn。",["T"]="人口控制：泥浆 spawn（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200214]=nil end
pfDB["quests"]["enUS"][8200215]={["D"]="Travel to Lake Sunspring and cull 30 Lake Surgers.",["O"]="Travel to Lake Sunspring and cull 30 Lake Surgers.",["T"]="Population Control: Lake Surger (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200215]=nil end
pfDB["quests"]["zhCN"][8200215]={["D"]="前往日泉湖，削减30只湖水涌动者。",["O"]="前往日泉湖，削减30只湖水涌动者。",["T"]="人口控制：湖水涌动者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200215]=nil end
pfDB["quests"]["enUS"][8200216]={["D"]="Travel to Nagrand and cull 30 Tortured Earth Spirits.",["O"]="Travel to Nagrand and cull 30 Tortured Earth Spirits.",["T"]="Population Control: Tortured Earth Spirit (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200216]=nil end
pfDB["quests"]["zhCN"][8200216]={["D"]="前往纳格兰，削减30只受折磨的大地之灵。",["O"]="前往纳格兰，削减30只受折磨的大地之灵。",["T"]="人口控制：受折磨的大地之灵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200216]=nil end
pfDB["quests"]["enUS"][8200217]={["D"]="Travel to Nagrand and cull 30 Shattered Rumblers.",["O"]="Travel to Nagrand and cull 30 Shattered Rumblers.",["T"]="Population Control: Shattered Rumbler (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200217]=nil end
pfDB["quests"]["zhCN"][8200217]={["D"]="前往纳格兰，削减30只碎裂轰鸣者。",["O"]="前往纳格兰，削减30只碎裂轰鸣者。",["T"]="人口控制：碎裂轰鸣者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200217]=nil end
pfDB["quests"]["enUS"][8200218]={["D"]="Travel to Nagrand and cull 30 Dust Howlers.",["O"]="Travel to Nagrand and cull 30 Dust Howlers.",["T"]="Population Control: Dust Howler (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200218]=nil end
pfDB["quests"]["zhCN"][8200218]={["D"]="前往纳格兰，削减30只尘土嚎叫者。",["O"]="前往纳格兰，削减30只尘土嚎叫者。",["T"]="人口控制：尘土嚎叫者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200218]=nil end
pfDB["quests"]["enUS"][8200219]={["D"]="Travel to Nagrand and cull 30 Storm Ragers.",["O"]="Travel to Nagrand and cull 30 Storm Ragers.",["T"]="Population Control: Storm Rager (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200219]=nil end
pfDB["quests"]["zhCN"][8200219]={["D"]="前往纳格兰，削减30只风暴狂怒者。",["O"]="前往纳格兰，削减30只风暴狂怒者。",["T"]="人口控制：风暴狂怒者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200219]=nil end
pfDB["quests"]["enUS"][8200220]={["D"]="Travel to Nagrand and cull 30 Living Cyclones.",["O"]="Travel to Nagrand and cull 30 Living Cyclones.",["T"]="Population Control: Living Cyclone (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200220]=nil end
pfDB["quests"]["zhCN"][8200220]={["D"]="前往纳格兰，削减30只活体旋风。",["O"]="前往纳格兰，削减30只活体旋风。",["T"]="人口控制：活体旋风（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200220]=nil end
pfDB["quests"]["enUS"][8200221]={["D"]="Travel to Spirit Fields and cull 30 Voidspawns.",["O"]="Travel to Spirit Fields and cull 30 Voidspawns.",["T"]="Population Control: Voidspawn (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200221]=nil end
pfDB["quests"]["zhCN"][8200221]={["D"]="前往灵魂平原，削减30只虚空 spawn。",["O"]="前往灵魂平原，削减30只虚空 spawn。",["T"]="人口控制：虚空 spawn（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200221]=nil end
pfDB["quests"]["enUS"][8200222]={["D"]="Travel to Kil'sorrow Fortress and cull 12 Dark Worgs.",["O"]="Travel to Kil'sorrow Fortress and cull 12 Dark Worgs.",["T"]="Population Control: Dark Worg (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200222]=nil end
pfDB["quests"]["zhCN"][8200222]={["D"]="前往基尔索恩堡垒，削减12只黑暗座狼。",["O"]="前往基尔索恩堡垒，削减12只黑暗座狼。",["T"]="人口控制：黑暗座狼（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200222]=nil end
pfDB["quests"]["enUS"][8200223]={["D"]="Travel to Ancestral Grounds and cull 30 Agitated Orc Spirits.",["O"]="Travel to Ancestral Grounds and cull 30 Agitated Orc Spirits.",["T"]="Population Control: Agitated Orc Spirit (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200223]=nil end
pfDB["quests"]["zhCN"][8200223]={["D"]="前往先祖之地，削减30只躁动兽人灵魂。",["O"]="前往先祖之地，削减30只躁动兽人灵魂。",["T"]="人口控制：躁动兽人灵魂（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200223]=nil end
pfDB["quests"]["enUS"][8200224]={["D"]="Travel to Nagrand and cull 30 Enraged Crushers.",["O"]="Travel to Nagrand and cull 30 Enraged Crushers.",["T"]="Population Control: Enraged Crusher (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200224]=nil end
pfDB["quests"]["zhCN"][8200224]={["D"]="前往纳格兰，削减30只暴怒碾压者。",["O"]="前往纳格兰，削减30只暴怒碾压者。",["T"]="人口控制：暴怒碾压者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200224]=nil end
pfDB["quests"]["enUS"][8200225]={["D"]="Travel to The Dead Mire and cull 30 Withered Giants.",["O"]="Travel to The Dead Mire and cull 30 Withered Giants.",["T"]="Population Control: Withered Giant (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200225]=nil end
pfDB["quests"]["zhCN"][8200225]={["D"]="前往死亡泥沼，削减30只枯萎巨人。",["O"]="前往死亡泥沼，削减30只枯萎巨人。",["T"]="人口控制：枯萎巨人（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200225]=nil end
pfDB["quests"]["enUS"][8200226]={["D"]="Travel to Quagg Ridge and cull 30 Starving Fungal Giants.",["O"]="Travel to Quagg Ridge and cull 30 Starving Fungal Giants.",["T"]="Population Control: Starving Fungal Giant (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200226]=nil end
pfDB["quests"]["zhCN"][8200226]={["D"]="前往夸格山脊，削减30只饥饿真菌巨人。",["O"]="前往夸格山脊，削减30只饥饿真菌巨人。",["T"]="人口控制：饥饿真菌巨人（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200226]=nil end
pfDB["quests"]["enUS"][8200227]={["D"]="Travel to Quagg Ridge and cull 9 Bog Lords.",["O"]="Travel to Quagg Ridge and cull 9 Bog Lords.",["T"]="Population Control: Bog Lord (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200227]=nil end
pfDB["quests"]["zhCN"][8200227]={["D"]="前往夸格山脊，削减9只沼泽领主。",["O"]="前往夸格山脊，削减9只沼泽领主。",["T"]="人口控制：沼泽领主（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200227]=nil end
pfDB["quests"]["enUS"][8200228]={["D"]="Travel to Zangarmarsh and cull 30 Sporebats.",["O"]="Travel to Zangarmarsh and cull 30 Sporebats.",["T"]="Population Control: Sporebat (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200228]=nil end
pfDB["quests"]["zhCN"][8200228]={["D"]="前往赞加沼泽，削减30只孢子蝠。",["O"]="前往赞加沼泽，削减30只孢子蝠。",["T"]="人口控制：孢子蝠（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200228]=nil end
pfDB["quests"]["enUS"][8200229]={["D"]="Travel to Zangarmarsh and cull 30 Greater Sporebats.",["O"]="Travel to Zangarmarsh and cull 30 Greater Sporebats.",["T"]="Population Control: Greater Sporebat (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200229]=nil end
pfDB["quests"]["zhCN"][8200229]={["D"]="前往赞加沼泽，削减30只大孢子蝠。",["O"]="前往赞加沼泽，削减30只大孢子蝠。",["T"]="人口控制：大孢子蝠（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200229]=nil end
pfDB["quests"]["enUS"][8200230]={["D"]="Travel to Zangarmarsh and cull 30 Marshfang Rippers.",["O"]="Travel to Zangarmarsh and cull 30 Marshfang Rippers.",["T"]="Population Control: Marshfang Ripper (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200230]=nil end
pfDB["quests"]["zhCN"][8200230]={["D"]="前往赞加沼泽，削减30只沼泽牙撕裂者。",["O"]="前往赞加沼泽，削减30只沼泽牙撕裂者。",["T"]="人口控制：沼泽牙撕裂者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200230]=nil end
pfDB["quests"]["enUS"][8200231]={["D"]="Travel to Zangarmarsh and cull 30 Marshfang Slicers.",["O"]="Travel to Zangarmarsh and cull 30 Marshfang Slicers.",["T"]="Population Control: Marshfang Slicer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200231]=nil end
pfDB["quests"]["zhCN"][8200231]={["D"]="前往赞加沼泽，削减30只沼泽牙斩击者。",["O"]="前往赞加沼泽，削减30只沼泽牙斩击者。",["T"]="人口控制：沼泽牙斩击者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200231]=nil end
pfDB["quests"]["enUS"][8200232]={["D"]="Travel to Zangarmarsh and cull 30 Umbraglow Stingers.",["O"]="Travel to Zangarmarsh and cull 30 Umbraglow Stingers.",["T"]="Population Control: Umbraglow Stinger (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200232]=nil end
pfDB["quests"]["zhCN"][8200232]={["D"]="前往赞加沼泽，削减30只幽光螫刺者。",["O"]="前往赞加沼泽，削减30只幽光螫刺者。",["T"]="人口控制：幽光螫刺者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200232]=nil end
pfDB["quests"]["enUS"][8200233]={["D"]="Travel to Zangarmarsh and cull 30 Marshlight Bleeders.",["O"]="Travel to Zangarmarsh and cull 30 Marshlight Bleeders.",["T"]="Population Control: Marshlight Bleeder (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200233]=nil end
pfDB["quests"]["zhCN"][8200233]={["D"]="前往赞加沼泽，削减30只沼泽光放血者。",["O"]="前往赞加沼泽，削减30只沼泽光放血者。",["T"]="人口控制：沼泽光放血者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200233]=nil end
pfDB["quests"]["enUS"][8200234]={["D"]="Travel to Zangarmarsh and cull 30 Fen Striders.",["O"]="Travel to Zangarmarsh and cull 30 Fen Striders.",["T"]="Population Control: Fen Strider (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200234]=nil end
pfDB["quests"]["zhCN"][8200234]={["D"]="前往赞加沼泽，削减30只沼泽行者。",["O"]="前往赞加沼泽，削减30只沼泽行者。",["T"]="人口控制：沼泽行者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200234]=nil end
pfDB["quests"]["enUS"][8200235]={["D"]="Travel to Zangarmarsh and cull 30 Marsh Walkers.",["O"]="Travel to Zangarmarsh and cull 30 Marsh Walkers.",["T"]="Population Control: Marsh Walker (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200235]=nil end
pfDB["quests"]["zhCN"][8200235]={["D"]="前往赞加沼泽，削减30只沼泽漫步者。",["O"]="前往赞加沼泽，削减30只沼泽漫步者。",["T"]="人口控制：沼泽漫步者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200235]=nil end
pfDB["quests"]["enUS"][8200236]={["D"]="Travel to Funggor Cavern and cull 11 Marsh Lurkers.",["O"]="Travel to Funggor Cavern and cull 11 Marsh Lurkers.",["T"]="Population Control: Marsh Lurker (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200236]=nil end
pfDB["quests"]["zhCN"][8200236]={["D"]="前往芬戈尔洞穴，削减11只沼泽潜伏者。",["O"]="前往芬戈尔洞穴，削减11只沼泽潜伏者。",["T"]="人口控制：沼泽潜伏者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200236]=nil end
pfDB["quests"]["enUS"][8200237]={["D"]="Travel to Funggor Cavern and cull 13 Marsh Dredgers.",["O"]="Travel to Funggor Cavern and cull 13 Marsh Dredgers.",["T"]="Population Control: Marsh Dredger (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200237]=nil end
pfDB["quests"]["zhCN"][8200237]={["D"]="前往芬戈尔洞穴，削减13只沼泽疏浚者。",["O"]="前往芬戈尔洞穴，削减13只沼泽疏浚者。",["T"]="人口控制：沼泽疏浚者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200237]=nil end
pfDB["quests"]["enUS"][8200238]={["D"]="Travel to Umbrafen Lake and cull 30 Umbrafen Eels.",["O"]="Travel to Umbrafen Lake and cull 30 Umbrafen Eels.",["T"]="Population Control: Umbrafen Eel (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200238]=nil end
pfDB["quests"]["zhCN"][8200238]={["D"]="前往暗泽湖，削减30条暗泽鳗鱼。",["O"]="前往暗泽湖，削减30条暗泽鳗鱼。",["T"]="人口控制：暗泽鳗鱼（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200238]=nil end
pfDB["quests"]["enUS"][8200239]={["D"]="Travel to Nagrand and cull 30 Clefthoofs.",["O"]="Travel to Nagrand and cull 30 Clefthoofs.",["T"]="Population Control: Clefthoof (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200239]=nil end
pfDB["quests"]["zhCN"][8200239]={["D"]="前往纳格兰，削减30只裂蹄牛。",["O"]="前往纳格兰，削减30只裂蹄牛。",["T"]="人口控制：裂蹄牛（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200239]=nil end
pfDB["quests"]["enUS"][8200240]={["D"]="Travel to Serpent Lake and cull 30 Mudfin Frenzys.",["O"]="Travel to Serpent Lake and cull 30 Mudfin Frenzys.",["T"]="Population Control: Mudfin Frenzy (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200240]=nil end
pfDB["quests"]["zhCN"][8200240]={["D"]="前往蛇湖，削减30只泥鳍狂鱼。",["O"]="前往蛇湖，削减30只泥鳍狂鱼。",["T"]="人口控制：泥鳍狂鱼（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200240]=nil end
pfDB["quests"]["enUS"][8200241]={["D"]="Travel to Cenarion Refuge and cull 30 Mire Hydras.",["O"]="Travel to Cenarion Refuge and cull 30 Mire Hydras.",["T"]="Population Control: Mire Hydra (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200241]=nil end
pfDB["quests"]["zhCN"][8200241]={["D"]="前往塞纳里奥庇护所，削减30只泥沼九头蛇。",["O"]="前往塞纳里奥庇护所，削减30只泥沼九头蛇。",["T"]="人口控制：泥沼九头蛇（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200241]=nil end
pfDB["quests"]["enUS"][8200242]={["D"]="Travel to Serpent Lake and cull 30 Fenclaw Thrashers.",["O"]="Travel to Serpent Lake and cull 30 Fenclaw Thrashers.",["T"]="Population Control: Fenclaw Thrasher (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200242]=nil end
pfDB["quests"]["zhCN"][8200242]={["D"]="前往蛇湖，削减30只沼泽爪鞭笞者。",["O"]="前往蛇湖，削减30只沼泽爪鞭笞者。",["T"]="人口控制：沼泽爪鞭笞者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200242]=nil end
pfDB["quests"]["enUS"][8200243]={["D"]="Travel to Nagrand and cull 30 Ravenous Windrocs.",["O"]="Travel to Nagrand and cull 30 Ravenous Windrocs.",["T"]="Population Control: Ravenous Windroc (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200243]=nil end
pfDB["quests"]["zhCN"][8200243]={["D"]="前往纳格兰，削减30只贪婪风鹏。",["O"]="前往纳格兰，削减30只贪婪风鹏。",["T"]="人口控制：贪婪风鹏（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200243]=nil end
pfDB["quests"]["enUS"][8200244]={["D"]="Travel to Nagrand and cull 30 Bull Elekks.",["O"]="Travel to Nagrand and cull 30 Bull Elekks.",["T"]="Population Control: Bull Elekk (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200244]=nil end
pfDB["quests"]["zhCN"][8200244]={["D"]="前往纳格兰，削减30只雄性雷象。",["O"]="前往纳格兰，削减30只雄性雷象。",["T"]="人口控制：雄性雷象（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200244]=nil end
pfDB["quests"]["enUS"][8200245]={["D"]="Travel to Nagrand and cull 30 Wild Elekks.",["O"]="Travel to Nagrand and cull 30 Wild Elekks.",["T"]="Population Control: Wild Elekk (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200245]=nil end
pfDB["quests"]["zhCN"][8200245]={["D"]="前往纳格兰，削减30只野生雷象。",["O"]="前往纳格兰，削减30只野生雷象。",["T"]="人口控制：野生雷象（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200245]=nil end
pfDB["quests"]["enUS"][8200246]={["D"]="Travel to Cenarion Thicket and cull 13 Vicious Teromoths.",["O"]="Travel to Cenarion Thicket and cull 13 Vicious Teromoths.",["T"]="Population Control: Vicious Teromoth (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200246]=nil end
pfDB["quests"]["zhCN"][8200246]={["D"]="前往塞纳里奥灌木林，削减13只邪恶泰罗蛾。",["O"]="前往塞纳里奥灌木林，削减13只邪恶泰罗蛾。",["T"]="人口控制：邪恶泰罗蛾（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200246]=nil end
pfDB["quests"]["enUS"][8200247]={["D"]="Travel to The Bone Wastes and cull 30 Lost Spirits.",["O"]="Travel to The Bone Wastes and cull 30 Lost Spirits.",["T"]="Population Control: Lost Spirit (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200247]=nil end
pfDB["quests"]["zhCN"][8200247]={["D"]="前往白骨荒野，削减30只迷失灵魂。",["O"]="前往白骨荒野，削减30只迷失灵魂。",["T"]="人口控制：迷失灵魂（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200247]=nil end
pfDB["quests"]["enUS"][8200248]={["D"]="Travel to Silmyr Lake and cull 12 Dampscale Basilisks.",["O"]="Travel to Silmyr Lake and cull 12 Dampscale Basilisks.",["T"]="Population Control: Dampscale Basilisk (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200248]=nil end
pfDB["quests"]["zhCN"][8200248]={["D"]="前往希尔米尔湖，削减12只湿鳞蜥蜴。",["O"]="前往希尔米尔湖，削减12只湿鳞蜥蜴。",["T"]="人口控制：湿鳞蜥蜴（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200248]=nil end
pfDB["quests"]["enUS"][8200249]={["D"]="Travel to Terokkar Forest and cull 30 Dampscale Devourers.",["O"]="Travel to Terokkar Forest and cull 30 Dampscale Devourers.",["T"]="Population Control: Dampscale Devourer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200249]=nil end
pfDB["quests"]["zhCN"][8200249]={["D"]="前往泰罗卡森林，削减30只湿鳞吞食者。",["O"]="前往泰罗卡森林，削减30只湿鳞吞食者。",["T"]="人口控制：湿鳞吞食者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200249]=nil end
pfDB["quests"]["enUS"][8200250]={["D"]="Travel to Terokkar Forest and cull 30 Warp Stalkers.",["O"]="Travel to Terokkar Forest and cull 30 Warp Stalkers.",["T"]="Population Control: Warp Stalker (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200250]=nil end
pfDB["quests"]["zhCN"][8200250]={["D"]="前往泰罗卡森林，削减30只迁跃跟踪者。",["O"]="前往泰罗卡森林，削减30只迁跃跟踪者。",["T"]="人口控制：迁跃跟踪者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200250]=nil end
pfDB["quests"]["enUS"][8200251]={["D"]="Travel to The Bone Wastes and cull 30 Warp Hunters.",["O"]="Travel to The Bone Wastes and cull 30 Warp Hunters.",["T"]="Population Control: Warp Hunter (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200251]=nil end
pfDB["quests"]["zhCN"][8200251]={["D"]="前往白骨荒野，削减30只迁跃猎人。",["O"]="前往白骨荒野，削减30只迁跃猎人。",["T"]="人口控制：迁跃猎人（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200251]=nil end
pfDB["quests"]["enUS"][8200252]={["D"]="Travel to Terokkar Forest and cull 30 Dreadfang Lurkers.",["O"]="Travel to Terokkar Forest and cull 30 Dreadfang Lurkers.",["T"]="Population Control: Dreadfang Lurker (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200252]=nil end
pfDB["quests"]["zhCN"][8200252]={["D"]="前往泰罗卡森林，削减30只恐牙潜伏者。",["O"]="前往泰罗卡森林，削减30只恐牙潜伏者。",["T"]="人口控制：恐牙潜伏者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200252]=nil end
pfDB["quests"]["enUS"][8200253]={["D"]="Travel to The Bone Wastes and cull 30 Dreadfang Widows.",["O"]="Travel to The Bone Wastes and cull 30 Dreadfang Widows.",["T"]="Population Control: Dreadfang Widow (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200253]=nil end
pfDB["quests"]["zhCN"][8200253]={["D"]="前往白骨荒野，削减30只恐牙寡妇。",["O"]="前往白骨荒野，削减30只恐牙寡妇。",["T"]="人口控制：恐牙寡妇（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200253]=nil end
pfDB["quests"]["enUS"][8200254]={["D"]="Travel to Terokkar Forest and cull 30 Teromoths.",["O"]="Travel to Terokkar Forest and cull 30 Teromoths.",["T"]="Population Control: Teromoth (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200254]=nil end
pfDB["quests"]["zhCN"][8200254]={["D"]="前往泰罗卡森林，削减30只泰罗蛾。",["O"]="前往泰罗卡森林，削减30只泰罗蛾。",["T"]="人口控制：泰罗蛾（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200254]=nil end
pfDB["quests"]["enUS"][8200255]={["D"]="Travel to Terokkar Forest and cull 30 Royal Teromoths.",["O"]="Travel to Terokkar Forest and cull 30 Royal Teromoths.",["T"]="Population Control: Royal Teromoth (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200255]=nil end
pfDB["quests"]["zhCN"][8200255]={["D"]="前往泰罗卡森林，削减30只皇家泰罗蛾。",["O"]="前往泰罗卡森林，削减30只皇家泰罗蛾。",["T"]="人口控制：皇家泰罗蛾（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200255]=nil end
pfDB["quests"]["enUS"][8200256]={["D"]="Travel to Carrion Hill and cull 30 Bonelashers.",["O"]="Travel to Carrion Hill and cull 30 Bonelashers.",["T"]="Population Control: Bonelasher (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200256]=nil end
pfDB["quests"]["zhCN"][8200256]={["D"]="前往腐尸山，削减30只骨鞭者。",["O"]="前往腐尸山，削减30只骨鞭者。",["T"]="人口控制：骨鞭者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200256]=nil end
pfDB["quests"]["enUS"][8200257]={["D"]="Travel to Terokkar Forest and cull 30 Timber Worgs.",["O"]="Travel to Terokkar Forest and cull 30 Timber Worgs.",["T"]="Population Control: Timber Worg (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200257]=nil end
pfDB["quests"]["zhCN"][8200257]={["D"]="前往泰罗卡森林，削减30只木爪座狼。",["O"]="前往泰罗卡森林，削减30只木爪座狼。",["T"]="人口控制：木爪座狼（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200257]=nil end
pfDB["quests"]["enUS"][8200258]={["D"]="Travel to Terokkar Forest and cull 30 Timber Worg Alphas.",["O"]="Travel to Terokkar Forest and cull 30 Timber Worg Alphas.",["T"]="Population Control: Timber Worg Alpha (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200258]=nil end
pfDB["quests"]["zhCN"][8200258]={["D"]="前往泰罗卡森林，削减30只木爪座狼首领。",["O"]="前往泰罗卡森林，削减30只木爪座狼首领。",["T"]="人口控制：木爪座狼首领（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200258]=nil end
pfDB["quests"]["enUS"][8200259]={["D"]="Travel to Oshu'gun and cull 8 Terrorguards.",["O"]="Travel to Oshu'gun and cull 8 Terrorguards.",["T"]="Population Control: Terrorguard (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200259]=nil end
pfDB["quests"]["zhCN"][8200259]={["D"]="前往奥舒冈，削减8名恐怖守卫。",["O"]="前往奥舒冈，削减8名恐怖守卫。",["T"]="人口控制：恐怖守卫（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200259]=nil end
pfDB["quests"]["enUS"][8200260]={["D"]="Travel to Silmyr Lake and cull 15 Shimmerscale Eels.",["O"]="Travel to Silmyr Lake and cull 15 Shimmerscale Eels.",["T"]="Population Control: Shimmerscale Eel (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200260]=nil end
pfDB["quests"]["zhCN"][8200260]={["D"]="前往希尔米尔湖，削减15条微光鳞鳗。",["O"]="前往希尔米尔湖，削减15条微光鳞鳗。",["T"]="人口控制：微光鳞鳗（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200260]=nil end
pfDB["quests"]["enUS"][8200261]={["D"]="Travel to Hellfire Peninsula and cull 30 Gan'arg Sappers.",["O"]="Travel to Hellfire Peninsula and cull 30 Gan'arg Sappers.",["T"]="Population Control: Gan'arg Sapper (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200261]=nil end
pfDB["quests"]["zhCN"][8200261]={["D"]="前往地狱火半岛，削减30名甘纳尔工兵。",["O"]="前往地狱火半岛，削减30名甘纳尔工兵。",["T"]="人口控制：甘纳尔工兵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200261]=nil end
pfDB["quests"]["enUS"][8200262]={["D"]="Travel to Invasion Point: Overlord and cull 30 Wrathbringers.",["O"]="Travel to Invasion Point: Overlord and cull 30 Wrathbringers.",["T"]="Population Control: Wrathbringer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200262]=nil end
pfDB["quests"]["zhCN"][8200262]={["D"]="前往入侵点：霸主，削减30名愤怒使者。",["O"]="前往入侵点：霸主，削减30名愤怒使者。",["T"]="人口控制：愤怒使者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200262]=nil end
pfDB["quests"]["enUS"][8200263]={["D"]="Travel to Forge Base: Gehenna and cull 4 Wrath Priestesss.",["O"]="Travel to Forge Base: Gehenna and cull 4 Wrath Priestesss.",["T"]="Population Control: Wrath Priestess (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200263]=nil end
pfDB["quests"]["zhCN"][8200263]={["D"]="前往铸炉基地：盖赫纳，削减4名愤怒女祭司。",["O"]="前往铸炉基地：盖赫纳，削减4名愤怒女祭司。",["T"]="人口控制：愤怒女祭司（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200263]=nil end
pfDB["quests"]["enUS"][8200264]={["D"]="Travel to Manaforge Ara and cull 4 Daughter of Destinys.",["O"]="Travel to Manaforge Ara and cull 4 Daughter of Destinys.",["T"]="Population Control: Daughter of Destiny (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200264]=nil end
pfDB["quests"]["zhCN"][8200264]={["D"]="前往法力熔炉阿拉，削减4名命运之女。",["O"]="前往法力熔炉阿拉，削减4名命运之女。",["T"]="人口控制：命运之女（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200264]=nil end
pfDB["quests"]["enUS"][8200265]={["D"]="Travel to Netherstorm and cull 30 Mana Wraiths.",["O"]="Travel to Netherstorm and cull 30 Mana Wraiths.",["T"]="Population Control: Mana Wraith (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200265]=nil end
pfDB["quests"]["zhCN"][8200265]={["D"]="前往虚空风暴，削减30只法力幽灵。",["O"]="前往虚空风暴，削减30只法力幽灵。",["T"]="人口控制：法力幽灵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200265]=nil end
pfDB["quests"]["enUS"][8200266]={["D"]="Travel to The Crumbling Waste and cull 10 Warp Aberrations.",["O"]="Travel to The Crumbling Waste and cull 10 Warp Aberrations.",["T"]="Population Control: Warp Aberration (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200266]=nil end
pfDB["quests"]["zhCN"][8200266]={["D"]="前往崩碎废土，削减10只迁跃畸变体。",["O"]="前往崩碎废土，削减10只迁跃畸变体。",["T"]="人口控制：迁跃畸变体（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200266]=nil end
pfDB["quests"]["enUS"][8200267]={["D"]="Travel to Wizard Row and cull 12 Mageslayers.",["O"]="Travel to Wizard Row and cull 12 Mageslayers.",["T"]="Population Control: Mageslayer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200267]=nil end
pfDB["quests"]["zhCN"][8200267]={["D"]="前往巫师街，削减12名法师杀手。",["O"]="前往巫师街，削减12名法师杀手。",["T"]="人口控制：法师杀手（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200267]=nil end
pfDB["quests"]["enUS"][8200268]={["D"]="Travel to Wizard Row and cull 12 Mana Seekers.",["O"]="Travel to Wizard Row and cull 12 Mana Seekers.",["T"]="Population Control: Mana Seeker (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200268]=nil end
pfDB["quests"]["zhCN"][8200268]={["D"]="前往巫师街，削减12名法力搜寻者。",["O"]="前往巫师街，削减12名法力搜寻者。",["T"]="人口控制：法力搜寻者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200268]=nil end
pfDB["quests"]["enUS"][8200269]={["D"]="Travel to Manaforge Ultris and cull 15 Unstable Voidwraiths.",["O"]="Travel to Manaforge Ultris and cull 15 Unstable Voidwraiths.",["T"]="Population Control: Unstable Voidwraith (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200269]=nil end
pfDB["quests"]["zhCN"][8200269]={["D"]="前往法力熔炉乌提斯，削减15只不稳定的虚空怨灵。",["O"]="前往法力熔炉乌提斯，削减15只不稳定的虚空怨灵。",["T"]="人口控制：不稳定的虚空怨灵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200269]=nil end
pfDB["quests"]["enUS"][8200270]={["D"]="Travel to Voidwind Plateau and cull 10 Voidshriekers.",["O"]="Travel to Voidwind Plateau and cull 10 Voidshriekers.",["T"]="Population Control: Voidshrieker (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200270]=nil end
pfDB["quests"]["zhCN"][8200270]={["D"]="前往虚空风高原，削减10只虚空尖啸者。",["O"]="前往虚空风高原，削减10只虚空尖啸者。",["T"]="人口控制：虚空尖啸者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200270]=nil end
pfDB["quests"]["enUS"][8200271]={["D"]="Travel to Ruins of Enkaat and cull 30 Disembodied Vindicators.",["O"]="Travel to Ruins of Enkaat and cull 30 Disembodied Vindicators.",["T"]="Population Control: Disembodied Vindicator (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200271]=nil end
pfDB["quests"]["zhCN"][8200271]={["D"]="前往恩卡特废墟，削减30名脱体的守备官。",["O"]="前往恩卡特废墟，削减30名脱体的守备官。",["T"]="人口控制：脱体的守备官（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200271]=nil end
pfDB["quests"]["enUS"][8200272]={["D"]="Travel to Ruins of Enkaat and cull 30 Disembodied Protectors.",["O"]="Travel to Ruins of Enkaat and cull 30 Disembodied Protectors.",["T"]="Population Control: Disembodied Protector (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200272]=nil end
pfDB["quests"]["zhCN"][8200272]={["D"]="前往恩卡特废墟，削减30名脱体的保护者。",["O"]="前往恩卡特废墟，削减30名脱体的保护者。",["T"]="人口控制：脱体的保护者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200272]=nil end
pfDB["quests"]["enUS"][8200273]={["D"]="Travel to Celestial Ridge and cull 30 Nether Drakes.",["O"]="Travel to Celestial Ridge and cull 30 Nether Drakes.",["T"]="Population Control: Nether Drake (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200273]=nil end
pfDB["quests"]["zhCN"][8200273]={["D"]="前往天穹山脊，削减30只虚空龙。",["O"]="前往天穹山脊，削减30只虚空龙。",["T"]="人口控制：虚空龙（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200273]=nil end
pfDB["quests"]["enUS"][8200274]={["D"]="Travel to The Crumbling Waste and cull 30 Phase Hunters.",["O"]="Travel to The Crumbling Waste and cull 30 Phase Hunters.",["T"]="Population Control: Phase Hunter (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200274]=nil end
pfDB["quests"]["zhCN"][8200274]={["D"]="前往崩碎废土，削减30只相位猎手。",["O"]="前往崩碎废土，削减30只相位猎手。",["T"]="人口控制：相位猎手（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200274]=nil end
pfDB["quests"]["enUS"][8200275]={["D"]="Travel to Netherstorm and cull 30 Nether Rays.",["O"]="Travel to Netherstorm and cull 30 Nether Rays.",["T"]="Population Control: Nether Ray (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200275]=nil end
pfDB["quests"]["zhCN"][8200275]={["D"]="前往虚空风暴，削减30只虚空鳐。",["O"]="前往虚空风暴，削减30只虚空鳐。",["T"]="人口控制：虚空鳐（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200275]=nil end
pfDB["quests"]["enUS"][8200276]={["D"]="Travel to The Crumbling Waste and cull 30 Sundered Rumblers.",["O"]="Travel to The Crumbling Waste and cull 30 Sundered Rumblers.",["T"]="Population Control: Sundered Rumbler (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200276]=nil end
pfDB["quests"]["zhCN"][8200276]={["D"]="前往崩碎废土，削减30只碎裂轰鸣者。",["O"]="前往崩碎废土，削减30只碎裂轰鸣者。",["T"]="人口控制：碎裂轰鸣者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200276]=nil end
pfDB["quests"]["enUS"][8200277]={["D"]="Travel to The Crumbling Waste and cull 30 Sundered Thunderers.",["O"]="Travel to The Crumbling Waste and cull 30 Sundered Thunderers.",["T"]="Population Control: Sundered Thunderer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200277]=nil end
pfDB["quests"]["zhCN"][8200277]={["D"]="前往崩碎废土，削减30只碎裂雷霆者。",["O"]="前往崩碎废土，削减30只碎裂雷霆者。",["T"]="人口控制：碎裂雷霆者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200277]=nil end
pfDB["quests"]["enUS"][8200278]={["D"]="Travel to The Crumbling Waste and cull 30 Mana Snappers.",["O"]="Travel to The Crumbling Waste and cull 30 Mana Snappers.",["T"]="Population Control: Mana Snapper (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200278]=nil end
pfDB["quests"]["zhCN"][8200278]={["D"]="前往崩碎废土，削减30只法力钳嘴龟。",["O"]="前往崩碎废土，削减30只法力钳嘴龟。",["T"]="人口控制：法力钳嘴龟（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200278]=nil end
pfDB["quests"]["enUS"][8200279]={["D"]="Travel to The Vortex Fields and cull 30 Warp Chasers.",["O"]="Travel to The Vortex Fields and cull 30 Warp Chasers.",["T"]="Population Control: Warp Chaser (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200279]=nil end
pfDB["quests"]["zhCN"][8200279]={["D"]="前往旋涡平原，削减30只迁跃追逐者。",["O"]="前往旋涡平原，削减30只迁跃追逐者。",["T"]="人口控制：迁跃追逐者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200279]=nil end
pfDB["quests"]["enUS"][8200280]={["D"]="Travel to Nagrand and cull 5 Injured Talbuks.",["O"]="Travel to Nagrand and cull 5 Injured Talbuks.",["T"]="Population Control: Injured Talbuk (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200280]=nil end
pfDB["quests"]["zhCN"][8200280]={["D"]="前往纳格兰，削减5只受伤的塔布羊。",["O"]="前往纳格兰，削减5只受伤的塔布羊。",["T"]="人口控制：受伤的塔布羊（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200280]=nil end
pfDB["quests"]["enUS"][8200281]={["D"]="Travel to The Legion Front and cull 30 Wrathguards.",["O"]="Travel to The Legion Front and cull 30 Wrathguards.",["T"]="Population Control: Wrathguard (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200281]=nil end
pfDB["quests"]["zhCN"][8200281]={["D"]="前往军团前线，削减30名愤怒卫士。",["O"]="前往军团前线，削减30名愤怒卫士。",["T"]="人口控制：愤怒卫士（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200281]=nil end
pfDB["quests"]["enUS"][8200282]={["D"]="Travel to The Path of Anguish and cull 30 Heckling Fel Sprites.",["O"]="Travel to The Path of Anguish and cull 30 Heckling Fel Sprites.",["T"]="Population Control: Heckling Fel Sprite (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200282]=nil end
pfDB["quests"]["zhCN"][8200282]={["D"]="前往痛苦之路，削减30只嘲弄的邪能精灵。",["O"]="前往痛苦之路，削减30只嘲弄的邪能精灵。",["T"]="人口控制：嘲弄的邪能精灵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200282]=nil end
pfDB["quests"]["enUS"][8200283]={["D"]="Travel to The Legion Front and cull 6 Doomwhisperers.",["O"]="Travel to The Legion Front and cull 6 Doomwhisperers.",["T"]="Population Control: Doomwhisperer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200283]=nil end
pfDB["quests"]["zhCN"][8200283]={["D"]="前往军团前线，削减6名末日低语者。",["O"]="前往军团前线，削减6名末日低语者。",["T"]="人口控制：末日低语者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200283]=nil end
pfDB["quests"]["enUS"][8200284]={["D"]="Travel to The Path of Anguish and cull 30 Flamewaker Imps.",["O"]="Travel to The Path of Anguish and cull 30 Flamewaker Imps.",["T"]="Population Control: Flamewaker Imp (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200284]=nil end
pfDB["quests"]["zhCN"][8200284]={["D"]="前往痛苦之路，削减30只烈焰行者小鬼。",["O"]="前往痛苦之路，削减30只烈焰行者小鬼。",["T"]="人口控制：烈焰行者小鬼（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200284]=nil end
pfDB["quests"]["enUS"][8200286]={["D"]="Travel to Hellfire Peninsula and cull 30 Quillfang Skitterers.",["O"]="Travel to Hellfire Peninsula and cull 30 Quillfang Skitterers.",["T"]="Population Control: Quillfang Skitterer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200286]=nil end
pfDB["quests"]["zhCN"][8200286]={["D"]="前往地狱火半岛，削减30只刺牙疾行者。",["O"]="前往地狱火半岛，削减30只刺牙疾行者。",["T"]="人口控制：刺牙疾行者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200286]=nil end
pfDB["quests"]["enUS"][8200287]={["D"]="Travel to The Legion Front and cull 30 Fel Handlers.",["O"]="Travel to The Legion Front and cull 30 Fel Handlers.",["T"]="Population Control: Fel Handler (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200287]=nil end
pfDB["quests"]["zhCN"][8200287]={["D"]="前往军团前线，削减30名邪能驯犬者。",["O"]="前往军团前线，削减30名邪能驯犬者。",["T"]="人口控制：邪能驯犬者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200287]=nil end
pfDB["quests"]["enUS"][8200288]={["D"]="Travel to Pools of Aggonar and cull 3 Mistress of Dooms.",["O"]="Travel to Pools of Aggonar and cull 3 Mistress of Dooms.",["T"]="Population Control: Mistress of Doom (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200288]=nil end
pfDB["quests"]["zhCN"][8200288]={["D"]="前往阿戈纳尔之池，削减3名末日女主人。",["O"]="前往阿戈纳尔之池，削减3名末日女主人。",["T"]="人口控制：末日女主人（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200288]=nil end
pfDB["quests"]["enUS"][8200289]={["D"]="Travel to Hellfire Peninsula and cull 30 Infernal Warbringers.",["O"]="Travel to Hellfire Peninsula and cull 30 Infernal Warbringers.",["T"]="Population Control: Infernal Warbringer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200289]=nil end
pfDB["quests"]["zhCN"][8200289]={["D"]="前往地狱火半岛，削减30只地狱火战争使者。",["O"]="前往地狱火半岛，削减30只地狱火战争使者。",["T"]="人口控制：地狱火战争使者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200289]=nil end
pfDB["quests"]["enUS"][8200290]={["D"]="Travel to Hellfire Peninsula and cull 3 Armored Gryphon Destroyers.",["O"]="Travel to Hellfire Peninsula and cull 3 Armored Gryphon Destroyers.",["T"]="Population Control: Armored Gryphon Destroyer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200290]=nil end
pfDB["quests"]["zhCN"][8200290]={["D"]="前往地狱火半岛，削减3只装甲狮鹫毁灭者。",["O"]="前往地狱火半岛，削减3只装甲狮鹫毁灭者。",["T"]="人口控制：装甲狮鹫毁灭者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200290]=nil end
pfDB["quests"]["enUS"][8200291]={["D"]="Travel to Sha'naari Wastes and cull 30 Thornfang Ravagers.",["O"]="Travel to Sha'naari Wastes and cull 30 Thornfang Ravagers.",["T"]="Population Control: Thornfang Ravager (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200291]=nil end
pfDB["quests"]["zhCN"][8200291]={["D"]="前往沙纳尔废土，削减30只刺牙掠夺者。",["O"]="前往沙纳尔废土，削减30只刺牙掠夺者。",["T"]="人口控制：刺牙掠夺者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200291]=nil end
pfDB["quests"]["enUS"][8200292]={["D"]="Travel to Sha'naari Wastes and cull 30 Thornfang Venomspitters.",["O"]="Travel to Sha'naari Wastes and cull 30 Thornfang Venomspitters.",["T"]="Population Control: Thornfang Venomspitter (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200292]=nil end
pfDB["quests"]["zhCN"][8200292]={["D"]="前往沙纳尔废土，削减30只刺牙毒唾者。",["O"]="前往沙纳尔废土，削减30只刺牙毒唾者。",["T"]="人口控制：刺牙毒唾者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200292]=nil end
pfDB["quests"]["enUS"][8200293]={["D"]="Travel to The Dead Mire and cull 30 Withered Bog Lords.",["O"]="Travel to The Dead Mire and cull 30 Withered Bog Lords.",["T"]="Population Control: Withered Bog Lord (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200293]=nil end
pfDB["quests"]["zhCN"][8200293]={["D"]="前往死亡泥沼，削减30只枯萎沼泽领主。",["O"]="前往死亡泥沼，削减30只枯萎沼泽领主。",["T"]="人口控制：枯萎沼泽领主（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200293]=nil end
pfDB["quests"]["enUS"][8200294]={["D"]="Travel to Hellfire Peninsula and cull 5 Maiden of Pains.",["O"]="Travel to Hellfire Peninsula and cull 5 Maiden of Pains.",["T"]="Population Control: Maiden of Pain (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200294]=nil end
pfDB["quests"]["zhCN"][8200294]={["D"]="前往地狱火半岛，削减5名痛苦少女。",["O"]="前往地狱火半岛，削减5名痛苦少女。",["T"]="人口控制：痛苦少女（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200294]=nil end
pfDB["quests"]["enUS"][8200295]={["D"]="Travel to Zeth'Gor and cull 6 Bleeding Hollow Worgs.",["O"]="Travel to Zeth'Gor and cull 6 Bleeding Hollow Worgs.",["T"]="Population Control: Bleeding Hollow Worg (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200295]=nil end
pfDB["quests"]["zhCN"][8200295]={["D"]="前往塞斯高，削减6只血环座狼。",["O"]="前往塞斯高，削减6只血环座狼。",["T"]="人口控制：血环座狼（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200295]=nil end
pfDB["quests"]["enUS"][8200296]={["D"]="Travel to The Path of Anguish and cull 6 Dreadcallers.",["O"]="Travel to The Path of Anguish and cull 6 Dreadcallers.",["T"]="Population Control: Dreadcaller (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200296]=nil end
pfDB["quests"]["zhCN"][8200296]={["D"]="前往痛苦之路，削减6名恐惧召唤者。",["O"]="前往痛苦之路，削减6名恐惧召唤者。",["T"]="人口控制：恐惧召唤者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200296]=nil end
pfDB["quests"]["enUS"][8200297]={["D"]="Travel to Quagg Ridge and cull 10 Starving Bog Lords.",["O"]="Travel to Quagg Ridge and cull 10 Starving Bog Lords.",["T"]="Population Control: Starving Bog Lord (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200297]=nil end
pfDB["quests"]["zhCN"][8200297]={["D"]="前往夸格山脊，削减10只饥饿沼泽领主。",["O"]="前往夸格山脊，削减10只饥饿沼泽领主。",["T"]="人口控制：饥饿沼泽领主（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200297]=nil end
pfDB["quests"]["enUS"][8200298]={["D"]="Travel to Void Ridge and cull 10 Vacillating Voidcallers.",["O"]="Travel to Void Ridge and cull 10 Vacillating Voidcallers.",["T"]="Population Control: Vacillating Voidcaller (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200298]=nil end
pfDB["quests"]["zhCN"][8200298]={["D"]="前往虚空山脊，削减10只摇摆的虚空召唤者。",["O"]="前往虚空山脊，削减10只摇摆的虚空召唤者。",["T"]="人口控制：摇摆的虚空召唤者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200298]=nil end
pfDB["quests"]["enUS"][8200299]={["D"]="Travel to The Dead Mire and cull 30 Marshrock Threshalisks.",["O"]="Travel to The Dead Mire and cull 30 Marshrock Threshalisks.",["T"]="Population Control: Marshrock Threshalisk (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200299]=nil end
pfDB["quests"]["zhCN"][8200299]={["D"]="前往死亡泥沼，削减30只沼岩鞭尾蜥。",["O"]="前往死亡泥沼，削减30只沼岩鞭尾蜥。",["T"]="人口控制：沼岩鞭尾蜥（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200299]=nil end
pfDB["quests"]["enUS"][8200300]={["D"]="Travel to Zangarmarsh and cull 30 Ironspine Threshalisks.",["O"]="Travel to Zangarmarsh and cull 30 Ironspine Threshalisks.",["T"]="Population Control: Ironspine Threshalisk (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200300]=nil end
pfDB["quests"]["zhCN"][8200300]={["D"]="前往赞加沼泽，削减30只铁脊鞭尾蜥。",["O"]="前往赞加沼泽，削减30只铁脊鞭尾蜥。",["T"]="人口控制：铁脊鞭尾蜥（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200300]=nil end
pfDB["quests"]["enUS"][8200301]={["D"]="Travel to Zangarmarsh and cull 13 Ironspine Gazers.",["O"]="Travel to Zangarmarsh and cull 13 Ironspine Gazers.",["T"]="Population Control: Ironspine Gazer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200301]=nil end
pfDB["quests"]["zhCN"][8200301]={["D"]="前往赞加沼泽，削减13只铁脊凝视者。",["O"]="前往赞加沼泽，削减13只铁脊凝视者。",["T"]="人口控制：铁脊凝视者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200301]=nil end
pfDB["quests"]["enUS"][8200302]={["D"]="Travel to Quagg Ridge and cull 30 Fungal Giants.",["O"]="Travel to Quagg Ridge and cull 30 Fungal Giants.",["T"]="Population Control: Fungal Giant (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200302]=nil end
pfDB["quests"]["zhCN"][8200302]={["D"]="前往夸格山脊，削减30只真菌巨人。",["O"]="前往夸格山脊，削减30只真菌巨人。",["T"]="人口控制：真菌巨人（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200302]=nil end
pfDB["quests"]["enUS"][8200303]={["D"]="Travel to Shadowmoon Valley and cull 30 Wrathwalkers.",["O"]="Travel to Shadowmoon Valley and cull 30 Wrathwalkers.",["T"]="Population Control: Wrathwalker (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200303]=nil end
pfDB["quests"]["zhCN"][8200303]={["D"]="前往影月谷，削减30只愤怒行者。",["O"]="前往影月谷，削减30只愤怒行者。",["T"]="人口控制：愤怒行者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200303]=nil end
pfDB["quests"]["enUS"][8200304]={["D"]="Travel to Legion Hold and cull 14 Mo'arg Weaponsmiths.",["O"]="Travel to Legion Hold and cull 14 Mo'arg Weaponsmiths.",["T"]="Population Control: Mo'arg Weaponsmith (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200304]=nil end
pfDB["quests"]["zhCN"][8200304]={["D"]="前往军团要塞，削减14名莫尔戈武器匠。",["O"]="前往军团要塞，削减14名莫尔戈武器匠。",["T"]="人口控制：莫尔戈武器匠（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200304]=nil end
pfDB["quests"]["enUS"][8200305]={["D"]="Travel to The Deathforge and cull 4 Deathforge Smiths.",["O"]="Travel to The Deathforge and cull 4 Deathforge Smiths.",["T"]="Population Control: Deathforge Smith (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200305]=nil end
pfDB["quests"]["zhCN"][8200305]={["D"]="前往死亡熔炉，削减4名死亡熔炉铁匠。",["O"]="前往死亡熔炉，削减4名死亡熔炉铁匠。",["T"]="人口控制：死亡熔炉铁匠（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200305]=nil end
pfDB["quests"]["enUS"][8200306]={["D"]="Travel to The Deathforge and cull 3 Cooling Infernals.",["O"]="Travel to The Deathforge and cull 3 Cooling Infernals.",["T"]="Population Control: Cooling Infernal (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200306]=nil end
pfDB["quests"]["zhCN"][8200306]={["D"]="前往死亡熔炉，削减3只冷却的地狱火。",["O"]="前往死亡熔炉，削减3只冷却的地狱火。",["T"]="人口控制：冷却的地狱火（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200306]=nil end
pfDB["quests"]["enUS"][8200307]={["D"]="Travel to Coilskar Point and cull 30 Coilskar Cobras.",["O"]="Travel to Coilskar Point and cull 30 Coilskar Cobras.",["T"]="Population Control: Coilskar Cobra (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200307]=nil end
pfDB["quests"]["zhCN"][8200307]={["D"]="前往盘牙哨站，削减30只盘牙眼镜蛇。",["O"]="前往盘牙哨站，削减30只盘牙眼镜蛇。",["T"]="人口控制：盘牙眼镜蛇（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200307]=nil end
pfDB["quests"]["enUS"][8200308]={["D"]="Travel to Illidari Point and cull 3 Illidari Dreadbringers.",["O"]="Travel to Illidari Point and cull 3 Illidari Dreadbringers.",["T"]="Population Control: Illidari Dreadbringer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200308]=nil end
pfDB["quests"]["zhCN"][8200308]={["D"]="前往伊利达雷哨站，削减3名伊利达雷恐惧使者。",["O"]="前往伊利达雷哨站，削减3名伊利达雷恐惧使者。",["T"]="人口控制：伊利达雷恐惧使者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200308]=nil end
pfDB["quests"]["enUS"][8200309]={["D"]="Travel to Illidari Point and cull 4 Illidari Painlashers.",["O"]="Travel to Illidari Point and cull 4 Illidari Painlashers.",["T"]="Population Control: Illidari Painlasher (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200309]=nil end
pfDB["quests"]["zhCN"][8200309]={["D"]="前往伊利达雷哨站，削减4名伊利达雷痛苦鞭笞者。",["O"]="前往伊利达雷哨站，削减4名伊利达雷痛苦鞭笞者。",["T"]="人口控制：伊利达雷痛苦鞭笞者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200309]=nil end
pfDB["quests"]["enUS"][8200310]={["D"]="Travel to Warden's Cage and cull 30 Illidari Agonizers.",["O"]="Travel to Warden's Cage and cull 30 Illidari Agonizers.",["T"]="Population Control: Illidari Agonizer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200310]=nil end
pfDB["quests"]["zhCN"][8200310]={["D"]="前往守望者牢笼，削减30名伊利达雷折磨者。",["O"]="前往守望者牢笼，削减30名伊利达雷折磨者。",["T"]="人口控制：伊利达雷折磨者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200310]=nil end
pfDB["quests"]["enUS"][8200311]={["D"]="Travel to Illidari Point and cull 30 Illidari Shocktroopers.",["O"]="Travel to Illidari Point and cull 30 Illidari Shocktroopers.",["T"]="Population Control: Illidari Shocktrooper (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200311]=nil end
pfDB["quests"]["zhCN"][8200311]={["D"]="前往伊利达雷哨站，削减30名伊利达雷突击兵。",["O"]="前往伊利达雷哨站，削减30名伊利达雷突击兵。",["T"]="人口控制：伊利达雷突击兵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200311]=nil end
pfDB["quests"]["enUS"][8200312]={["D"]="Travel to Sketh'lon Base Camp and cull 8 Dark Conclave Talonites.",["O"]="Travel to Sketh'lon Base Camp and cull 8 Dark Conclave Talonites.",["T"]="Population Control: Dark Conclave Talonite (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200312]=nil end
pfDB["quests"]["zhCN"][8200312]={["D"]="前往斯凯斯隆营地，削减8名黑暗议会鸦人。",["O"]="前往斯凯斯隆营地，削减8名黑暗议会鸦人。",["T"]="人口控制：黑暗议会鸦人（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200312]=nil end
pfDB["quests"]["enUS"][8200313]={["D"]="Travel to Sketh'lon Wreckage and cull 13 Dark Conclave Shadowmancers.",["O"]="Travel to Sketh'lon Wreckage and cull 13 Dark Conclave Shadowmancers.",["T"]="Population Control: Dark Conclave Shadowmancer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200313]=nil end
pfDB["quests"]["zhCN"][8200313]={["D"]="前往斯凯斯隆残骸，削减13名黑暗议会暗影法师。",["O"]="前往斯凯斯隆残骸，削减13名黑暗议会暗影法师。",["T"]="人口控制：黑暗议会暗影法师（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200313]=nil end
pfDB["quests"]["enUS"][8200314]={["D"]="Travel to Arklon Ruins and cull 12 Artifact Seekers.",["O"]="Travel to Arklon Ruins and cull 12 Artifact Seekers.",["T"]="Population Control: Artifact Seeker (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200314]=nil end
pfDB["quests"]["zhCN"][8200314]={["D"]="前往阿尔克隆废墟，削减12名神器搜寻者。",["O"]="前往阿尔克隆废墟，削减12名神器搜寻者。",["T"]="人口控制：神器搜寻者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200314]=nil end
pfDB["quests"]["enUS"][8200315]={["D"]="Travel to Arklon Ruins and cull 7 Felblade Doomguards.",["O"]="Travel to Arklon Ruins and cull 7 Felblade Doomguards.",["T"]="Population Control: Felblade Doomguard (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200315]=nil end
pfDB["quests"]["zhCN"][8200315]={["D"]="前往阿尔克隆废墟，削减7名邪刃末日守卫。",["O"]="前往阿尔克隆废墟，削减7名邪刃末日守卫。",["T"]="人口控制：邪刃末日守卫（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200315]=nil end
pfDB["quests"]["enUS"][8200316]={["D"]="Travel to Town Square and cull 30 Severed Spirits.",["O"]="Travel to Town Square and cull 30 Severed Spirits.",["T"]="Population Control: Severed Spirit (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200316]=nil end
pfDB["quests"]["zhCN"][8200316]={["D"]="前往城镇广场，削减30只断裂灵魂。",["O"]="前往城镇广场，削减30只断裂灵魂。",["T"]="人口控制：断裂灵魂（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200316]=nil end
pfDB["quests"]["enUS"][8200317]={["D"]="Travel to Forge Camp: Anger and cull 5 Doomforge Engineers.",["O"]="Travel to Forge Camp: Anger and cull 5 Doomforge Engineers.",["T"]="Population Control: Doomforge Engineer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200317]=nil end
pfDB["quests"]["zhCN"][8200317]={["D"]="前往铸炉营地：愤怒，削减5名末日熔炉工程师。",["O"]="前往铸炉营地：愤怒，削减5名末日熔炉工程师。",["T"]="人口控制：末日熔炉工程师（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200317]=nil end
pfDB["quests"]["enUS"][8200318]={["D"]="Travel to Forge Camp: Anger and cull 7 Doomforge Attendants.",["O"]="Travel to Forge Camp: Anger and cull 7 Doomforge Attendants.",["T"]="Population Control: Doomforge Attendant (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200318]=nil end
pfDB["quests"]["zhCN"][8200318]={["D"]="前往铸炉营地：愤怒，削减7名末日熔炉侍从。",["O"]="前往铸炉营地：愤怒，削减7名末日熔炉侍从。",["T"]="人口控制：末日熔炉侍从（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200318]=nil end
pfDB["quests"]["enUS"][8200319]={["D"]="Travel to Forge Camp: Terror and cull 13 Abyssal Flamebringers.",["O"]="Travel to Forge Camp: Terror and cull 13 Abyssal Flamebringers.",["T"]="Population Control: Abyssal Flamebringer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200319]=nil end
pfDB["quests"]["zhCN"][8200319]={["D"]="前往铸炉营地：恐惧，削减13只深渊烈焰使者。",["O"]="前往铸炉营地：恐惧，削减13只深渊烈焰使者。",["T"]="人口控制：深渊烈焰使者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200319]=nil end
pfDB["quests"]["enUS"][8200320]={["D"]="Travel to Death's Door and cull 30 Deathforge Technicians.",["O"]="Travel to Death's Door and cull 30 Deathforge Technicians.",["T"]="Population Control: Deathforge Technician (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200320]=nil end
pfDB["quests"]["zhCN"][8200320]={["D"]="前往死亡之门，削减30名死亡熔炉技师。",["O"]="前往死亡之门，削减30名死亡熔炉技师。",["T"]="人口控制：死亡熔炉技师（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200320]=nil end
pfDB["quests"]["enUS"][8200321]={["D"]="Travel to Bloodmaul Ravine and cull 14 Bloodmaul Dire Wolfs.",["O"]="Travel to Bloodmaul Ravine and cull 14 Bloodmaul Dire Wolfs.",["T"]="Population Control: Bloodmaul Dire Wolf (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200321]=nil end
pfDB["quests"]["zhCN"][8200321]={["D"]="前往血槌峡谷，削减14只血槌恐狼。",["O"]="前往血槌峡谷，削减14只血槌恐狼。",["T"]="人口控制：血槌恐狼（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200321]=nil end
pfDB["quests"]["enUS"][8200322]={["D"]="Travel to Darkcrest Shore and cull 9 Darkcrest Sentrys.",["O"]="Travel to Darkcrest Shore and cull 9 Darkcrest Sentrys.",["T"]="Population Control: Darkcrest Sentry (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200322]=nil end
pfDB["quests"]["zhCN"][8200322]={["D"]="前往暗冠海岸，削减9名暗冠哨兵。",["O"]="前往暗冠海岸，削减9名暗冠哨兵。",["T"]="人口控制：暗冠哨兵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200322]=nil end
pfDB["quests"]["enUS"][8200323]={["D"]="Travel to Zangarmarsh and cull 10 Bloodscale Sentrys.",["O"]="Travel to Zangarmarsh and cull 10 Bloodscale Sentrys.",["T"]="Population Control: Bloodscale Sentry (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200323]=nil end
pfDB["quests"]["zhCN"][8200323]={["D"]="前往赞加沼泽，削减10名血鳞哨兵。",["O"]="前往赞加沼泽，削减10名血鳞哨兵。",["T"]="人口控制：血鳞哨兵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200323]=nil end
pfDB["quests"]["enUS"][8200324]={["D"]="Travel to Ruins of Farahlon and cull 30 Hound of Culuthass.",["O"]="Travel to Ruins of Farahlon and cull 30 Hound of Culuthass.",["T"]="Population Control: Hound of Culuthas (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200324]=nil end
pfDB["quests"]["zhCN"][8200324]={["D"]="前往法拉隆废墟，削减30只库鲁萨斯猎犬。",["O"]="前往法拉隆废墟，削减30只库鲁萨斯猎犬。",["T"]="人口控制：库鲁萨斯猎犬（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200324]=nil end
pfDB["quests"]["enUS"][8200325]={["D"]="Travel to Zangarmarsh and cull 30 Bloodthirsty Marshfangs.",["O"]="Travel to Zangarmarsh and cull 30 Bloodthirsty Marshfangs.",["T"]="Population Control: Bloodthirsty Marshfang (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200325]=nil end
pfDB["quests"]["zhCN"][8200325]={["D"]="前往赞加沼泽，削减30只嗜血沼泽牙。",["O"]="前往赞加沼泽，削减30只嗜血沼泽牙。",["T"]="人口控制：嗜血沼泽牙（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200325]=nil end
pfDB["quests"]["enUS"][8200326]={["D"]="Travel to Zangarmarsh and cull 30 Bogflare Needlers.",["O"]="Travel to Zangarmarsh and cull 30 Bogflare Needlers.",["T"]="Population Control: Bogflare Needler (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200326]=nil end
pfDB["quests"]["zhCN"][8200326]={["D"]="前往赞加沼泽，削减30只沼泽光针者。",["O"]="前往赞加沼泽，削减30只沼泽光针者。",["T"]="人口控制：沼泽光针者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200326]=nil end
pfDB["quests"]["enUS"][8200327]={["D"]="Travel to Zangarmarsh and cull 12 Fenglow Stingers.",["O"]="Travel to Zangarmarsh and cull 12 Fenglow Stingers.",["T"]="Population Control: Fenglow Stinger (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200327]=nil end
pfDB["quests"]["zhCN"][8200327]={["D"]="前往赞加沼泽，削减12只沼光螫刺者。",["O"]="前往赞加沼泽，削减12只沼光螫刺者。",["T"]="人口控制：沼光螫刺者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200327]=nil end
pfDB["quests"]["enUS"][8200328]={["D"]="Travel to Zangarmarsh and cull 30 Ragestone Threshalisks.",["O"]="Travel to Zangarmarsh and cull 30 Ragestone Threshalisks.",["T"]="Population Control: Ragestone Threshalisk (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200328]=nil end
pfDB["quests"]["zhCN"][8200328]={["D"]="前往赞加沼泽，削减30只岩脊鞭尾蜥。",["O"]="前往赞加沼泽，削减30只岩脊鞭尾蜥。",["T"]="人口控制：岩脊鞭尾蜥（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200328]=nil end
pfDB["quests"]["enUS"][8200329]={["D"]="Travel to Zangarmarsh and cull 30 Ragestone Tramplers.",["O"]="Travel to Zangarmarsh and cull 30 Ragestone Tramplers.",["T"]="Population Control: Ragestone Trampler (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200329]=nil end
pfDB["quests"]["zhCN"][8200329]={["D"]="前往赞加沼泽，削减30只岩脊践踏者。",["O"]="前往赞加沼泽，削减30只岩脊践踏者。",["T"]="人口控制：岩脊践踏者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200329]=nil end
pfDB["quests"]["enUS"][8200330]={["D"]="Travel to The Dead Mire and cull 14 Marshrock Stompers.",["O"]="Travel to The Dead Mire and cull 14 Marshrock Stompers.",["T"]="Population Control: Marshrock Stomper (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200330]=nil end
pfDB["quests"]["zhCN"][8200330]={["D"]="前往死亡泥沼，削减14只沼岩践踏者。",["O"]="前往死亡泥沼，削减14只沼岩践踏者。",["T"]="人口控制：沼岩践踏者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200330]=nil end
pfDB["quests"]["enUS"][8200331]={["D"]="Travel to Manaforge Ara and cull 30 Gan'arg Warp-Tinkers.",["O"]="Travel to Manaforge Ara and cull 30 Gan'arg Warp-Tinkers.",["T"]="Population Control: Gan'arg Warp-Tinker (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200331]=nil end
pfDB["quests"]["zhCN"][8200331]={["D"]="前往法力熔炉阿拉，削减30名甘纳尔迁跃工匠。",["O"]="前往法力熔炉阿拉，削减30名甘纳尔迁跃工匠。",["T"]="人口控制：甘纳尔迁跃工匠（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200331]=nil end
pfDB["quests"]["enUS"][8200332]={["D"]="Travel to The Lagoon and cull 30 Lagoon Eels.",["O"]="Travel to The Lagoon and cull 30 Lagoon Eels.",["T"]="Population Control: Lagoon Eel (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200332]=nil end
pfDB["quests"]["zhCN"][8200332]={["D"]="前往泻湖，削减30条泻湖鳗鱼。",["O"]="前往泻湖，削减30条泻湖鳗鱼。",["T"]="人口控制：泻湖鳗鱼（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200332]=nil end
pfDB["quests"]["enUS"][8200333]={["D"]="Travel to The Dead Mire and cull 30 Parched Hydras.",["O"]="Travel to The Dead Mire and cull 30 Parched Hydras.",["T"]="Population Control: Parched Hydra (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200333]=nil end
pfDB["quests"]["zhCN"][8200333]={["D"]="前往死亡泥沼，削减30只干涸九头蛇。",["O"]="前往死亡泥沼，削减30只干涸九头蛇。",["T"]="人口控制：干涸九头蛇（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200333]=nil end
pfDB["quests"]["enUS"][8200334]={["D"]="Travel to Trelleum Mine and cull 9 Mo'arg Warp-Masters.",["O"]="Travel to Trelleum Mine and cull 9 Mo'arg Warp-Masters.",["T"]="Population Control: Mo'arg Warp-Master (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200334]=nil end
pfDB["quests"]["zhCN"][8200334]={["D"]="前往特雷利姆矿，削减9名莫尔戈迁跃大师。",["O"]="前往特雷利姆矿，削减9名莫尔戈迁跃大师。",["T"]="人口控制：莫尔戈迁跃大师（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200334]=nil end
pfDB["quests"]["enUS"][8200335]={["D"]="Travel to Daggermaw Canyon and cull 11 Bloodmaul Battle Worgs.",["O"]="Travel to Daggermaw Canyon and cull 11 Bloodmaul Battle Worgs.",["T"]="Population Control: Bloodmaul Battle Worg (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200335]=nil end
pfDB["quests"]["zhCN"][8200335]={["D"]="前往匕首喉峡谷，削减11只血槌战斗座狼。",["O"]="前往匕首喉峡谷，削减11只血槌战斗座狼。",["T"]="人口控制：血槌战斗座狼（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200335]=nil end
pfDB["quests"]["enUS"][8200336]={["D"]="Travel to Celestial Ridge and cull 3 Nether Dragons.",["O"]="Travel to Celestial Ridge and cull 3 Nether Dragons.",["T"]="Population Control: Nether Dragon (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200336]=nil end
pfDB["quests"]["zhCN"][8200336]={["D"]="前往天穹山脊，削减3只虚空龙。",["O"]="前往天穹山脊，削减3只虚空龙。",["T"]="人口控制：虚空龙（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200336]=nil end
pfDB["quests"]["enUS"][8200337]={["D"]="Travel to Zangarmarsh and cull 30 Young Sporebats.",["O"]="Travel to Zangarmarsh and cull 30 Young Sporebats.",["T"]="Population Control: Young Sporebat (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200337]=nil end
pfDB["quests"]["zhCN"][8200337]={["D"]="前往赞加沼泽，削减30只幼年孢子蝠。",["O"]="前往赞加沼泽，削减30只幼年孢子蝠。",["T"]="人口控制：幼年孢子蝠（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200337]=nil end
pfDB["quests"]["enUS"][8200338]={["D"]="Travel to Ruins of Farahlon and cull 10 Eye of Culuthass.",["O"]="Travel to Ruins of Farahlon and cull 10 Eye of Culuthass.",["T"]="Population Control: Eye of Culuthas (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200338]=nil end
pfDB["quests"]["zhCN"][8200338]={["D"]="前往法拉隆废墟，削减10只库鲁萨斯之眼。",["O"]="前往法拉隆废墟，削减10只库鲁萨斯之眼。",["T"]="人口控制：库鲁萨斯之眼（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200338]=nil end
pfDB["quests"]["enUS"][8200339]={["D"]="Travel to Invasion Point: Destroyer and cull 4 Warp-Gate Engineers.",["O"]="Travel to Invasion Point: Destroyer and cull 4 Warp-Gate Engineers.",["T"]="Population Control: Warp-Gate Engineer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200339]=nil end
pfDB["quests"]["zhCN"][8200339]={["D"]="前往入侵点：毁灭者，削减4名迁跃门工程师。",["O"]="前往入侵点：毁灭者，削减4名迁跃门工程师。",["T"]="人口控制：迁跃门工程师（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200339]=nil end
pfDB["quests"]["enUS"][8200340]={["D"]="Travel to Town Square and cull 9 Kirin'Var Apprentices.",["O"]="Travel to Town Square and cull 9 Kirin'Var Apprentices.",["T"]="Population Control: Kirin'Var Apprentice (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200340]=nil end
pfDB["quests"]["zhCN"][8200340]={["D"]="前往城镇广场，削减9名基尔瓦学徒。",["O"]="前往城镇广场，削减9名基尔瓦学徒。",["T"]="人口控制：基尔瓦学徒（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200340]=nil end
pfDB["quests"]["enUS"][8200341]={["D"]="Travel to Chapel Yard and cull 4 Skeletal Stallions.",["O"]="Travel to Chapel Yard and cull 4 Skeletal Stallions.",["T"]="Population Control: Skeletal Stallion (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200341]=nil end
pfDB["quests"]["zhCN"][8200341]={["D"]="前往教堂庭院，削减4只骷髅战马。",["O"]="前往教堂庭院，削减4只骷髅战马。",["T"]="人口控制：骷髅战马（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200341]=nil end
pfDB["quests"]["enUS"][8200342]={["D"]="Travel to The Path of Conquest and cull 30 Eclipsion Dragonhawks.",["O"]="Travel to The Path of Conquest and cull 30 Eclipsion Dragonhawks.",["T"]="Population Control: Eclipsion Dragonhawk (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200342]=nil end
pfDB["quests"]["zhCN"][8200342]={["D"]="前往征服之路，削减30只日蚀龙鹰。",["O"]="前往征服之路，削减30只日蚀龙鹰。",["T"]="人口控制：日蚀龙鹰（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200342]=nil end
pfDB["quests"]["enUS"][8200343]={["D"]="Travel to Skald and cull 30 Searing Elementals.",["O"]="Travel to Skald and cull 30 Searing Elementals.",["T"]="Population Control: Searing Elemental (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200343]=nil end
pfDB["quests"]["zhCN"][8200343]={["D"]="前往斯卡尔德，削减30只灼热元素。",["O"]="前往斯卡尔德，削减30只灼热元素。",["T"]="人口控制：灼热元素（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200343]=nil end
pfDB["quests"]["enUS"][8200344]={["D"]="Travel to Netherstorm and cull 30 Warp Monstrositys.",["O"]="Travel to Netherstorm and cull 30 Warp Monstrositys.",["T"]="Population Control: Warp Monstrosity (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200344]=nil end
pfDB["quests"]["zhCN"][8200344]={["D"]="前往虚空风暴，削减30只迁跃畸变怪。",["O"]="前往虚空风暴，削减30只迁跃畸变怪。",["T"]="人口控制：迁跃畸变怪（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200344]=nil end
pfDB["quests"]["enUS"][8200345]={["D"]="Travel to Forge Camp: Wrath and cull 13 Wrath Hounds.",["O"]="Travel to Forge Camp: Wrath and cull 13 Wrath Hounds.",["T"]="Population Control: Wrath Hound (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200345]=nil end
pfDB["quests"]["zhCN"][8200345]={["D"]="前往铸炉营地：狂怒，削减13只愤怒猎犬。",["O"]="前往铸炉营地：狂怒，削减13只愤怒猎犬。",["T"]="人口控制：愤怒猎犬（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200345]=nil end
pfDB["quests"]["enUS"][8200346]={["D"]="Travel to Voidwind Plateau and cull 30 Craghide Basilisks.",["O"]="Travel to Voidwind Plateau and cull 30 Craghide Basilisks.",["T"]="Population Control: Craghide Basilisk (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200346]=nil end
pfDB["quests"]["zhCN"][8200346]={["D"]="前往虚空风高原，削减30只岩皮蜥蜴。",["O"]="前往虚空风高原，削减30只岩皮蜥蜴。",["T"]="人口控制：岩皮蜥蜴（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200346]=nil end
pfDB["quests"]["enUS"][8200347]={["D"]="Travel to The Stormspire and cull 30 Talbuk Does.",["O"]="Travel to The Stormspire and cull 30 Talbuk Does.",["T"]="Population Control: Talbuk Doe (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200347]=nil end
pfDB["quests"]["zhCN"][8200347]={["D"]="前往风暴尖塔，削减30只雌性塔布羊。",["O"]="前往风暴尖塔，削减30只雌性塔布羊。",["T"]="人口控制：雌性塔布羊（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200347]=nil end
pfDB["quests"]["enUS"][8200348]={["D"]="Travel to Eco-Dome Midrealm and cull 13 Shimmerwing Moths.",["O"]="Travel to Eco-Dome Midrealm and cull 13 Shimmerwing Moths.",["T"]="Population Control: Shimmerwing Moth (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200348]=nil end
pfDB["quests"]["zhCN"][8200348]={["D"]="前往生态穹顶中间领域，削减13只闪翼蛾。",["O"]="前往生态穹顶中间领域，削减13只闪翼蛾。",["T"]="人口控制：闪翼蛾（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200348]=nil end
pfDB["quests"]["enUS"][8200349]={["D"]="Travel to Eco-Dome Farfield and cull 30 Scythetooth Raptors.",["O"]="Travel to Eco-Dome Farfield and cull 30 Scythetooth Raptors.",["T"]="Population Control: Scythetooth Raptor (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200349]=nil end
pfDB["quests"]["zhCN"][8200349]={["D"]="前往生态穹顶远域，削减30只镰牙迅猛龙。",["O"]="前往生态穹顶远域，削减30只镰牙迅猛龙。",["T"]="人口控制：镰牙迅猛龙（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200349]=nil end
pfDB["quests"]["enUS"][8200350]={["D"]="Travel to Eco-Dome Midrealm and cull 30 Ripfang Lynxs.",["O"]="Travel to Eco-Dome Midrealm and cull 30 Ripfang Lynxs.",["T"]="Population Control: Ripfang Lynx (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200350]=nil end
pfDB["quests"]["zhCN"][8200350]={["D"]="前往生态穹顶中间领域，削减30只裂牙山猫。",["O"]="前往生态穹顶中间领域，削减30只裂牙山猫。",["T"]="人口控制：裂牙山猫（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200350]=nil end
pfDB["quests"]["enUS"][8200351]={["D"]="Travel to The Vortex Fields and cull 5 Swiftwing Shredders.",["O"]="Travel to The Vortex Fields and cull 5 Swiftwing Shredders.",["T"]="Population Control: Swiftwing Shredder (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200351]=nil end
pfDB["quests"]["zhCN"][8200351]={["D"]="前往旋涡平原，削减5只迅翼撕裂者。",["O"]="前往旋涡平原，削减5只迅翼撕裂者。",["T"]="人口控制：迅翼撕裂者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200351]=nil end
pfDB["quests"]["enUS"][8200352]={["D"]="Travel to The Living Grove and cull 30 Fey Drakes.",["O"]="Travel to The Living Grove and cull 30 Fey Drakes.",["T"]="Population Control: Fey Drake (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200352]=nil end
pfDB["quests"]["zhCN"][8200352]={["D"]="前往活林，削减30只妖精龙。",["O"]="前往活林，削减30只妖精龙。",["T"]="人口控制：妖精龙（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200352]=nil end
pfDB["quests"]["enUS"][8200353]={["D"]="Travel to Scalewing Shelf and cull 12 Ridgespine Stalkers.",["O"]="Travel to Scalewing Shelf and cull 12 Ridgespine Stalkers.",["T"]="Population Control: Ridgespine Stalker (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200353]=nil end
pfDB["quests"]["zhCN"][8200353]={["D"]="前往鳞翼台地，削减12只脊刺潜伏者。",["O"]="前往鳞翼台地，削减12只脊刺潜伏者。",["T"]="人口控制：脊刺潜伏者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200353]=nil end
pfDB["quests"]["enUS"][8200354]={["D"]="Travel to Bladespire Hold and cull 14 Bladespire Raptors.",["O"]="Travel to Bladespire Hold and cull 14 Bladespire Raptors.",["T"]="Population Control: Bladespire Raptor (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200354]=nil end
pfDB["quests"]["zhCN"][8200354]={["D"]="前往刀塔要塞，削减14只刀塔迅猛龙。",["O"]="前往刀塔要塞，削减14只刀塔迅猛龙。",["T"]="人口控制：刀塔迅猛龙（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200354]=nil end
pfDB["quests"]["enUS"][8200355]={["D"]="Travel to Vekhaar Stand and cull 30 Silkwing Larvas.",["O"]="Travel to Vekhaar Stand and cull 30 Silkwing Larvas.",["T"]="Population Control: Silkwing Larva (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200355]=nil end
pfDB["quests"]["zhCN"][8200355]={["D"]="前往维克哈营地，削减30只丝翼幼虫。",["O"]="前往维克哈营地，削减30只丝翼幼虫。",["T"]="人口控制：丝翼幼虫（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200355]=nil end
pfDB["quests"]["enUS"][8200356]={["D"]="Travel to Blade's Edge Mountains and cull 30 Thunderlord Dire Wolfs.",["O"]="Travel to Blade's Edge Mountains and cull 30 Thunderlord Dire Wolfs.",["T"]="Population Control: Thunderlord Dire Wolf (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200356]=nil end
pfDB["quests"]["zhCN"][8200356]={["D"]="前往刀锋山，削减30只雷神恐狼。",["O"]="前往刀锋山，削减30只雷神恐狼。",["T"]="人口控制：雷神恐狼（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200356]=nil end
pfDB["quests"]["enUS"][8200357]={["D"]="Travel to Jagged Ridge and cull 30 Scalewing Serpents.",["O"]="Travel to Jagged Ridge and cull 30 Scalewing Serpents.",["T"]="Population Control: Scalewing Serpent (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200357]=nil end
pfDB["quests"]["zhCN"][8200357]={["D"]="前往锯齿山脊，削减30只鳞翼蛇。",["O"]="前往锯齿山脊，削减30只鳞翼蛇。",["T"]="人口控制：鳞翼蛇（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200357]=nil end
pfDB["quests"]["enUS"][8200358]={["D"]="Travel to Razor Ridge and cull 15 Daggermaw Lashtails.",["O"]="Travel to Razor Ridge and cull 15 Daggermaw Lashtails.",["T"]="Population Control: Daggermaw Lashtail (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200358]=nil end
pfDB["quests"]["zhCN"][8200358]={["D"]="前往剃刀山脊，削减15只匕首喉鞭尾。",["O"]="前往剃刀山脊，削减15只匕首喉鞭尾。",["T"]="人口控制：匕首喉鞭尾（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200358]=nil end
pfDB["quests"]["enUS"][8200359]={["D"]="Travel to Eco-Dome Midrealm and cull 12 Barbscale Crocolisks.",["O"]="Travel to Eco-Dome Midrealm and cull 12 Barbscale Crocolisks.",["T"]="Population Control: Barbscale Crocolisk (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200359]=nil end
pfDB["quests"]["zhCN"][8200359]={["D"]="前往生态穹顶中间领域，削减12只钩鳞鳄鱼。",["O"]="前往生态穹顶中间领域，削减12只钩鳞鳄鱼。",["T"]="人口控制：钩鳞鳄鱼（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200359]=nil end
pfDB["quests"]["enUS"][8200360]={["D"]="Travel to The Stormspire and cull 30 Farahlon Lashers.",["O"]="Travel to The Stormspire and cull 30 Farahlon Lashers.",["T"]="Population Control: Farahlon Lasher (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200360]=nil end
pfDB["quests"]["zhCN"][8200360]={["D"]="前往风暴尖塔，削减30只法拉隆鞭笞者。",["O"]="前往风暴尖塔，削减30只法拉隆鞭笞者。",["T"]="人口控制：法拉隆鞭笞者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200360]=nil end
pfDB["quests"]["enUS"][8200361]={["D"]="Travel to The Stormspire and cull 30 Talbuk Sires.",["O"]="Travel to The Stormspire and cull 30 Talbuk Sires.",["T"]="Population Control: Talbuk Sire (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200361]=nil end
pfDB["quests"]["zhCN"][8200361]={["D"]="前往风暴尖塔，削减30只塔布羊种公。",["O"]="前往风暴尖塔，削减30只塔布羊种公。",["T"]="人口控制：塔布羊种公（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200361]=nil end
pfDB["quests"]["enUS"][8200362]={["D"]="Travel to The Deathforge and cull 8 Deathforge Imps.",["O"]="Travel to The Deathforge and cull 8 Deathforge Imps.",["T"]="Population Control: Deathforge Imp (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200362]=nil end
pfDB["quests"]["zhCN"][8200362]={["D"]="前往死亡熔炉，削减8只死亡熔炉小鬼。",["O"]="前往死亡熔炉，削减8只死亡熔炉小鬼。",["T"]="人口控制：死亡熔炉小鬼（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200362]=nil end
pfDB["quests"]["enUS"][8200363]={["D"]="Travel to Grishnath and cull 9 Grishnath Basilisks.",["O"]="Travel to Grishnath and cull 9 Grishnath Basilisks.",["T"]="Population Control: Grishnath Basilisk (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200363]=nil end
pfDB["quests"]["zhCN"][8200363]={["D"]="前往格里什纳，削减9只格里什纳蜥蜴。",["O"]="前往格里什纳，削减9只格里什纳蜥蜴。",["T"]="人口控制：格里什纳蜥蜴（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200363]=nil end
pfDB["quests"]["enUS"][8200364]={["D"]="Travel to Skald and cull 8 Scalded Basilisks.",["O"]="Travel to Skald and cull 8 Scalded Basilisks.",["T"]="Population Control: Scalded Basilisk (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200364]=nil end
pfDB["quests"]["zhCN"][8200364]={["D"]="前往斯卡尔德，削减8只灼伤蜥蜴。",["O"]="前往斯卡尔德，削减8只灼伤蜥蜴。",["T"]="人口控制：灼伤蜥蜴（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200364]=nil end
pfDB["quests"]["enUS"][8200365]={["D"]="Travel to Forge Base: Gehenna and cull 3 Ironspine Forgelords.",["O"]="Travel to Forge Base: Gehenna and cull 3 Ironspine Forgelords.",["T"]="Population Control: Ironspine Forgelord (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200365]=nil end
pfDB["quests"]["zhCN"][8200365]={["D"]="前往铸炉基地：盖赫纳，削减3名铁脊铸炉领主。",["O"]="前往铸炉基地：盖赫纳，削减3名铁脊铸炉领主。",["T"]="人口控制：铁脊铸炉领主（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200365]=nil end
pfDB["quests"]["enUS"][8200366]={["D"]="Travel to Socrethar's Seat and cull 12 Wrath Lords.",["O"]="Travel to Socrethar's Seat and cull 12 Wrath Lords.",["T"]="Population Control: Wrath Lord (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200366]=nil end
pfDB["quests"]["zhCN"][8200366]={["D"]="前往索克雷萨之座，削减12名愤怒领主。",["O"]="前往索克雷萨之座，削减12名愤怒领主。",["T"]="人口控制：愤怒领主（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200366]=nil end
pfDB["quests"]["enUS"][8200367]={["D"]="Travel to Socrethar's Seat and cull 3 Hatecryers.",["O"]="Travel to Socrethar's Seat and cull 3 Hatecryers.",["T"]="Population Control: Hatecryer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200367]=nil end
pfDB["quests"]["zhCN"][8200367]={["D"]="前往索克雷萨之座，削减3名仇恨哭嚎者。",["O"]="前往索克雷萨之座，削减3名仇恨哭嚎者。",["T"]="人口控制：仇恨哭嚎者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200367]=nil end
pfDB["quests"]["enUS"][8200368]={["D"]="Travel to Town Square and cull 10 Severed Defenders.",["O"]="Travel to Town Square and cull 10 Severed Defenders.",["T"]="Population Control: Severed Defender (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200368]=nil end
pfDB["quests"]["zhCN"][8200368]={["D"]="前往城镇广场，削减10名断裂防御者。",["O"]="前往城镇广场，削减10名断裂防御者。",["T"]="人口控制：断裂防御者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200368]=nil end
pfDB["quests"]["enUS"][8200369]={["D"]="Travel to Veil Ruuan and cull 5 Ruuan Weald Basilisks.",["O"]="Travel to Veil Ruuan and cull 5 Ruuan Weald Basilisks.",["T"]="Population Control: Ruuan Weald Basilisk (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200369]=nil end
pfDB["quests"]["zhCN"][8200369]={["D"]="前往维尔鲁安，削减5只鲁安林地蜥蜴。",["O"]="前往维尔鲁安，削减5只鲁安林地蜥蜴。",["T"]="人口控制：鲁安林地蜥蜴（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200369]=nil end
pfDB["quests"]["enUS"][8200370]={["D"]="Travel to Bladed Gulch and cull 3 Ridgespine Horrors.",["O"]="Travel to Bladed Gulch and cull 3 Ridgespine Horrors.",["T"]="Population Control: Ridgespine Horror (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200370]=nil end
pfDB["quests"]["zhCN"][8200370]={["D"]="前往刀刃峡谷，削减3只脊刺恐魔。",["O"]="前往刀刃峡谷，削减3只脊刺恐魔。",["T"]="人口控制：脊刺恐魔（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200370]=nil end
pfDB["quests"]["enUS"][8200371]={["D"]="Travel to Singing Ridge and cull 30 Lesser Nether Drakes.",["O"]="Travel to Singing Ridge and cull 30 Lesser Nether Drakes.",["T"]="Population Control: Lesser Nether Drake (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200371]=nil end
pfDB["quests"]["zhCN"][8200371]={["D"]="前往歌唱山脊，削减30只小型虚空龙。",["O"]="前往歌唱山脊，削减30只小型虚空龙。",["T"]="人口控制：小型虚空龙（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200371]=nil end
pfDB["quests"]["enUS"][8200372]={["D"]="Travel to Skald and cull 12 Scorch Imps.",["O"]="Travel to Skald and cull 12 Scorch Imps.",["T"]="Population Control: Scorch Imp (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200372]=nil end
pfDB["quests"]["zhCN"][8200372]={["D"]="前往斯卡尔德，削减12只灼烧小鬼。",["O"]="前往斯卡尔德，削减12只灼烧小鬼。",["T"]="人口控制：灼烧小鬼（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200372]=nil end
pfDB["quests"]["enUS"][8200373]={["D"]="Travel to The Living Grove and cull 30 Grovestalker Lynxs.",["O"]="Travel to The Living Grove and cull 30 Grovestalker Lynxs.",["T"]="Population Control: Grovestalker Lynx (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200373]=nil end
pfDB["quests"]["zhCN"][8200373]={["D"]="前往活林，削减30只林地潜伏山猫。",["O"]="前往活林，削减30只林地潜伏山猫。",["T"]="人口控制：林地潜伏山猫（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200373]=nil end
pfDB["quests"]["enUS"][8200374]={["D"]="Travel to Jagged Ridge and cull 30 Bladewing Bloodletters.",["O"]="Travel to Jagged Ridge and cull 30 Bladewing Bloodletters.",["T"]="Population Control: Bladewing Bloodletter (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200374]=nil end
pfDB["quests"]["zhCN"][8200374]={["D"]="前往锯齿山脊，削减30只刃翼放血者。",["O"]="前往锯齿山脊，削减30只刃翼放血者。",["T"]="人口控制：刃翼放血者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200374]=nil end
pfDB["quests"]["enUS"][8200375]={["D"]="Travel to Ruuan Weald and cull 10 Outraged Raven's Wood Saplings.",["O"]="Travel to Ruuan Weald and cull 10 Outraged Raven's Wood Saplings.",["T"]="Population Control: Outraged Raven's Wood Sapling (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200375]=nil end
pfDB["quests"]["zhCN"][8200375]={["D"]="前往鲁安林地，削减10只愤怒的鸦林树苗。",["O"]="前往鲁安林地，削减10只愤怒的鸦林树苗。",["T"]="人口控制：愤怒的鸦林树苗（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200375]=nil end
pfDB["quests"]["enUS"][8200376]={["D"]="Travel to Grishnath and cull 14 Dire Ravens.",["O"]="Travel to Grishnath and cull 14 Dire Ravens.",["T"]="Population Control: Dire Raven (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200376]=nil end
pfDB["quests"]["zhCN"][8200376]={["D"]="前往格里什纳，削减14只恐鸦。",["O"]="前往格里什纳，削减14只恐鸦。",["T"]="人口控制：恐鸦（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200376]=nil end
pfDB["quests"]["enUS"][8200377]={["D"]="Travel to The Fel Pits and cull 30 Enraged Earth Spirits.",["O"]="Travel to The Fel Pits and cull 30 Enraged Earth Spirits.",["T"]="Population Control: Enraged Earth Spirit (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200377]=nil end
pfDB["quests"]["zhCN"][8200377]={["D"]="前往邪能坑，削减30只愤怒的大地之灵。",["O"]="前往邪能坑，削减30只愤怒的大地之灵。",["T"]="人口控制：愤怒的大地之灵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200377]=nil end
pfDB["quests"]["enUS"][8200378]={["D"]="Travel to Ruins of Enkaat and cull 4 Disembodied Exarchs.",["O"]="Travel to Ruins of Enkaat and cull 4 Disembodied Exarchs.",["T"]="Population Control: Disembodied Exarch (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200378]=nil end
pfDB["quests"]["zhCN"][8200378]={["D"]="前往恩卡特废墟，削减4名脱体的执政官。",["O"]="前往恩卡特废墟，削减4名脱体的执政官。",["T"]="人口控制：脱体的执政官（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200378]=nil end
pfDB["quests"]["enUS"][8200379]={["D"]="Travel to Shadowmoon Valley and cull 15 Enraged Water Spirits.",["O"]="Travel to Shadowmoon Valley and cull 15 Enraged Water Spirits.",["T"]="Population Control: Enraged Water Spirit (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200379]=nil end
pfDB["quests"]["zhCN"][8200379]={["D"]="前往影月谷，削减15只愤怒的水之灵。",["O"]="前往影月谷，削减15只愤怒的水之灵。",["T"]="人口控制：愤怒的水之灵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200379]=nil end
pfDB["quests"]["enUS"][8200380]={["D"]="Travel to Shadowmoon Valley and cull 30 Enraged Air Spirits.",["O"]="Travel to Shadowmoon Valley and cull 30 Enraged Air Spirits.",["T"]="Population Control: Enraged Air Spirit (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200380]=nil end
pfDB["quests"]["zhCN"][8200380]={["D"]="前往影月谷，削减30只愤怒的空气之灵。",["O"]="前往影月谷，削减30只愤怒的空气之灵。",["T"]="人口控制：愤怒的空气之灵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200380]=nil end
pfDB["quests"]["enUS"][8200381]={["D"]="Travel to The Fel Pits and cull 30 Enraged Fire Spirits.",["O"]="Travel to The Fel Pits and cull 30 Enraged Fire Spirits.",["T"]="Population Control: Enraged Fire Spirit (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200381]=nil end
pfDB["quests"]["zhCN"][8200381]={["D"]="前往邪能坑，削减30只愤怒的火焰之灵。",["O"]="前往邪能坑，削减30只愤怒的火焰之灵。",["T"]="人口控制：愤怒的火焰之灵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200381]=nil end
pfDB["quests"]["enUS"][8200382]={["D"]="Travel to The Fel Pits and cull 3 Spawn of Uvuross.",["O"]="Travel to The Fel Pits and cull 3 Spawn of Uvuross.",["T"]="Population Control: Spawn of Uvuros (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200382]=nil end
pfDB["quests"]["zhCN"][8200382]={["D"]="前往邪能坑，削减3只乌沃罗斯的卵。",["O"]="前往邪能坑，削减3只乌沃罗斯的卵。",["T"]="人口控制：乌沃罗斯的卵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200382]=nil end
pfDB["quests"]["enUS"][8200383]={["D"]="Travel to Bladed Gulch and cull 8 Felsworn Scalewings.",["O"]="Travel to Bladed Gulch and cull 8 Felsworn Scalewings.",["T"]="Population Control: Felsworn Scalewing (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200383]=nil end
pfDB["quests"]["zhCN"][8200383]={["D"]="前往刀刃峡谷，削减8只魔誓鳞翼。",["O"]="前往刀刃峡谷，削减8只魔誓鳞翼。",["T"]="人口控制：魔誓鳞翼（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200383]=nil end
pfDB["quests"]["enUS"][8200384]={["D"]="Travel to Bladed Gulch and cull 30 Felsworn Daggermaws.",["O"]="Travel to Bladed Gulch and cull 30 Felsworn Daggermaws.",["T"]="Population Control: Felsworn Daggermaw (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200384]=nil end
pfDB["quests"]["zhCN"][8200384]={["D"]="前往刀刃峡谷，削减30只魔誓匕首喉。",["O"]="前往刀刃峡谷，削减30只魔誓匕首喉。",["T"]="人口控制：魔誓匕首喉（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200384]=nil end
pfDB["quests"]["enUS"][8200385]={["D"]="Travel to The Bone Wastes and cull 13 Deathtalon Spirits.",["O"]="Travel to The Bone Wastes and cull 13 Deathtalon Spirits.",["T"]="Population Control: Deathtalon Spirit (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200385]=nil end
pfDB["quests"]["zhCN"][8200385]={["D"]="前往白骨荒野，削减13只死爪之灵。",["O"]="前往白骨荒野，削减13只死爪之灵。",["T"]="人口控制：死爪之灵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200385]=nil end
pfDB["quests"]["enUS"][8200386]={["D"]="Travel to The Bone Wastes and cull 11 Screeching Spirits.",["O"]="Travel to The Bone Wastes and cull 11 Screeching Spirits.",["T"]="Population Control: Screeching Spirit (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200386]=nil end
pfDB["quests"]["zhCN"][8200386]={["D"]="前往白骨荒野，削减11只尖啸之灵。",["O"]="前往白骨荒野，削减11只尖啸之灵。",["T"]="人口控制：尖啸之灵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200386]=nil end
pfDB["quests"]["enUS"][8200387]={["D"]="Travel to Legion Hold and cull 15 Terrormasters.",["O"]="Travel to Legion Hold and cull 15 Terrormasters.",["T"]="Population Control: Terrormaster (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200387]=nil end
pfDB["quests"]["zhCN"][8200387]={["D"]="前往军团要塞，削减15名恐惧大师。",["O"]="前往军团要塞，削减15名恐惧大师。",["T"]="人口控制：恐惧大师（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200387]=nil end
pfDB["quests"]["enUS"][8200388]={["D"]="Travel to The Bone Wastes and cull 10 Spirit Ravens.",["O"]="Travel to The Bone Wastes and cull 10 Spirit Ravens.",["T"]="Population Control: Spirit Raven (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200388]=nil end
pfDB["quests"]["zhCN"][8200388]={["D"]="前往白骨荒野，削减10只灵魂鸦。",["O"]="前往白骨荒野，削减10只灵魂鸦。",["T"]="人口控制：灵魂鸦（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200388]=nil end
pfDB["quests"]["enUS"][8200389]={["D"]="Travel to Grishnath and cull 15 Raven's Wood Leafbeards.",["O"]="Travel to Grishnath and cull 15 Raven's Wood Leafbeards.",["T"]="Population Control: Raven's Wood Leafbeard (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200389]=nil end
pfDB["quests"]["zhCN"][8200389]={["D"]="前往格里什纳，削减15只鸦林叶须。",["O"]="前往格里什纳，削减15只鸦林叶须。",["T"]="人口控制：鸦林叶须（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200389]=nil end
pfDB["quests"]["enUS"][8200390]={["D"]="Travel to Illidari Point and cull 4 Illidari Shadowstalkers.",["O"]="Travel to Illidari Point and cull 4 Illidari Shadowstalkers.",["T"]="Population Control: Illidari Shadowstalker (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200390]=nil end
pfDB["quests"]["zhCN"][8200390]={["D"]="前往伊利达雷哨站，削减4名伊利达雷暗影追猎者。",["O"]="前往伊利达雷哨站，削减4名伊利达雷暗影追猎者。",["T"]="人口控制：伊利达雷暗影追猎者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200390]=nil end
pfDB["quests"]["enUS"][8200391]={["D"]="Travel to Sketh'lon Base Camp and cull 7 Dark Conclave Scorncrows.",["O"]="Travel to Sketh'lon Base Camp and cull 7 Dark Conclave Scorncrows.",["T"]="Population Control: Dark Conclave Scorncrow (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200391]=nil end
pfDB["quests"]["zhCN"][8200391]={["D"]="前往斯凯斯隆营地，削减7只黑暗议会蔑鸦。",["O"]="前往斯凯斯隆营地，削减7只黑暗议会蔑鸦。",["T"]="人口控制：黑暗议会蔑鸦（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200391]=nil end
pfDB["quests"]["enUS"][8200392]={["D"]="Travel to Sketh'lon Wreckage and cull 12 Dark Conclave Hawkeyes.",["O"]="Travel to Sketh'lon Wreckage and cull 12 Dark Conclave Hawkeyes.",["T"]="Population Control: Dark Conclave Hawkeye (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200392]=nil end
pfDB["quests"]["zhCN"][8200392]={["D"]="前往斯凯斯隆残骸，削减12只黑暗议会鹰眼。",["O"]="前往斯凯斯隆残骸，削减12只黑暗议会鹰眼。",["T"]="人口控制：黑暗议会鹰眼（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200392]=nil end
pfDB["quests"]["enUS"][8200393]={["D"]="Travel to Blackwing Coven and cull 9 Wyrmcult Blackwhelps.",["O"]="Travel to Blackwing Coven and cull 9 Wyrmcult Blackwhelps.",["T"]="Population Control: Wyrmcult Blackwhelp (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200393]=nil end
pfDB["quests"]["zhCN"][8200393]={["D"]="前往黑翼集会所，削减9只龙教黑雏龙。",["O"]="前往黑翼集会所，削减9只龙教黑雏龙。",["T"]="人口控制：龙教黑雏龙（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200393]=nil end
pfDB["quests"]["enUS"][8200394]={["D"]="Travel to Magma Fields and cull 30 Felfire Diemetradons.",["O"]="Travel to Magma Fields and cull 30 Felfire Diemetradons.",["T"]="Population Control: Felfire Diemetradon (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200394]=nil end
pfDB["quests"]["zhCN"][8200394]={["D"]="前往岩浆之地，削减30只魔火双帆龙。",["O"]="前往岩浆之地，削减30只魔火双帆龙。",["T"]="人口控制：魔火双帆龙（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200394]=nil end
pfDB["quests"]["enUS"][8200395]={["D"]="Travel to Sketh'lon Wreckage and cull 30 Skethyl Owls.",["O"]="Travel to Sketh'lon Wreckage and cull 30 Skethyl Owls.",["T"]="Population Control: Skethyl Owl (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200395]=nil end
pfDB["quests"]["zhCN"][8200395]={["D"]="前往斯凯斯隆残骸，削减30只斯凯提尔猫头鹰。",["O"]="前往斯凯斯隆残骸，削减30只斯凯提尔猫头鹰。",["T"]="人口控制：斯凯提尔猫头鹰（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200395]=nil end
pfDB["quests"]["enUS"][8200396]={["D"]="Travel to Ruins of Baa'ri and cull 30 Greater Felfire Diemetradons.",["O"]="Travel to Ruins of Baa'ri and cull 30 Greater Felfire Diemetradons.",["T"]="Population Control: Greater Felfire Diemetradon (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200396]=nil end
pfDB["quests"]["zhCN"][8200396]={["D"]="前往巴里废墟，削减30只大型魔火双帆龙。",["O"]="前往巴里废墟，削减30只大型魔火双帆龙。",["T"]="人口控制：大型魔火双帆龙（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200396]=nil end
pfDB["quests"]["enUS"][8200397]={["D"]="Travel to Death's Door and cull 6 Death's Watchs.",["O"]="Travel to Death's Door and cull 6 Death's Watchs.",["T"]="Population Control: Death's Watch (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200397]=nil end
pfDB["quests"]["zhCN"][8200397]={["D"]="前往死亡之门，削减6名死亡守望。",["O"]="前往死亡之门，削减6名死亡守望。",["T"]="人口控制：死亡守望（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200397]=nil end
pfDB["quests"]["enUS"][8200398]={["D"]="Travel to Death's Door and cull 30 Death's Mights.",["O"]="Travel to Death's Door and cull 30 Death's Mights.",["T"]="Population Control: Death's Might (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200398]=nil end
pfDB["quests"]["zhCN"][8200398]={["D"]="前往死亡之门，削减30名死亡之力。",["O"]="前往死亡之门，削减30名死亡之力。",["T"]="人口控制：死亡之力（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200398]=nil end
pfDB["quests"]["enUS"][8200399]={["D"]="Travel to Warden's Cage and cull 7 Illidari Jailors.",["O"]="Travel to Warden's Cage and cull 7 Illidari Jailors.",["T"]="Population Control: Illidari Jailor (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200399]=nil end
pfDB["quests"]["zhCN"][8200399]={["D"]="前往守望者牢笼，削减7名伊利达雷狱卒。",["O"]="前往守望者牢笼，削减7名伊利达雷狱卒。",["T"]="人口控制：伊利达雷狱卒（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200399]=nil end
pfDB["quests"]["enUS"][8200400]={["D"]="Travel to Tomb of Lights and cull 8 Vengeful Draeneis.",["O"]="Travel to Tomb of Lights and cull 8 Vengeful Draeneis.",["T"]="Population Control: Vengeful Draenei (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200400]=nil end
pfDB["quests"]["zhCN"][8200400]={["D"]="前往光明之墓，削减8名复仇的德莱尼。",["O"]="前往光明之墓，削减8名复仇的德莱尼。",["T"]="人口控制：复仇的德莱尼（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200400]=nil end
pfDB["quests"]["enUS"][8200401]={["D"]="Travel to Lower Veil Shil'ak and cull 30 Time-Lost Skettis Reavers.",["O"]="Travel to Lower Veil Shil'ak and cull 30 Time-Lost Skettis Reavers.",["T"]="Population Control: Time-Lost Skettis Reaver (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200401]=nil end
pfDB["quests"]["zhCN"][8200401]={["D"]="前往下沙拉斯面纱，削减30名时空迷失的斯克提斯掠夺者。",["O"]="前往下沙拉斯面纱，削减30名时空迷失的斯克提斯掠夺者。",["T"]="人口控制：时空迷失的斯克提斯掠夺者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200401]=nil end
pfDB["quests"]["enUS"][8200402]={["D"]="Travel to Illidari Point and cull 6 Illidari Satyrs.",["O"]="Travel to Illidari Point and cull 6 Illidari Satyrs.",["T"]="Population Control: Illidari Satyr (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200402]=nil end
pfDB["quests"]["zhCN"][8200402]={["D"]="前往伊利达雷哨站，削减6名伊利达雷萨特。",["O"]="前往伊利达雷哨站，削减6名伊利达雷萨特。",["T"]="人口控制：伊利达雷萨特（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200402]=nil end
pfDB["quests"]["enUS"][8200403]={["D"]="Travel to Dragonmaw Fortress and cull 7 Enslaved Netherwing Whelps.",["O"]="Travel to Dragonmaw Fortress and cull 7 Enslaved Netherwing Whelps.",["T"]="Population Control: Enslaved Netherwing Whelp (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200403]=nil end
pfDB["quests"]["zhCN"][8200403]={["D"]="前往龙喉要塞，削减7只被奴役的灵翼雏龙。",["O"]="前往龙喉要塞，削减7只被奴役的灵翼雏龙。",["T"]="人口控制：被奴役的灵翼雏龙（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200403]=nil end
pfDB["quests"]["enUS"][8200404]={["D"]="Travel to Dragonmaw Fortress and cull 15 Enslaved Netherwing Drakes.",["O"]="Travel to Dragonmaw Fortress and cull 15 Enslaved Netherwing Drakes.",["T"]="Population Control: Enslaved Netherwing Drake (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200404]=nil end
pfDB["quests"]["zhCN"][8200404]={["D"]="前往龙喉要塞，削减15只被奴役的灵翼龙。",["O"]="前往龙喉要塞，削减15只被奴役的灵翼龙。",["T"]="人口控制：被奴役的灵翼龙（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200404]=nil end
pfDB["quests"]["enUS"][8200405]={["D"]="Travel to Skettis and cull 30 Blackwind Sabercats.",["O"]="Travel to Skettis and cull 30 Blackwind Sabercats.",["T"]="Population Control: Blackwind Sabercat (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200405]=nil end
pfDB["quests"]["zhCN"][8200405]={["D"]="前往斯克提斯，削减30只黑风刃豹。",["O"]="前往斯克提斯，削减30只黑风刃豹。",["T"]="人口控制：黑风刃豹（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200405]=nil end
pfDB["quests"]["enUS"][8200406]={["D"]="Travel to Skethyl Mountains and cull 30 Skettis Surgers.",["O"]="Travel to Skethyl Mountains and cull 30 Skettis Surgers.",["T"]="Population Control: Skettis Surger (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200406]=nil end
pfDB["quests"]["zhCN"][8200406]={["D"]="前往斯凯提尔山，削减30只斯克提斯涌动者。",["O"]="前往斯凯提尔山，削减30只斯克提斯涌动者。",["T"]="人口控制：斯克提斯涌动者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200406]=nil end
pfDB["quests"]["enUS"][8200407]={["D"]="Travel to Lower Veil Shil'ak and cull 14 Time-Lost Skettis Worshippers.",["O"]="Travel to Lower Veil Shil'ak and cull 14 Time-Lost Skettis Worshippers.",["T"]="Population Control: Time-Lost Skettis Worshipper (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200407]=nil end
pfDB["quests"]["zhCN"][8200407]={["D"]="前往下沙拉斯面纱，削减14名时空迷失的斯克提斯崇拜者。",["O"]="前往下沙拉斯面纱，削减14名时空迷失的斯克提斯崇拜者。",["T"]="人口控制：时空迷失的斯克提斯崇拜者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200407]=nil end
pfDB["quests"]["enUS"][8200408]={["D"]="Travel to Altar of Sha'tar and cull 4 Ghostrider of Karabors.",["O"]="Travel to Altar of Sha'tar and cull 4 Ghostrider of Karabors.",["T"]="Population Control: Ghostrider of Karabor (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200408]=nil end
pfDB["quests"]["zhCN"][8200408]={["D"]="前往沙塔尔祭坛，削减4名卡拉波幽灵骑士。",["O"]="前往沙塔尔祭坛，削减4名卡拉波幽灵骑士。",["T"]="人口控制：卡拉波幽灵骑士（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200408]=nil end
pfDB["quests"]["enUS"][8200409]={["D"]="Travel to Veil Harr'ik and cull 30 Time-Lost Skettis High Priests.",["O"]="Travel to Veil Harr'ik and cull 30 Time-Lost Skettis High Priests.",["T"]="Population Control: Time-Lost Skettis High Priest (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200409]=nil end
pfDB["quests"]["zhCN"][8200409]={["D"]="前往哈尔里克面纱，削减30名时空迷失的斯克提斯高阶祭司。",["O"]="前往哈尔里克面纱，削减30名时空迷失的斯克提斯高阶祭司。",["T"]="人口控制：时空迷失的斯克提斯高阶祭司（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200409]=nil end
pfDB["quests"]["enUS"][8200410]={["D"]="Travel to Shadowmoon Village and cull 30 Shadowmoon Zealots.",["O"]="Travel to Shadowmoon Village and cull 30 Shadowmoon Zealots.",["T"]="Population Control: Shadowmoon Zealot (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200410]=nil end
pfDB["quests"]["zhCN"][8200410]={["D"]="前往影月村，削减30名影月狂信徒。",["O"]="前往影月村，削减30名影月狂信徒。",["T"]="人口控制：影月狂信徒（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200410]=nil end
pfDB["quests"]["enUS"][8200411]={["D"]="Travel to Wildhammer Stronghold and cull 30 Shadowmoon Harbingers.",["O"]="Travel to Wildhammer Stronghold and cull 30 Shadowmoon Harbingers.",["T"]="Population Control: Shadowmoon Harbinger (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200411]=nil end
pfDB["quests"]["zhCN"][8200411]={["D"]="前往蛮锤要塞，削减30名影月先驱。",["O"]="前往蛮锤要塞，削减30名影月先驱。",["T"]="人口控制：影月先驱（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200411]=nil end
pfDB["quests"]["enUS"][8200412]={["D"]="Travel to Ruins of Baa'ri and cull 8 Elekk Demolishers.",["O"]="Travel to Ruins of Baa'ri and cull 8 Elekk Demolishers.",["T"]="Population Control: Elekk Demolisher (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200412]=nil end
pfDB["quests"]["zhCN"][8200412]={["D"]="前往巴里废墟，削减8只雷象摧毁者。",["O"]="前往巴里废墟，削减8只雷象摧毁者。",["T"]="人口控制：雷象摧毁者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200412]=nil end
pfDB["quests"]["enUS"][8200413]={["D"]="Travel to Dreadmaul Rock and cull 30 Skettis Kaliris.",["O"]="Travel to Dreadmaul Rock and cull 30 Skettis Kaliris.",["T"]="Population Control: Skettis Kaliri (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200413]=nil end
pfDB["quests"]["zhCN"][8200413]={["D"]="前往恐槌岩，削减30只斯克提斯卡利里。",["O"]="前往恐槌岩，削减30只斯克提斯卡利里。",["T"]="人口控制：斯克提斯卡利里（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200413]=nil end
pfDB["quests"]["enUS"][8200414]={["D"]="Travel to Ruins of Baa'ri and cull 6 Illidari Overseers.",["O"]="Travel to Ruins of Baa'ri and cull 6 Illidari Overseers.",["T"]="Population Control: Illidari Overseer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200414]=nil end
pfDB["quests"]["zhCN"][8200414]={["D"]="前往巴里废墟，削减6名伊利达雷监工。",["O"]="前往巴里废墟，削减6名伊利达雷监工。",["T"]="人口控制：伊利达雷监工（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200414]=nil end
pfDB["quests"]["enUS"][8200415]={["D"]="Travel to Shadowmoon Valley and cull 30 Cleric of Karabors.",["O"]="Travel to Shadowmoon Valley and cull 30 Cleric of Karabors.",["T"]="Population Control: Cleric of Karabor (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200415]=nil end
pfDB["quests"]["zhCN"][8200415]={["D"]="前往影月谷，削减30名卡拉波牧师。",["O"]="前往影月谷，削减30名卡拉波牧师。",["T"]="人口控制：卡拉波牧师（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200415]=nil end
pfDB["quests"]["enUS"][8200416]={["D"]="Travel to Terokkar Forest and cull 30 Ironspine Chompers.",["O"]="Travel to Terokkar Forest and cull 30 Ironspine Chompers.",["T"]="Population Control: Ironspine Chomper (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200416]=nil end
pfDB["quests"]["zhCN"][8200416]={["D"]="前往泰罗卡森林，削减30只铁脊咀嚼者。",["O"]="前往泰罗卡森林，削减30只铁脊咀嚼者。",["T"]="人口控制：铁脊咀嚼者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200416]=nil end
pfDB["quests"]["enUS"][8200417]={["D"]="Travel to Mok'Nathal Village and cull 30 Mature Silkwings.",["O"]="Travel to Mok'Nathal Village and cull 30 Mature Silkwings.",["T"]="Population Control: Mature Silkwing (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200417]=nil end
pfDB["quests"]["zhCN"][8200417]={["D"]="前往莫克纳萨村，削减30只成熟丝翼虫。",["O"]="前往莫克纳萨村，削减30只成熟丝翼虫。",["T"]="人口控制：成熟丝翼虫（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200417]=nil end
pfDB["quests"]["enUS"][8200418]={["D"]="Travel to Terokkar Forest and cull 30 Ironspine Petrifiers.",["O"]="Travel to Terokkar Forest and cull 30 Ironspine Petrifiers.",["T"]="Population Control: Ironspine Petrifier (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200418]=nil end
pfDB["quests"]["zhCN"][8200418]={["D"]="前往泰罗卡森林，削减30只铁脊石化者。",["O"]="前往泰罗卡森林，削减30只铁脊石化者。",["T"]="人口控制：铁脊石化者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200418]=nil end
pfDB["quests"]["enUS"][8200419]={["D"]="Travel to Shadowmoon Valley and cull 8 Scorchshell Pincers.",["O"]="Travel to Shadowmoon Valley and cull 8 Scorchshell Pincers.",["T"]="Population Control: Scorchshell Pincer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200419]=nil end
pfDB["quests"]["zhCN"][8200419]={["D"]="前往影月谷，削减8只焦壳钳虫。",["O"]="前往影月谷，削减8只焦壳钳虫。",["T"]="人口控制：焦壳钳虫（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200419]=nil end
pfDB["quests"]["enUS"][8200420]={["D"]="Travel to Shadowmoon Valley and cull 30 Felboars.",["O"]="Travel to Shadowmoon Valley and cull 30 Felboars.",["T"]="Population Control: Felboar (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200420]=nil end
pfDB["quests"]["zhCN"][8200420]={["D"]="前往影月谷，削减30只魔猪。",["O"]="前往影月谷，削减30只魔猪。",["T"]="人口控制：魔猪（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200420]=nil end
pfDB["quests"]["enUS"][8200421]={["D"]="Travel to Shadowmoon Valley and cull 5 Vilewing Chimaeras.",["O"]="Travel to Shadowmoon Valley and cull 5 Vilewing Chimaeras.",["T"]="Population Control: Vilewing Chimaera (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200421]=nil end
pfDB["quests"]["zhCN"][8200421]={["D"]="前往影月谷，削减5只邪翼奇美拉。",["O"]="前往影月谷，削减5只邪翼奇美拉。",["T"]="人口控制：邪翼奇美拉（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200421]=nil end
pfDB["quests"]["enUS"][8200422]={["D"]="Travel to Shadowmoon Valley and cull 30 Netherskates.",["O"]="Travel to Shadowmoon Valley and cull 30 Netherskates.",["T"]="Population Control: Netherskate (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200422]=nil end
pfDB["quests"]["zhCN"][8200422]={["D"]="前往影月谷，削减30只虚空鳐。",["O"]="前往影月谷，削减30只虚空鳐。",["T"]="人口控制：虚空鳐（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200422]=nil end
pfDB["quests"]["enUS"][8200423]={["D"]="Travel to Forge Base: Oblivion and cull 30 Terrorguard Protectors.",["O"]="Travel to Forge Base: Oblivion and cull 30 Terrorguard Protectors.",["T"]="Population Control: Terrorguard Protector (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200423]=nil end
pfDB["quests"]["zhCN"][8200423]={["D"]="前往铸炉基地：湮灭，削减30名恐怖卫士保护者。",["O"]="前往铸炉基地：湮灭，削减30名恐怖卫士保护者。",["T"]="人口控制：恐怖卫士保护者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200423]=nil end
pfDB["quests"]["enUS"][8200424]={["D"]="Travel to Blades' Run and cull 30 Cavern Crawlers.",["O"]="Travel to Blades' Run and cull 30 Cavern Crawlers.",["T"]="Population Control: Cavern Crawler (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200424]=nil end
pfDB["quests"]["zhCN"][8200424]={["D"]="前往刀刃小径，削减30只洞穴爬行者。",["O"]="前往刀刃小径，削减30只洞穴爬行者。",["T"]="人口控制：洞穴爬行者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200424]=nil end
pfDB["quests"]["enUS"][8200425]={["D"]="Travel to Derelict Caravan and cull 12 Vengeful Husks.",["O"]="Travel to Derelict Caravan and cull 12 Vengeful Husks.",["T"]="Population Control: Vengeful Husk (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200425]=nil end
pfDB["quests"]["zhCN"][8200425]={["D"]="前往废弃商队，削减12只复仇外壳。",["O"]="前往废弃商队，削减12只复仇外壳。",["T"]="人口控制：复仇外壳（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200425]=nil end
pfDB["quests"]["enUS"][8200426]={["D"]="Travel to Bloodmaul Ravine and cull 9 Daggermaw Blackhides.",["O"]="Travel to Bloodmaul Ravine and cull 9 Daggermaw Blackhides.",["T"]="Population Control: Daggermaw Blackhide (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200426]=nil end
pfDB["quests"]["zhCN"][8200426]={["D"]="前往血槌峡谷，削减9只匕首喉黑皮。",["O"]="前往血槌峡谷，削减9只匕首喉黑皮。",["T"]="人口控制：匕首喉黑皮（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200426]=nil end
pfDB["quests"]["enUS"][8200427]={["D"]="Travel to The Bone Wastes and cull 30 Infested Root-Walkers.",["O"]="Travel to The Bone Wastes and cull 30 Infested Root-Walkers.",["T"]="Population Control: Infested Root-Walker (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200427]=nil end
pfDB["quests"]["zhCN"][8200427]={["D"]="前往白骨荒野，削减30只被感染的根行者。",["O"]="前往白骨荒野，削减30只被感染的根行者。",["T"]="人口控制：被感染的根行者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200427]=nil end
pfDB["quests"]["enUS"][8200428]={["D"]="Travel to Death's Door and cull 30 Scorpid Bonecrawlers.",["O"]="Travel to Death's Door and cull 30 Scorpid Bonecrawlers.",["T"]="Population Control: Scorpid Bonecrawler (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200428]=nil end
pfDB["quests"]["zhCN"][8200428]={["D"]="前往死亡之门，削减30只蝎子骨爬行者。",["O"]="前往死亡之门，削减30只蝎子骨爬行者。",["T"]="人口控制：蝎子骨爬行者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200428]=nil end
pfDB["quests"]["enUS"][8200429]={["D"]="Travel to The Bone Wastes and cull 10 Decrepit Clefthoofs.",["O"]="Travel to The Bone Wastes and cull 10 Decrepit Clefthoofs.",["T"]="Population Control: Decrepit Clefthoof (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200429]=nil end
pfDB["quests"]["zhCN"][8200429]={["D"]="前往白骨荒野，削减10只衰老裂蹄牛。",["O"]="前往白骨荒野，削减10只衰老裂蹄牛。",["T"]="人口控制：衰老裂蹄牛（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200429]=nil end
pfDB["quests"]["enUS"][8200430]={["D"]="Travel to Razor Ridge and cull 30 Rip-Blade Ravagers.",["O"]="Travel to Razor Ridge and cull 30 Rip-Blade Ravagers.",["T"]="Population Control: Rip-Blade Ravager (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200430]=nil end
pfDB["quests"]["zhCN"][8200430]={["D"]="前往剃刀山脊，削减30只裂刃掠夺者。",["O"]="前往剃刀山脊，削减30只裂刃掠夺者。",["T"]="人口控制：裂刃掠夺者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200430]=nil end
pfDB["quests"]["enUS"][8200431]={["D"]="Travel to Vortex Pinnacle and cull 30 Shard-Hide Boars.",["O"]="Travel to Vortex Pinnacle and cull 30 Shard-Hide Boars.",["T"]="Population Control: Shard-Hide Boar (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200431]=nil end
pfDB["quests"]["zhCN"][8200431]={["D"]="前往旋涡尖塔，削减30只碎片皮野猪。",["O"]="前往旋涡尖塔，削减30只碎片皮野猪。",["T"]="人口控制：碎片皮野猪（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200431]=nil end
pfDB["quests"]["enUS"][8200432]={["D"]="Travel to Crystal Spine and cull 30 Aether Rays.",["O"]="Travel to Crystal Spine and cull 30 Aether Rays.",["T"]="Population Control: Aether Ray (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200432]=nil end
pfDB["quests"]["zhCN"][8200432]={["D"]="前往水晶山脊，削减30只以太鳐。",["O"]="前往水晶山脊，削减30只以太鳐。",["T"]="人口控制：以太鳐（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200432]=nil end
pfDB["quests"]["enUS"][8200433]={["D"]="Travel to Forge Camp: Wrath and cull 4 Wrath Speakers.",["O"]="Travel to Forge Camp: Wrath and cull 4 Wrath Speakers.",["T"]="Population Control: Wrath Speaker (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200433]=nil end
pfDB["quests"]["zhCN"][8200433]={["D"]="前往铸炉营地：狂怒，削减4名愤怒代言者。",["O"]="前往铸炉营地：狂怒，削减4名愤怒代言者。",["T"]="人口控制：愤怒代言者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200433]=nil end
pfDB["quests"]["enUS"][8200434]={["D"]="Travel to Forge Camp: Terror and cull 30 Fear Fiends.",["O"]="Travel to Forge Camp: Terror and cull 30 Fear Fiends.",["T"]="Population Control: Fear Fiend (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200434]=nil end
pfDB["quests"]["zhCN"][8200434]={["D"]="前往铸炉营地：恐惧，削减30只恐惧恶魔。",["O"]="前往铸炉营地：恐惧，削减30只恐惧恶魔。",["T"]="人口控制：恐惧恶魔（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200434]=nil end
pfDB["quests"]["enUS"][8200435]={["D"]="Travel to Bash'ir Landing and cull 13 Unbound Ethereals.",["O"]="Travel to Bash'ir Landing and cull 13 Unbound Ethereals.",["T"]="Population Control: Unbound Ethereal (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200435]=nil end
pfDB["quests"]["zhCN"][8200435]={["D"]="前往巴什伊尔登陆点，削减13名无拘虚灵。",["O"]="前往巴什伊尔登陆点，削减13名无拘虚灵。",["T"]="人口控制：无拘虚灵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200435]=nil end
pfDB["quests"]["enUS"][8200437]={["D"]="Travel to Shadowmoon Valley and cull 30 Shadowwing Owls.",["O"]="Travel to Shadowmoon Valley and cull 30 Shadowwing Owls.",["T"]="Population Control: Shadowwing Owl (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200437]=nil end
pfDB["quests"]["zhCN"][8200437]={["D"]="前往影月谷，削减30只暗翼猫头鹰。",["O"]="前往影月谷，削减30只暗翼猫头鹰。",["T"]="人口控制：暗翼猫头鹰（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200437]=nil end
pfDB["quests"]["enUS"][8200438]={["D"]="Travel to Forge Camp: Wrath and cull 11 Furnace Guards.",["O"]="Travel to Forge Camp: Wrath and cull 11 Furnace Guards.",["T"]="Population Control: Furnace Guard (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200438]=nil end
pfDB["quests"]["zhCN"][8200438]={["D"]="前往铸炉营地：狂怒，削减11名熔炉守卫。",["O"]="前往铸炉营地：狂怒，削减11名熔炉守卫。",["T"]="人口控制：熔炉守卫（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200438]=nil end
pfDB["quests"]["enUS"][8200439]={["D"]="Travel to Forge Camp: Terror and cull 8 Vile Fire-Souls.",["O"]="Travel to Forge Camp: Terror and cull 8 Vile Fire-Souls.",["T"]="Population Control: Vile Fire-Soul (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200439]=nil end
pfDB["quests"]["zhCN"][8200439]={["D"]="前往铸炉营地：恐惧，削减8只邪恶火魂。",["O"]="前往铸炉营地：恐惧，削减8只邪恶火魂。",["T"]="人口控制：邪恶火魂（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200439]=nil end
pfDB["quests"]["enUS"][8200440]={["D"]="Travel to The Bone Wastes and cull 6 Rotting Forest-Ragers.",["O"]="Travel to The Bone Wastes and cull 6 Rotting Forest-Ragers.",["T"]="Population Control: Rotting Forest-Rager (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200440]=nil end
pfDB["quests"]["zhCN"][8200440]={["D"]="前往白骨荒野，削减6只腐烂森林狂怒者。",["O"]="前往白骨荒野，削减6只腐烂森林狂怒者。",["T"]="人口控制：腐烂森林狂怒者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200440]=nil end
pfDB["quests"]["enUS"][8200441]={["D"]="Travel to Elemental Plateau and cull 15 Crashing Wave-Spirits.",["O"]="Travel to Elemental Plateau and cull 15 Crashing Wave-Spirits.",["T"]="Population Control: Crashing Wave-Spirit (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200441]=nil end
pfDB["quests"]["zhCN"][8200441]={["D"]="前往元素高原，削减15只冲击波之灵。",["O"]="前往元素高原，削减15只冲击波之灵。",["T"]="人口控制：冲击波之灵（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200441]=nil end
pfDB["quests"]["enUS"][8200442]={["D"]="Travel to Elemental Plateau and cull 14 Storming Wind-Rippers.",["O"]="Travel to Elemental Plateau and cull 14 Storming Wind-Rippers.",["T"]="Population Control: Storming Wind-Ripper (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200442]=nil end
pfDB["quests"]["zhCN"][8200442]={["D"]="前往元素高原，削减14只风暴风裂者。",["O"]="前往元素高原，削减14只风暴风裂者。",["T"]="人口控制：风暴风裂者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200442]=nil end
pfDB["quests"]["enUS"][8200443]={["D"]="Travel to Elemental Plateau and cull 30 Raging Fire-Souls.",["O"]="Travel to Elemental Plateau and cull 30 Raging Fire-Souls.",["T"]="Population Control: Raging Fire-Soul (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200443]=nil end
pfDB["quests"]["zhCN"][8200443]={["D"]="前往元素高原，削减30只狂怒火魂。",["O"]="前往元素高原，削减30只狂怒火魂。",["T"]="人口控制：狂怒火魂（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200443]=nil end
pfDB["quests"]["enUS"][8200444]={["D"]="Travel to Elemental Plateau and cull 10 Rumbling Earth-Hearts.",["O"]="Travel to Elemental Plateau and cull 10 Rumbling Earth-Hearts.",["T"]="Population Control: Rumbling Earth-Heart (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200444]=nil end
pfDB["quests"]["zhCN"][8200444]={["D"]="前往元素高原，削减10只轰鸣大地之心。",["O"]="前往元素高原，削减10只轰鸣大地之心。",["T"]="人口控制：轰鸣大地之心（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200444]=nil end
pfDB["quests"]["enUS"][8200445]={["D"]="Travel to Throne of Kil'jaeden and cull 30 Incandescent Fel Sparks.",["O"]="Travel to Throne of Kil'jaeden and cull 30 Incandescent Fel Sparks.",["T"]="Population Control: Incandescent Fel Spark (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200445]=nil end
pfDB["quests"]["zhCN"][8200445]={["D"]="前往基尔加丹王座，削减30只炽热邪能火花。",["O"]="前往基尔加丹王座，削减30只炽热邪能火花。",["T"]="人口控制：炽热邪能火花（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200445]=nil end
pfDB["quests"]["enUS"][8200446]={["D"]="Travel to The Twilight Ridge and cull 5 Deathshadow Hounds.",["O"]="Travel to The Twilight Ridge and cull 5 Deathshadow Hounds.",["T"]="Population Control: Deathshadow Hound (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200446]=nil end
pfDB["quests"]["zhCN"][8200446]={["D"]="前往暮光岭，削减5只死亡暗影猎犬。",["O"]="前往暮光岭，削减5只死亡暗影猎犬。",["T"]="人口控制：死亡暗影猎犬（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200446]=nil end
pfDB["quests"]["enUS"][8200447]={["D"]="Travel to Sorrow Wing Point and cull 10 Lost Torranches.",["O"]="Travel to Sorrow Wing Point and cull 10 Lost Torranches.",["T"]="Population Control: Lost Torranche (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200447]=nil end
pfDB["quests"]["zhCN"][8200447]={["D"]="前往悲伤之翼角，削减10只迷失托兰切。",["O"]="前往悲伤之翼角，削减10只迷失托兰切。",["T"]="人口控制：迷失托兰切（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200447]=nil end
pfDB["quests"]["enUS"][8200448]={["D"]="Travel to Shadowmoon Valley and cull 6 Shadowhoof Summoners.",["O"]="Travel to Shadowmoon Valley and cull 6 Shadowhoof Summoners.",["T"]="Population Control: Shadowhoof Summoner (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200448]=nil end
pfDB["quests"]["zhCN"][8200448]={["D"]="前往影月谷，削减6名暗蹄召唤者。",["O"]="前往影月谷，削减6名暗蹄召唤者。",["T"]="人口控制：暗蹄召唤者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200448]=nil end
pfDB["quests"]["enUS"][8200449]={["D"]="Travel to Skyguard Outpost and cull 7 Aether Rays.",["O"]="Travel to Skyguard Outpost and cull 7 Aether Rays.",["T"]="Population Control: Aether Ray (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200449]=nil end
pfDB["quests"]["zhCN"][8200449]={["D"]="前往天空卫队哨站，削减7只以太鳐。",["O"]="前往天空卫队哨站，削减7只以太鳐。",["T"]="人口控制：以太鳐（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200449]=nil end
pfDB["quests"]["enUS"][8200450]={["D"]="Travel to Shadowmoon Valley and cull 30 Shadow Serpents.",["O"]="Travel to Shadowmoon Valley and cull 30 Shadow Serpents.",["T"]="Population Control: Shadow Serpent (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200450]=nil end
pfDB["quests"]["zhCN"][8200450]={["D"]="前往影月谷，削减30只暗影蛇。",["O"]="前往影月谷，削减30只暗影蛇。",["T"]="人口控制：暗影蛇（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200450]=nil end
pfDB["quests"]["enUS"][8200451]={["D"]="Travel to The Twilight Ridge and cull 30 Twilight Serpents.",["O"]="Travel to The Twilight Ridge and cull 30 Twilight Serpents.",["T"]="Population Control: Twilight Serpent (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200451]=nil end
pfDB["quests"]["zhCN"][8200451]={["D"]="前往暮光岭，削减30只暮光蛇。",["O"]="前往暮光岭，削减30只暮光蛇。",["T"]="人口控制：暮光蛇（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200451]=nil end
pfDB["quests"]["enUS"][8200452]={["D"]="Travel to Blackwind Lake and cull 30 Monstrous Kaliris.",["O"]="Travel to Blackwind Lake and cull 30 Monstrous Kaliris.",["T"]="Population Control: Monstrous Kaliri (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200452]=nil end
pfDB["quests"]["zhCN"][8200452]={["D"]="前往黑风湖，削减30只巨大卡利鸟。",["O"]="前往黑风湖，削减30只巨大卡利鸟。",["T"]="人口控制：巨大卡利鸟（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200452]=nil end
pfDB["quests"]["enUS"][8200453]={["D"]="Travel to Netherwing Mines and cull 30 Nethermine Flayers.",["O"]="Travel to Netherwing Mines and cull 30 Nethermine Flayers.",["T"]="Population Control: Nethermine Flayer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200453]=nil end
pfDB["quests"]["zhCN"][8200453]={["D"]="前往灵翼矿洞，削减30只虚空矿剥皮者。",["O"]="前往灵翼矿洞，削减30只虚空矿剥皮者。",["T"]="人口控制：虚空矿剥皮者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200453]=nil end
pfDB["quests"]["enUS"][8200455]={["D"]="Travel to Skettis and cull 11 Blackwind Warp Chasers.",["O"]="Travel to Skettis and cull 11 Blackwind Warp Chasers.",["T"]="Population Control: Blackwind Warp Chaser (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200455]=nil end
pfDB["quests"]["zhCN"][8200455]={["D"]="前往斯克提斯，削减11只黑风迁跃追逐者。",["O"]="前往斯克提斯，削减11只黑风迁跃追逐者。",["T"]="人口控制：黑风迁跃追逐者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200455]=nil end
pfDB["quests"]["enUS"][8200456]={["D"]="Travel to Netherwing Ledge and cull 30 Overmine Flayers.",["O"]="Travel to Netherwing Ledge and cull 30 Overmine Flayers.",["T"]="Population Control: Overmine Flayer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200456]=nil end
pfDB["quests"]["zhCN"][8200456]={["D"]="前往灵翼浮岛，削减30只过度矿剥皮者。",["O"]="前往灵翼浮岛，削减30只过度矿剥皮者。",["T"]="人口控制：过度矿剥皮者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200456]=nil end
pfDB["quests"]["enUS"][8200457]={["D"]="Travel to Netherwing Mines and cull 30 Nethermine Ravagers.",["O"]="Travel to Netherwing Mines and cull 30 Nethermine Ravagers.",["T"]="Population Control: Nethermine Ravager (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200457]=nil end
pfDB["quests"]["zhCN"][8200457]={["D"]="前往灵翼矿洞，削减30只虚空矿掠夺者。",["O"]="前往灵翼矿洞，削减30只虚空矿掠夺者。",["T"]="人口控制：虚空矿掠夺者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200457]=nil end
pfDB["quests"]["enUS"][8200458]={["D"]="Travel to Vortex Pinnacle and cull 30 Gan'arg Analyzers.",["O"]="Travel to Vortex Pinnacle and cull 30 Gan'arg Analyzers.",["T"]="Population Control: Gan'arg Analyzer (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200458]=nil end
pfDB["quests"]["zhCN"][8200458]={["D"]="前往旋涡尖塔，削减30名甘纳尔分析者。",["O"]="前往旋涡尖塔，削减30名甘纳尔分析者。",["T"]="人口控制：甘纳尔分析者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200458]=nil end
pfDB["quests"]["enUS"][8200460]={["D"]="Travel to Throne of Kil'jaeden and cull 15 Wrath Heralds.",["O"]="Travel to Throne of Kil'jaeden and cull 15 Wrath Heralds.",["T"]="Population Control: Wrath Herald (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200460]=nil end
pfDB["quests"]["zhCN"][8200460]={["D"]="前往基尔加丹王座，削减15名愤怒先驱。",["O"]="前往基尔加丹王座，削减15名愤怒先驱。",["T"]="人口控制：愤怒先驱（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200460]=nil end
pfDB["quests"]["enUS"][8200461]={["D"]="Travel to Razorthorn Rise and cull 30 Razorthorn Ravagers.",["O"]="Travel to Razorthorn Rise and cull 30 Razorthorn Ravagers.",["T"]="Population Control: Razorthorn Ravager (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200461]=nil end
pfDB["quests"]["zhCN"][8200461]={["D"]="前往剃刀荆棘高地，削减30只剃刀荆棘掠夺者。",["O"]="前往剃刀荆棘高地，削减30只剃刀荆棘掠夺者。",["T"]="人口控制：剃刀荆棘掠夺者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200461]=nil end
pfDB["quests"]["enUS"][8200462]={["D"]="Travel to The Dawning Square and cull 6 Irespeakers.",["O"]="Travel to The Dawning Square and cull 6 Irespeakers.",["T"]="Population Control: Irespeaker (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200462]=nil end
pfDB["quests"]["zhCN"][8200462]={["D"]="前往黎明广场，削减6名愤怒代言者。",["O"]="前往黎明广场，削减6名愤怒代言者。",["T"]="人口控制：愤怒代言者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200462]=nil end
pfDB["quests"]["enUS"][8200463]={["D"]="Travel to Isle of Quel'Danas and cull 5 Abyssal Flamewalkers.",["O"]="Travel to Isle of Quel'Danas and cull 5 Abyssal Flamewalkers.",["T"]="Population Control: Abyssal Flamewalker (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200463]=nil end
pfDB["quests"]["zhCN"][8200463]={["D"]="前往奎尔丹纳斯岛，削减5只深渊烈焰行者。",["O"]="前往奎尔丹纳斯岛，削减5只深渊烈焰行者。",["T"]="人口控制：深渊烈焰行者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200463]=nil end
pfDB["quests"]["enUS"][8200464]={["D"]="Travel to The Dawning Square and cull 11 Unleashed Hellions.",["O"]="Travel to The Dawning Square and cull 11 Unleashed Hellions.",["T"]="Population Control: Unleashed Hellion (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200464]=nil end
pfDB["quests"]["zhCN"][8200464]={["D"]="前往黎明广场，削减11只释放的地狱犬。",["O"]="前往黎明广场，削减11只释放的地狱犬。",["T"]="人口控制：释放的地狱犬（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200464]=nil end
pfDB["quests"]["enUS"][8200465]={["D"]="Travel to Dawnstar Village and cull 4 Dawnstar Chargers.",["O"]="Travel to Dawnstar Village and cull 4 Dawnstar Chargers.",["T"]="Population Control: Dawnstar Charger (High-Risk)"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][8200465]=nil end
pfDB["quests"]["zhCN"][8200465]={["D"]="前往晨星村，削减4只晨星冲锋者。",["O"]="前往晨星村，削减4只晨星冲锋者。",["T"]="人口控制：晨星冲锋者（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][8200465]=nil end

-- Brand-new CoA NPCs (enUS + unified zhCN)
pfDB["units"]["enUS"][162704]="The Deceiver's Presence"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][162704]=nil end
pfDB["units"]["zhCN"][162704]="欺诈者的化身"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][162704]=nil end
pfDB["units"]["enUS"][162705]="Holy Crystal"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][162705]=nil end
pfDB["units"]["zhCN"][162705]="神圣水晶"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][162705]=nil end
pfDB["units"]["enUS"][162716]="Chimeric Embryo"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][162716]=nil end
pfDB["units"]["zhCN"][162716]="奇美拉胚胎"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][162716]=nil end
pfDB["units"]["enUS"][162733]="Inquisitorial Torturer"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][162733]=nil end
pfDB["units"]["zhCN"][162733]="审判庭拷问者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][162733]=nil end
pfDB["units"]["enUS"][162735]="Freed Prisoner"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][162735]=nil end
pfDB["units"]["zhCN"][162735]="获释囚犯"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][162735]=nil end
pfDB["units"]["enUS"][162736]="Wrathful Torment"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][162736]=nil end
pfDB["units"]["zhCN"][162736]="愤怒折磨者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][162736]=nil end
pfDB["units"]["enUS"][162766]="Bat of the Other Side"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][162766]=nil end
pfDB["units"]["zhCN"][162766]="彼岸之蝠"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][162766]=nil end
pfDB["units"]["enUS"][162767]="Bat of the Other Side"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][162767]=nil end
pfDB["units"]["zhCN"][162767]="彼岸之蝠"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][162767]=nil end
pfDB["units"]["enUS"][162770]="Spider of the Other Side"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][162770]=nil end
pfDB["units"]["zhCN"][162770]="彼岸之蛛"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][162770]=nil end
pfDB["units"]["enUS"][162773]="Gutdevourer"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][162773]=nil end
pfDB["units"]["zhCN"][162773]="噬肠者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][162773]=nil end
pfDB["units"]["enUS"][162775]="Gutdevourer"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][162775]=nil end
pfDB["units"]["zhCN"][162775]="噬肠者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][162775]=nil end
pfDB["units"]["enUS"][162782]="Hisser of the Other Side"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][162782]=nil end
pfDB["units"]["zhCN"][162782]="彼岸的嘶鸣者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][162782]=nil end
pfDB["units"]["enUS"][162784]="Violent Swarm"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][162784]=nil end
pfDB["units"]["zhCN"][162784]="狂暴虫群"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][162784]=nil end
pfDB["units"]["enUS"][162932]="Tortured Ghost"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][162932]=nil end
pfDB["units"]["zhCN"][162932]="受折磨的幽灵"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][162932]=nil end
pfDB["units"]["enUS"][162933]="Adlazin"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][162933]=nil end
pfDB["units"]["zhCN"][162933]="阿德拉津"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][162933]=nil end
pfDB["units"]["enUS"][162979]="Lifedrinker"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][162979]=nil end
pfDB["units"]["zhCN"][162979]="饮命者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][162979]=nil end
pfDB["units"]["enUS"][162980]="Lifedrinker"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][162980]=nil end
pfDB["units"]["zhCN"][162980]="饮命者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][162980]=nil end
pfDB["units"]["enUS"][162981]="Lifedrinker"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][162981]=nil end
pfDB["units"]["zhCN"][162981]="饮命者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][162981]=nil end
pfDB["units"]["enUS"][162988]="Vol’zeen"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][162988]=nil end
pfDB["units"]["zhCN"][162988]="沃尔津"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][162988]=nil end
pfDB["units"]["enUS"][164000]="Sir Dharil Cohen"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164000]=nil end
pfDB["units"]["zhCN"][164000]="达里尔·科恩爵士"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164000]=nil end
pfDB["units"]["enUS"][164001]="Lord Servin Darengar"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164001]=nil end
pfDB["units"]["zhCN"][164001]="瑟文·达伦加尔领主"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164001]=nil end
pfDB["units"]["enUS"][164002]="Captain Hedgar"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164002]=nil end
pfDB["units"]["zhCN"][164002]="赫德加队长"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164002]=nil end
pfDB["units"]["enUS"][164004]="Wild Ealdir"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164004]=nil end
pfDB["units"]["zhCN"][164004]="野生艾尔迪尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164004]=nil end
pfCoA.npcAliases[164004]={"野生埃尔德尔"}
pfDB["units"]["enUS"][164005]="Lady Serenya Coldmere"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164005]=nil end
pfDB["units"]["zhCN"][164005]="瑟蕾妮娅·冷泉女士"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164005]=nil end
pfDB["units"]["enUS"][164006]="Sir Draewyn Unthar"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164006]=nil end
pfDB["units"]["zhCN"][164006]="德雷温·昂萨爵士"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164006]=nil end
pfDB["units"]["enUS"][164007]="Hilma Golar"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164007]=nil end
pfDB["units"]["zhCN"][164007]="希尔玛·戈拉尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164007]=nil end
pfDB["units"]["enUS"][164008]="Durghain Golar"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164008]=nil end
pfDB["units"]["zhCN"][164008]="杜尔盖恩·戈拉尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164008]=nil end
pfDB["units"]["enUS"][164010]="Captain Amros Dhagor"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164010]=nil end
pfDB["units"]["zhCN"][164010]="阿姆罗斯·达戈尔队长"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164010]=nil end
pfDB["units"]["enUS"][164011]="Sergeant Windhelm"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164011]=nil end
pfDB["units"]["zhCN"][164011]="温德海姆中士"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164011]=nil end
pfDB["units"]["enUS"][164012]="Mountaineer Thandel"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164012]=nil end
pfDB["units"]["zhCN"][164012]="山地人坦德尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164012]=nil end
pfDB["units"]["enUS"][164013]="Father Elroth"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164013]=nil end
pfDB["units"]["zhCN"][164013]="埃尔罗斯神父"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164013]=nil end
pfCoA.npcAliases[164013]={"埃罗斯神父"}
pfDB["units"]["enUS"][164014]="Chaplain Conther"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164014]=nil end
pfDB["units"]["zhCN"][164014]="牧师康瑟尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164014]=nil end
pfCoA.npcAliases[164014]={"康瑟牧师"}
pfDB["units"]["enUS"][164015]="Merchant Tharwin"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164015]=nil end
pfDB["units"]["zhCN"][164015]="商人萨温"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164015]=nil end
pfDB["units"]["enUS"][164017]="Guard Dornhelm"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164017]=nil end
pfDB["units"]["zhCN"][164017]="多恩海姆卫兵"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164017]=nil end
pfDB["units"]["enUS"][164020]="Road Bandit"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164020]=nil end
pfDB["units"]["zhCN"][164020]="道路强盗"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164020]=nil end
pfDB["units"]["enUS"][164021]="Road Marauder"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164021]=nil end
pfDB["units"]["zhCN"][164021]="道路掠夺者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164021]=nil end
pfDB["units"]["enUS"][164022]="Edrin Salmear"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164022]=nil end
pfDB["units"]["zhCN"][164022]="埃德林·萨尔米尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164022]=nil end
pfDB["units"]["enUS"][164023]="Shadewell Murloc Raider"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164023]=nil end
pfDB["units"]["zhCN"][164023]="影井鱼人袭击者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164023]=nil end
pfDB["units"]["enUS"][164024]="Shadewell Murloc Seer"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164024]=nil end
pfDB["units"]["zhCN"][164024]="影井鱼人先知"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164024]=nil end
pfDB["units"]["enUS"][164025]="Injured Fisherman"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164025]=nil end
pfDB["units"]["zhCN"][164025]="受伤的渔夫"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164025]=nil end
pfDB["units"]["enUS"][164026]="Little Mickey"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164026]=nil end
pfDB["units"]["zhCN"][164026]="小米奇"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164026]=nil end
pfDB["units"]["enUS"][164029]="Hexed Bloodpaw Gnoll"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164029]=nil end
pfDB["units"]["zhCN"][164029]="被诅咒的血爪豺狼人"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164029]=nil end
pfDB["units"]["enUS"][164032]="Beldred"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164032]=nil end
pfDB["units"]["zhCN"][164032]="贝尔德雷德"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164032]=nil end
pfDB["units"]["enUS"][164033]="Ealdir Dark Druid"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164033]=nil end
pfDB["units"]["zhCN"][164033]="艾尔迪尔黑暗德鲁伊"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164033]=nil end
pfCoA.npcAliases[164033]={"埃尔德尔黑暗德鲁伊"}
pfDB["units"]["enUS"][164034]="Hestwin Honeycrust"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164034]=nil end
pfDB["units"]["zhCN"][164034]="赫斯特温·蜜壳"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164034]=nil end
pfDB["units"]["enUS"][164035]="Miller Bartren"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164035]=nil end
pfDB["units"]["zhCN"][164035]="磨坊主巴特伦"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164035]=nil end
pfDB["units"]["enUS"][164037]="Darond"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164037]=nil end
pfDB["units"]["zhCN"][164037]="达隆德"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164037]=nil end
pfDB["units"]["enUS"][164038]="Jornan Thalor"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164038]=nil end
pfDB["units"]["zhCN"][164038]="约南·塔洛尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164038]=nil end
pfDB["units"]["enUS"][164039]="Scadeald Bear"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164039]=nil end
pfDB["units"]["zhCN"][164039]="斯卡德熊"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164039]=nil end
pfDB["units"]["enUS"][164040]="Shopkeeper Mercel"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164040]=nil end
pfDB["units"]["zhCN"][164040]="店主默塞尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164040]=nil end
pfDB["units"]["enUS"][164042]="Guard Grimsbane"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164042]=nil end
pfDB["units"]["zhCN"][164042]="格林斯班卫兵"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164042]=nil end
pfDB["units"]["enUS"][164043]="Jagged Cave Ealdir"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164043]=nil end
pfDB["units"]["zhCN"][164043]="锯齿洞穴艾尔迪尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164043]=nil end
pfCoA.npcAliases[164043]={"锯齿洞穴埃尔德尔"}
pfDB["units"]["enUS"][164044]="Aralia Dolmen"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164044]=nil end
pfDB["units"]["zhCN"][164044]="阿拉莉亚·多尔门"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164044]=nil end
pfDB["units"]["enUS"][164045]="Cairn"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164045]=nil end
pfDB["units"]["zhCN"][164045]="凯恩"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164045]=nil end
pfCoA.npcAliases[164045]={"石冢"}
pfDB["units"]["enUS"][164047]="Raigh Anramor"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164047]=nil end
pfDB["units"]["zhCN"][164047]="雷·安拉莫尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164047]=nil end
pfDB["units"]["enUS"][164048]="Cragarn"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164048]=nil end
pfDB["units"]["zhCN"][164048]="克拉加恩"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164048]=nil end
pfDB["units"]["enUS"][164049]="Ealdmaine Ealdir"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164049]=nil end
pfDB["units"]["zhCN"][164049]="埃尔德梅恩艾尔迪尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164049]=nil end
pfCoA.npcAliases[164049]={"埃尔德梅恩埃尔德尔"}
pfDB["units"]["enUS"][164050]="Randec"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164050]=nil end
pfDB["units"]["zhCN"][164050]="兰德克"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164050]=nil end
pfDB["units"]["enUS"][164051]="Restless Corpse"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164051]=nil end
pfDB["units"]["zhCN"][164051]="不安的尸骸"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164051]=nil end
pfDB["units"]["enUS"][164052]="Exhumed Risen"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164052]=nil end
pfDB["units"]["zhCN"][164052]="被掘出的复生者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164052]=nil end
pfDB["units"]["enUS"][164054]="War Medic Soryn"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164054]=nil end
pfDB["units"]["zhCN"][164054]="战地医师索林"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164054]=nil end
pfDB["units"]["enUS"][164055]="Wounded Graysky Soldier"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164055]=nil end
pfDB["units"]["zhCN"][164055]="受伤的灰空士兵"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164055]=nil end
pfDB["units"]["enUS"][164057]="Warrant Officer Edrik"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164057]=nil end
pfDB["units"]["zhCN"][164057]="准尉埃德里克"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164057]=nil end
pfDB["units"]["enUS"][164060]="Lieutenant Frieren"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164060]=nil end
pfDB["units"]["zhCN"][164060]="弗里伦中尉"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164060]=nil end
pfDB["units"]["enUS"][164061]="Frostmane Ambusher"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164061]=nil end
pfDB["units"]["zhCN"][164061]="霜鬃伏击者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164061]=nil end
pfDB["units"]["enUS"][164062]="Frostmane Reaper"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164062]=nil end
pfDB["units"]["zhCN"][164062]="霜鬃收割者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164062]=nil end
pfDB["units"]["enUS"][164063]="Frostmane Stalker"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164063]=nil end
pfDB["units"]["zhCN"][164063]="霜鬃潜伏者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164063]=nil end
pfDB["units"]["enUS"][164064]="Captive Hostage"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164064]=nil end
pfDB["units"]["zhCN"][164064]="被俘人质"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164064]=nil end
pfDB["units"]["enUS"][164065]="Freed Hostage"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164065]=nil end
pfDB["units"]["zhCN"][164065]="获救人质"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164065]=nil end
pfDB["units"]["enUS"][164066]="Emissary Agramor"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164066]=nil end
pfDB["units"]["zhCN"][164066]="阿格拉莫尔使者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164066]=nil end
pfDB["units"]["enUS"][164067]="Sister Sarah"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164067]=nil end
pfDB["units"]["zhCN"][164067]="莎拉修女"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164067]=nil end
pfDB["units"]["enUS"][164068]="Exhausted Refugee"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164068]=nil end
pfDB["units"]["zhCN"][164068]="精疲力竭的难民"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164068]=nil end
pfDB["units"]["enUS"][164070]="Soldier Rulven"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164070]=nil end
pfDB["units"]["zhCN"][164070]="鲁尔文士兵"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164070]=nil end
pfDB["units"]["enUS"][164071]="Alta’zin the Ascended"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164071]=nil end
pfDB["units"]["zhCN"][164071]="飞升者阿尔塔’津"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164071]=nil end
pfDB["units"]["enUS"][164072]="Graysky Soldier"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164072]=nil end
pfDB["units"]["zhCN"][164072]="灰空士兵"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164072]=nil end
pfDB["units"]["enUS"][164073]="Frostmane Ambusher"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164073]=nil end
pfDB["units"]["zhCN"][164073]="霜鬃伏击者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164073]=nil end
pfDB["units"]["enUS"][164074]="Scaidern Ealdir"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164074]=nil end
pfDB["units"]["zhCN"][164074]="斯凯德恩艾尔迪尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164074]=nil end
pfCoA.npcAliases[164074]={"斯凯德恩埃尔德尔"}
pfDB["units"]["enUS"][164075]="Chieftain Rallagh"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164075]=nil end
pfDB["units"]["zhCN"][164075]="拉格酋长"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164075]=nil end
pfDB["units"]["enUS"][164076]="Galdaern Ealdir"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164076]=nil end
pfDB["units"]["zhCN"][164076]="加尔达恩艾尔迪尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164076]=nil end
pfCoA.npcAliases[164076]={"加尔达恩埃尔德尔"}
pfDB["units"]["enUS"][164077]="Chieftain Thornad"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164077]=nil end
pfDB["units"]["zhCN"][164077]="索纳德酋长"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164077]=nil end
pfDB["units"]["enUS"][164078]="Daumor Boar"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164078]=nil end
pfDB["units"]["zhCN"][164078]="道莫尔野猪"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164078]=nil end
pfDB["units"]["enUS"][164079]="Gryphon Keeper Bromli"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164079]=nil end
pfDB["units"]["zhCN"][164079]="狮鹫管理员布罗姆利"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164079]=nil end
pfDB["units"]["enUS"][164081]="Ealdir Dark Druid"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164081]=nil end
pfDB["units"]["zhCN"][164081]="艾尔迪尔黑暗德鲁伊"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164081]=nil end
pfCoA.npcAliases[164081]={"埃尔德尔黑暗德鲁伊"}
pfDB["units"]["enUS"][164082]="Private Jorvik"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164082]=nil end
pfDB["units"]["zhCN"][164082]="约维克列兵"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164082]=nil end
pfDB["units"]["enUS"][164083]="Scadeald Fox"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164083]=nil end
pfDB["units"]["zhCN"][164083]="斯卡德狐狸"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164083]=nil end
pfDB["units"]["enUS"][164084]="Scadeald Wolf"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164084]=nil end
pfDB["units"]["zhCN"][164084]="斯卡德狼"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164084]=nil end
pfDB["units"]["enUS"][164085]="Ealdfrost Fox"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164085]=nil end
pfDB["units"]["zhCN"][164085]="埃尔德弗罗斯特狐狸"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164085]=nil end
pfDB["units"]["enUS"][164087]="Scadeald Stag"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164087]=nil end
pfDB["units"]["zhCN"][164087]="斯卡德雄鹿"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164087]=nil end
pfDB["units"]["enUS"][164091]="Scadeald Doe"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164091]=nil end
pfDB["units"]["zhCN"][164091]="斯卡德雌鹿"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164091]=nil end
pfDB["units"]["enUS"][164116]="Ulira Greyvale"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164116]=nil end
pfDB["units"]["zhCN"][164116]="乌莉拉·灰谷"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164116]=nil end
pfDB["units"]["enUS"][164119]="Yorin Hollowbrook"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164119]=nil end
pfDB["units"]["zhCN"][164119]="约林·空溪"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164119]=nil end
pfDB["units"]["enUS"][164154]="Shadewell Murloc Warrior"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164154]=nil end
pfDB["units"]["zhCN"][164154]="影井鱼人战士"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164154]=nil end
pfCoA.npcAliases[164154]={"影井鱼人战士"}
pfDB["units"]["enUS"][164155]="Shadewell Murloc Augur"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164155]=nil end
pfDB["units"]["zhCN"][164155]="影井鱼人占卜师"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164155]=nil end
pfCoA.npcAliases[164155]={"影井鱼人占卜师"}
pfDB["units"]["enUS"][164160]="Highwind Wolf"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164160]=nil end
pfDB["units"]["zhCN"][164160]="高风狼"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164160]=nil end
pfDB["units"]["enUS"][164161]="Skymaw"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164161]=nil end
pfDB["units"]["zhCN"][164161]="天喉"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164161]=nil end
pfDB["units"]["enUS"][164165]="Commander Moore"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164165]=nil end
pfDB["units"]["zhCN"][164165]="指挥官摩尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164165]=nil end
pfCoA.npcAliases[164165]={"摩尔指挥官"}
pfDB["units"]["enUS"][164168]="Danael Goret"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164168]=nil end
pfDB["units"]["zhCN"][164168]="达纳尔·戈雷特"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164168]=nil end
pfDB["units"]["enUS"][164174]="Innkeeper Dolcrest"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164174]=nil end
pfDB["units"]["zhCN"][164174]="旅店老板多尔克雷斯特"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164174]=nil end
pfDB["units"]["enUS"][164178]="Edren Nublar"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164178]=nil end
pfDB["units"]["zhCN"][164178]="埃德伦·努布拉尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164178]=nil end
pfDB["units"]["enUS"][164184]="Ravia Velmor"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164184]=nil end
pfDB["units"]["zhCN"][164184]="拉维娅·维尔莫"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164184]=nil end
pfDB["units"]["enUS"][164195]="Hallow Wind Eagle"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164195]=nil end
pfDB["units"]["zhCN"][164195]="圣风鹰"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164195]=nil end
pfDB["units"]["enUS"][164196]="Father Amrod"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164196]=nil end
pfDB["units"]["zhCN"][164196]="阿姆罗德神父"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164196]=nil end
pfDB["units"]["enUS"][164197]="Hallow Wind Initiate"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164197]=nil end
pfDB["units"]["zhCN"][164197]="圣风见习者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164197]=nil end
pfDB["units"]["enUS"][164198]="Hallow Wind Initiate"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164198]=nil end
pfDB["units"]["zhCN"][164198]="圣风见习者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164198]=nil end
pfDB["units"]["enUS"][164199]="Hallow Wind Initiate"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164199]=nil end
pfDB["units"]["zhCN"][164199]="圣风见习者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164199]=nil end
pfDB["units"]["enUS"][164200]="Hallow Wind Initiate"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164200]=nil end
pfDB["units"]["zhCN"][164200]="圣风见习者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164200]=nil end
pfDB["units"]["enUS"][164201]="Hallow Wind Initiate"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164201]=nil end
pfDB["units"]["zhCN"][164201]="圣风见习者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164201]=nil end
pfDB["units"]["enUS"][164202]="Hallow Wind Initiate"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164202]=nil end
pfDB["units"]["zhCN"][164202]="圣风见习者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164202]=nil end
pfDB["units"]["enUS"][164203]="Hallow Wind Initiate"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164203]=nil end
pfDB["units"]["zhCN"][164203]="圣风见习者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164203]=nil end
pfDB["units"]["enUS"][164204]="Hallow Wind Initiate"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164204]=nil end
pfDB["units"]["zhCN"][164204]="圣风见习者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164204]=nil end
pfDB["units"]["enUS"][164205]="Crusader Diallos"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164205]=nil end
pfDB["units"]["zhCN"][164205]="十字军迪亚洛斯"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164205]=nil end
pfDB["units"]["enUS"][164206]="Grimepit Trogg"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164206]=nil end
pfDB["units"]["zhCN"][164206]="污坑穴居人"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164206]=nil end
pfDB["units"]["enUS"][164207]="Grime-King Augustus"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164207]=nil end
pfDB["units"]["zhCN"][164207]="污坑之王奥古斯都"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164207]=nil end
pfCoA.npcAliases[164207]={"污秽之王奥古斯都"}
pfDB["units"]["enUS"][164208]="Scholar Enharon"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164208]=nil end
pfDB["units"]["zhCN"][164208]="学者恩哈隆"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164208]=nil end
pfDB["units"]["enUS"][164210]="Cadmilla"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164210]=nil end
pfDB["units"]["zhCN"][164210]="卡德米拉"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164210]=nil end
pfDB["units"]["enUS"][164215]="Lord Sermon Spada"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164215]=nil end
pfDB["units"]["zhCN"][164215]="瑟蒙·斯帕达领主"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164215]=nil end
pfDB["units"]["enUS"][164220]="Little Paul"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164220]=nil end
pfDB["units"]["zhCN"][164220]="小保罗"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164220]=nil end
pfDB["units"]["enUS"][164221]="Alto Bilberg"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164221]=nil end
pfDB["units"]["zhCN"][164221]="阿尔托·比尔伯格"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164221]=nil end
pfDB["units"]["enUS"][164223]="Petal Prowler"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164223]=nil end
pfDB["units"]["zhCN"][164223]="花瓣潜行者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164223]=nil end
pfDB["units"]["enUS"][164224]="Haldin Greensong"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164224]=nil end
pfDB["units"]["zhCN"][164224]="哈尔丁·绿歌"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164224]=nil end
pfDB["units"]["enUS"][164225]="Dead Ealdmaine Ealdir"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164225]=nil end
pfDB["units"]["zhCN"][164225]="死亡的埃尔德梅恩艾尔迪尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164225]=nil end
pfCoA.npcAliases[164225]={"死亡的埃尔德梅恩埃尔德尔"}
pfDB["units"]["enUS"][164226]="Ealdmaine Aspirant"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164226]=nil end
pfDB["units"]["zhCN"][164226]="埃尔德梅恩追随者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164226]=nil end
pfDB["units"]["enUS"][164227]="Ealdmaine Aspirant"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164227]=nil end
pfDB["units"]["zhCN"][164227]="埃尔德梅恩追随者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164227]=nil end
pfDB["units"]["enUS"][164228]="Ealdmaine Aspirant"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164228]=nil end
pfDB["units"]["zhCN"][164228]="埃尔德梅恩追随者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164228]=nil end
pfDB["units"]["enUS"][164229]="Ealdmaine Aspirant"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164229]=nil end
pfDB["units"]["zhCN"][164229]="埃尔德梅恩追随者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164229]=nil end
pfDB["units"]["enUS"][164230]="Ealdmaine Aspirant"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164230]=nil end
pfDB["units"]["zhCN"][164230]="埃尔德梅恩追随者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164230]=nil end
pfDB["units"]["enUS"][164231]="Ealdmaine Aspirant"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164231]=nil end
pfDB["units"]["zhCN"][164231]="埃尔德梅恩追随者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164231]=nil end
pfDB["units"]["enUS"][164232]="Ealdmaine Aspirant"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164232]=nil end
pfDB["units"]["zhCN"][164232]="埃尔德梅恩追随者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164232]=nil end
pfDB["units"]["enUS"][164233]="Ealdmaine Aspirant"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164233]=nil end
pfDB["units"]["zhCN"][164233]="埃尔德梅恩追随者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164233]=nil end
pfDB["units"]["enUS"][164235]="Fernad"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164235]=nil end
pfDB["units"]["zhCN"][164235]="费尔纳德"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164235]=nil end
pfDB["units"]["enUS"][164236]="Ralda"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164236]=nil end
pfDB["units"]["zhCN"][164236]="拉尔达"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164236]=nil end
pfDB["units"]["enUS"][164237]="Shadewell Kobold"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164237]=nil end
pfDB["units"]["zhCN"][164237]="影井狗头人"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164237]=nil end
pfDB["units"]["enUS"][164238]="Rothfuss"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164238]=nil end
pfDB["units"]["zhCN"][164238]="罗斯弗斯"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164238]=nil end
pfDB["units"]["enUS"][164241]="Grand Cheesemonger Almo"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164241]=nil end
pfDB["units"]["zhCN"][164241]="首席奶酪商阿尔莫"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164241]=nil end
pfDB["units"]["enUS"][164242]="Marcelin Pastore"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164242]=nil end
pfDB["units"]["zhCN"][164242]="马塞林·帕斯托雷"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164242]=nil end
pfDB["units"]["enUS"][164243]="Arathel"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164243]=nil end
pfDB["units"]["zhCN"][164243]="阿拉塞尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164243]=nil end
pfCoA.npcAliases[164243]={"阿拉瑟尔"}
pfDB["units"]["enUS"][164247]="Blackrock Besieger"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164247]=nil end
pfDB["units"]["zhCN"][164247]="黑石围攻者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164247]=nil end
pfDB["units"]["enUS"][164248]="Ketheric Sadson"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164248]=nil end
pfDB["units"]["zhCN"][164248]="凯瑟里克·萨德森"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164248]=nil end
pfDB["units"]["enUS"][164249]="Tilted Yak"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164249]=nil end
pfDB["units"]["zhCN"][164249]="倾斜的牦牛"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164249]=nil end
pfDB["units"]["enUS"][164252]="Sanadriel"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164252]=nil end
pfDB["units"]["zhCN"][164252]="萨纳德里尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164252]=nil end
pfDB["units"]["enUS"][164253]="Blackrock Orc"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164253]=nil end
pfDB["units"]["zhCN"][164253]="黑石兽人"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164253]=nil end
pfDB["units"]["enUS"][164254]="Andraste Recruit"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164254]=nil end
pfDB["units"]["zhCN"][164254]="安德拉斯特新兵"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164254]=nil end
pfDB["units"]["enUS"][164262]="Arendor"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164262]=nil end
pfDB["units"]["zhCN"][164262]="阿伦多尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164262]=nil end
pfDB["units"]["enUS"][164263]="Injured Andraste Soldier"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164263]=nil end
pfDB["units"]["zhCN"][164263]="受伤的安德拉斯特士兵"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164263]=nil end
pfDB["units"]["enUS"][164264]="Stable Master Weevil"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164264]=nil end
pfDB["units"]["zhCN"][164264]="兽栏管理员维维尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164264]=nil end
pfDB["units"]["enUS"][164265]="Butcher Eigor"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164265]=nil end
pfDB["units"]["zhCN"][164265]="屠夫艾戈尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164265]=nil end
pfDB["units"]["enUS"][164266]="Karegor Grimfang"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164266]=nil end
pfDB["units"]["zhCN"][164266]="卡雷戈尔·恐牙"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164266]=nil end
pfDB["units"]["enUS"][164267]="Blackrock Champion Kurgan"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164267]=nil end
pfDB["units"]["zhCN"][164267]="黑石勇士库尔甘"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164267]=nil end
pfDB["units"]["enUS"][164268]="Samara"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164268]=nil end
pfDB["units"]["zhCN"][164268]="萨玛拉"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164268]=nil end
pfDB["units"]["enUS"][164269]="Kerebor Spy"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164269]=nil end
pfDB["units"]["zhCN"][164269]="凯雷博间谍"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164269]=nil end
pfDB["units"]["enUS"][164270]="Kerebor Infiltrator"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164270]=nil end
pfDB["units"]["zhCN"][164270]="凯雷博渗透者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164270]=nil end
pfDB["units"]["enUS"][164273]="Darvin"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164273]=nil end
pfDB["units"]["zhCN"][164273]="达文"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164273]=nil end
pfDB["units"]["enUS"][164276]="Safrina"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164276]=nil end
pfDB["units"]["zhCN"][164276]="萨芙琳娜"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164276]=nil end
pfDB["units"]["enUS"][164278]="Lady Amaranthe Naemyl"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164278]=nil end
pfDB["units"]["zhCN"][164278]="阿玛兰瑟·奈米尔女士"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164278]=nil end
pfDB["units"]["enUS"][164283]="Vaelor"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164283]=nil end
pfDB["units"]["zhCN"][164283]="瓦洛尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164283]=nil end
pfDB["units"]["enUS"][164302]="Cauranos"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164302]=nil end
pfDB["units"]["zhCN"][164302]="考拉诺斯"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164302]=nil end
pfDB["units"]["enUS"][164304]="Erendel"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164304]=nil end
pfDB["units"]["zhCN"][164304]="埃伦德尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164304]=nil end
pfDB["units"]["enUS"][164305]="Meredyl Sunheart"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164305]=nil end
pfDB["units"]["zhCN"][164305]="梅瑞迪尔·日心"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164305]=nil end
pfDB["units"]["enUS"][164308]="Blood Elf Magister"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164308]=nil end
pfDB["units"]["zhCN"][164308]="血精灵魔导师"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164308]=nil end
pfCoA.npcAliases[164308]={"血精灵法师"}
pfDB["units"]["enUS"][164309]="Enilith Naemyl"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164309]=nil end
pfDB["units"]["zhCN"][164309]="艾妮莉丝·奈米尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164309]=nil end
pfDB["units"]["enUS"][164310]="The Family Zealot"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164310]=nil end
pfDB["units"]["zhCN"][164310]="家族狂信徒"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164310]=nil end
pfDB["units"]["enUS"][164312]="The Family Cultist"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164312]=nil end
pfDB["units"]["zhCN"][164312]="家族邪教徒"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164312]=nil end
pfDB["units"]["enUS"][164313]="Reanimated Devotee"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164313]=nil end
pfDB["units"]["zhCN"][164313]="复生的信徒"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164313]=nil end
pfDB["units"]["enUS"][164314]="Patriarch Tharion"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164314]=nil end
pfDB["units"]["zhCN"][164314]="塔里昂族长"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164314]=nil end
pfDB["units"]["enUS"][164315]="Magister Celedorn"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164315]=nil end
pfDB["units"]["zhCN"][164315]="塞勒多恩法师"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164315]=nil end
pfDB["units"]["enUS"][164316]="Daendor"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164316]=nil end
pfDB["units"]["zhCN"][164316]="丹多尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164316]=nil end
pfDB["units"]["enUS"][164317]="Kharadol Ealdir"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164317]=nil end
pfDB["units"]["zhCN"][164317]="卡拉多尔·艾尔迪尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164317]=nil end
pfCoA.npcAliases[164317]={"卡拉多尔·埃尔德尔"}
pfDB["units"]["enUS"][164318]="Aldaria"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164318]=nil end
pfDB["units"]["zhCN"][164318]="阿尔达莉亚"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164318]=nil end
pfDB["units"]["enUS"][164322]="Wounded Dryad"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164322]=nil end
pfDB["units"]["zhCN"][164322]="受伤的树妖"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164322]=nil end
pfDB["units"]["enUS"][164324]="Alcarian"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164324]=nil end
pfDB["units"]["zhCN"][164324]="阿尔卡里安"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164324]=nil end
pfDB["units"]["enUS"][164327]="Mayv"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164327]=nil end
pfDB["units"]["zhCN"][164327]="梅芙"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164327]=nil end
pfDB["units"]["enUS"][164328]="Shadowed"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164328]=nil end
pfDB["units"]["zhCN"][164328]="暗影者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164328]=nil end
pfDB["units"]["enUS"][164339]="Laurelin"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164339]=nil end
pfDB["units"]["zhCN"][164339]="劳瑞林"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164339]=nil end
pfDB["units"]["enUS"][164340]="Telperion"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164340]=nil end
pfDB["units"]["zhCN"][164340]="泰尔佩瑞昂"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164340]=nil end
pfDB["units"]["enUS"][164341]="Braicag Ealdir"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164341]=nil end
pfDB["units"]["zhCN"][164341]="布莱卡格·艾尔迪尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164341]=nil end
pfCoA.npcAliases[164341]={"布莱卡格·埃尔德尔"}
pfDB["units"]["enUS"][164342]="Chieftain Saidarn"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164342]=nil end
pfDB["units"]["zhCN"][164342]="赛达恩酋长"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164342]=nil end
pfDB["units"]["enUS"][164344]="Bagga Darma"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164344]=nil end
pfDB["units"]["zhCN"][164344]="巴加·达尔玛"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164344]=nil end
pfDB["units"]["enUS"][164345]="Baig Dyras"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164345]=nil end
pfDB["units"]["zhCN"][164345]="拜格·迪拉斯"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164345]=nil end
pfDB["units"]["enUS"][164346]="Mindra Roble"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164346]=nil end
pfDB["units"]["zhCN"][164346]="明德拉·罗布尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164346]=nil end
pfDB["units"]["enUS"][164347]="Goldarn"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164347]=nil end
pfDB["units"]["zhCN"][164347]="明德拉·罗布尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164347]=nil end
pfDB["units"]["enUS"][164355]="Deirdre"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164355]=nil end
pfDB["units"]["zhCN"][164355]="黛尔德丽"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164355]=nil end
pfDB["units"]["enUS"][164356]="Hushed Ealdir"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164356]=nil end
pfDB["units"]["zhCN"][164356]="沉寂的艾尔迪尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164356]=nil end
pfCoA.npcAliases[164356]={"沉寂的埃尔德尔"}
pfDB["units"]["enUS"][164357]="Hagrond Doroth"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164357]=nil end
pfDB["units"]["zhCN"][164357]="哈格隆德·多罗斯"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164357]=nil end
pfDB["units"]["enUS"][164359]="Rockrend Citizen"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164359]=nil end
pfDB["units"]["zhCN"][164359]="裂岩居民"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164359]=nil end
pfDB["units"]["enUS"][164361]="Rockrend Prisioner"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164361]=nil end
pfDB["units"]["zhCN"][164361]="裂岩囚犯"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164361]=nil end
pfDB["units"]["enUS"][164372]="Holga"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164372]=nil end
pfDB["units"]["zhCN"][164372]="霍尔加"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164372]=nil end
pfDB["units"]["enUS"][164373]="Horned One"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164373]=nil end
pfDB["units"]["zhCN"][164373]="长角者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164373]=nil end
pfDB["units"]["enUS"][164374]="Alanna"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164374]=nil end
pfDB["units"]["zhCN"][164374]="阿兰娜"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164374]=nil end
pfDB["units"]["enUS"][164376]="Mountaineer Captain Kildar"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164376]=nil end
pfDB["units"]["zhCN"][164376]="巡山人队长基尔达"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164376]=nil end
pfCoA.npcAliases[164376]={"山地人队长基尔达"}
pfDB["units"]["enUS"][164377]="Ironforge Diplomatic"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164377]=nil end
pfDB["units"]["zhCN"][164377]="铁炉堡外交官"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164377]=nil end
pfDB["units"]["enUS"][164379]="Gorlin"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164379]=nil end
pfDB["units"]["zhCN"][164379]="戈林"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164379]=nil end
pfDB["units"]["enUS"][164380]="Dalignir"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164380]=nil end
pfDB["units"]["zhCN"][164380]="达利格尼尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164380]=nil end
pfDB["units"]["enUS"][164382]="Thirsty Traveler"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164382]=nil end
pfDB["units"]["zhCN"][164382]="口渴的旅行者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164382]=nil end
pfDB["units"]["enUS"][164389]="Ambassador Thargas Anvilmar"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164389]=nil end
pfDB["units"]["zhCN"][164389]="萨加斯·安维玛大使"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164389]=nil end
pfDB["units"]["enUS"][164391]="Thane Azaghal Stonesong"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164391]=nil end
pfDB["units"]["zhCN"][164391]="阿扎加尔·石歌领主"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164391]=nil end
pfDB["units"]["enUS"][164392]="General Baugwolf"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164392]=nil end
pfDB["units"]["zhCN"][164392]="鲍格沃夫将军"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164392]=nil end
pfDB["units"]["enUS"][164393]="Mekgineer Naudin Screwdriver"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164393]=nil end
pfDB["units"]["zhCN"][164393]="机械师诺丁·螺丝刀"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164393]=nil end
pfDB["units"]["enUS"][164394]="Frosty Crab"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164394]=nil end
pfDB["units"]["zhCN"][164394]="霜冻螃蟹"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164394]=nil end
pfDB["units"]["enUS"][164396]="Metantenna Alarm-o-bot"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164396]=nil end
pfDB["units"]["zhCN"][164396]="元天线警报机器人"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164396]=nil end
pfDB["units"]["enUS"][164398]="Antennasplitter Trogg"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164398]=nil end
pfDB["units"]["zhCN"][164398]="天线撕裂者穴居人"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164398]=nil end
pfCoA.npcAliases[164398]={"裂天线穴居人"}
pfDB["units"]["enUS"][164399]="Sardragar"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164399]=nil end
pfDB["units"]["zhCN"][164399]="萨德拉加尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164399]=nil end
pfDB["units"]["enUS"][164404]="Innkeeper Stonebraid"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164404]=nil end
pfDB["units"]["zhCN"][164404]="旅店老板石辫"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164404]=nil end
pfDB["units"]["enUS"][164414]="Durakh"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164414]=nil end
pfDB["units"]["zhCN"][164414]="杜拉克"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164414]=nil end
pfDB["units"]["enUS"][164418]="Ealdfrost Bear"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164418]=nil end
pfDB["units"]["zhCN"][164418]="埃尔德弗罗斯特熊"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164418]=nil end
pfDB["units"]["enUS"][164419]="Ealdfrost Saber"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164419]=nil end
pfDB["units"]["zhCN"][164419]="埃尔德弗罗斯特剑齿虎"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164419]=nil end
pfDB["units"]["enUS"][164420]="Ealdfrost Yak"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164420]=nil end
pfDB["units"]["zhCN"][164420]="埃尔德弗罗斯特牦牛"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164420]=nil end
pfDB["units"]["enUS"][164421]="Bishop Degarn"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164421]=nil end
pfDB["units"]["zhCN"][164421]="德加恩主教"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164421]=nil end
pfDB["units"]["enUS"][164422]="Patriarch Arbilun"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164422]=nil end
pfDB["units"]["zhCN"][164422]="阿比伦族长"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164422]=nil end
pfDB["units"]["enUS"][164423]="Norhi Morahondo"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164423]=nil end
pfDB["units"]["zhCN"][164423]="诺尔希·莫拉洪多"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164423]=nil end
pfDB["units"]["enUS"][164424]="Ealdfrost Goat"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164424]=nil end
pfDB["units"]["zhCN"][164424]="埃尔德弗罗斯特山羊"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164424]=nil end
pfDB["units"]["enUS"][164429]="Quillscale Murloc"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164429]=nil end
pfDB["units"]["zhCN"][164429]="刺鳞鱼人"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164429]=nil end
pfCoA.npcAliases[164429]={"羽鳞鱼人"}
pfDB["units"]["enUS"][164430]="Whimsical Quillscale Murloc"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164430]=nil end
pfDB["units"]["zhCN"][164430]="古怪的羽鳞鱼人"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164430]=nil end
pfDB["units"]["enUS"][164431]="Bonesurper Troll"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164431]=nil end
pfDB["units"]["zhCN"][164431]="噬骨巨魔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164431]=nil end
pfDB["units"]["enUS"][164432]="Necrotic Witch Altamira"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164432]=nil end
pfDB["units"]["zhCN"][164432]="死灵女巫阿尔塔米拉"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164432]=nil end
pfDB["units"]["enUS"][164433]="Guard Captain Erdruin"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164433]=nil end
pfDB["units"]["zhCN"][164433]="卫兵队长埃尔德鲁因"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164433]=nil end
pfDB["units"]["enUS"][164436]="Haldji"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164436]=nil end
pfDB["units"]["zhCN"][164436]="哈尔吉"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164436]=nil end
pfDB["units"]["enUS"][164438]="Frostmane Raider"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164438]=nil end
pfDB["units"]["zhCN"][164438]="霜鬃袭击者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164438]=nil end
pfDB["units"]["enUS"][164441]="Frostmane Taskmaster Migbala"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164441]=nil end
pfDB["units"]["zhCN"][164441]="霜鬃工头米格巴拉"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164441]=nil end
pfDB["units"]["enUS"][164442]="Agent Dargran"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164442]=nil end
pfDB["units"]["zhCN"][164442]="特工达格兰"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164442]=nil end
pfDB["units"]["enUS"][164443]="Horde Collaborator"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164443]=nil end
pfDB["units"]["zhCN"][164443]="部落合作者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164443]=nil end
pfDB["units"]["enUS"][164447]="Frostmane Soldier"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164447]=nil end
pfDB["units"]["zhCN"][164447]="霜鬃士兵"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164447]=nil end
pfDB["units"]["enUS"][164448]="Elder Thrymus the Astray"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164448]=nil end
pfDB["units"]["zhCN"][164448]="迷失者瑟里姆斯长老"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164448]=nil end
pfDB["units"]["enUS"][164449]="Sicklight Outrider"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164449]=nil end
pfDB["units"]["zhCN"][164449]="莫罗杜因山守望者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164449]=nil end
pfDB["units"]["enUS"][164450]="Avatar of Anzuldin"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164450]=nil end
pfDB["units"]["zhCN"][164450]="安祖尔丁的化身"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164450]=nil end
pfDB["units"]["enUS"][164453]="Bilna Stonefist"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164453]=nil end
pfDB["units"]["zhCN"][164453]="比尔娜·石拳"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164453]=nil end
pfDB["units"]["enUS"][164454]="Bishop Beorn"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164454]=nil end
pfDB["units"]["zhCN"][164454]="贝奥恩主教"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164454]=nil end
pfDB["units"]["enUS"][164455]="Patriarch Khazemil"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164455]=nil end
pfDB["units"]["zhCN"][164455]="卡泽米尔族长"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164455]=nil end
pfDB["units"]["enUS"][164459]="Skulltaker Marauder"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164459]=nil end
pfDB["units"]["zhCN"][164459]="夺颅掠夺者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164459]=nil end
pfDB["units"]["enUS"][164460]="Flamekeeper Enril"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164460]=nil end
pfDB["units"]["zhCN"][164460]="守焰者恩瑞尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164460]=nil end
pfCoA.npcAliases[164460]={"火焰守护者恩瑞尔"}
pfDB["units"]["enUS"][164461]="Frost Elemental"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164461]=nil end
pfDB["units"]["zhCN"][164461]="冰霜元素"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164461]=nil end
pfDB["units"]["enUS"][164462]="Spirit of Unity"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164462]=nil end
pfDB["units"]["zhCN"][164462]="团结之灵"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164462]=nil end
pfDB["units"]["enUS"][164464]="Lofar"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164464]=nil end
pfDB["units"]["zhCN"][164464]="洛法尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164464]=nil end
pfDB["units"]["enUS"][164466]="Mountaineer Captain Farignar"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164466]=nil end
pfDB["units"]["zhCN"][164466]="山地人队长法里格纳"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164466]=nil end
pfDB["units"]["enUS"][164469]="Shadowburn Outrider"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164469]=nil end
pfDB["units"]["zhCN"][164469]="暗燃游骑兵"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164469]=nil end
pfDB["units"]["enUS"][164470]="Bound Fire Elemental"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164470]=nil end
pfDB["units"]["zhCN"][164470]="被束缚的火元素"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164470]=nil end
pfDB["units"]["enUS"][164472]="Engrym"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164472]=nil end
pfDB["units"]["zhCN"][164472]="恩格里姆"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164472]=nil end
pfDB["units"]["enUS"][164473]="Ashenshade Yeti"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164473]=nil end
pfDB["units"]["zhCN"][164473]="灰影雪人"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164473]=nil end
pfDB["units"]["enUS"][164474]="Warlock Ketheric"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164474]=nil end
pfDB["units"]["zhCN"][164474]="术士凯瑟里克"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164474]=nil end
pfDB["units"]["enUS"][164475]="Overseer Nagrim Fireslayer"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164475]=nil end
pfDB["units"]["zhCN"][164475]="监工纳格里姆·屠火者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164475]=nil end
pfDB["units"]["enUS"][164476]="Shadowburn Recruit"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164476]=nil end
pfDB["units"]["zhCN"][164476]="暗燃新兵"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164476]=nil end
pfDB["units"]["enUS"][164477]="Blackrock Slave"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164477]=nil end
pfDB["units"]["zhCN"][164477]="黑石奴隶"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164477]=nil end
pfDB["units"]["enUS"][164478]="Shadowburn Spirit"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164478]=nil end
pfDB["units"]["zhCN"][164478]="影燃之灵"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164478]=nil end
pfCoA.npcAliases[164478]={"暗燃之灵"}
pfDB["units"]["enUS"][164494]="Sacristan Tareth"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164494]=nil end
pfDB["units"]["zhCN"][164494]="圣器保管人塔雷斯"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164494]=nil end
pfCoA.npcAliases[164494]={"圣器管理员塔雷斯"}
pfDB["units"]["enUS"][164495]="Wild Ealdir"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164495]=nil end
pfDB["units"]["zhCN"][164495]="野生艾尔迪尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164495]=nil end
pfCoA.npcAliases[164495]={"野生埃尔德尔"}
pfDB["units"]["enUS"][164496]="Wild Ealdir"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164496]=nil end
pfDB["units"]["zhCN"][164496]="野生艾尔迪尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164496]=nil end
pfCoA.npcAliases[164496]={"野生埃尔德尔"}
pfDB["units"]["enUS"][164501]="[KC] Well inspected"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164501]=nil end
pfDB["units"]["zhCN"][164501]="[KC] 检查完毕"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164501]=nil end
pfDB["units"]["enUS"][164503]="[KC] Crusaders found"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164503]=nil end
pfDB["units"]["zhCN"][164503]="[KC] 发现十字军"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164503]=nil end
pfDB["units"]["enUS"][164505]="[KC] Trogg Idol"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164505]=nil end
pfDB["units"]["zhCN"][164505]="[KC] 穴居人神像"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164505]=nil end
pfDB["units"]["enUS"][164506]="[KC] Miners Found"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164506]=nil end
pfDB["units"]["zhCN"][164506]="[KC] 发现矿工"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164506]=nil end
pfDB["units"]["enUS"][164507]="[KC] Beldred's Potion"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164507]=nil end
pfDB["units"]["zhCN"][164507]="[KC] 贝尔德雷德的药水"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164507]=nil end
pfDB["units"]["enUS"][164508]="[KC] Elven Magic"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164508]=nil end
pfDB["units"]["zhCN"][164508]="[KC] 精灵魔法"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164508]=nil end
pfDB["units"]["enUS"][164509]="[KC] Sweet Sweet Patience"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164509]=nil end
pfDB["units"]["zhCN"][164509]="[KC] 甜蜜的耐心"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164509]=nil end
pfDB["units"]["enUS"][164511]="[KC] ideals are poison"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164511]=nil end
pfDB["units"]["zhCN"][164511]="[KC] 理想是毒药"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164511]=nil end
pfDB["units"]["enUS"][164513]="[KC] ealdmaine caverns"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164513]=nil end
pfDB["units"]["zhCN"][164513]="[KC] 埃尔德梅恩洞穴"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164513]=nil end
pfDB["units"]["enUS"][164515]="[KC] Scaidern Village"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164515]=nil end
pfDB["units"]["zhCN"][164515]="[KC] 斯凯德恩村"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164515]=nil end
pfDB["units"]["enUS"][164516]="[KC] Galdaern Village"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164516]=nil end
pfDB["units"]["zhCN"][164516]="[KC] 加尔达恩村"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164516]=nil end
pfDB["units"]["enUS"][164519]="[KC] They Grabbed Ankle"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164519]=nil end
pfDB["units"]["zhCN"][164519]="[KC] 他们抓住了脚踝"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164519]=nil end
pfDB["units"]["enUS"][164520]="[TG] The Kobols Have Her"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164520]=nil end
pfDB["units"]["zhCN"][164520]="[TG] 狗头人抓走了她"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164520]=nil end
pfDB["units"]["enUS"][164521]="[KC] Arathels Camp"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164521]=nil end
pfDB["units"]["zhCN"][164521]="[KC] 阿拉瑟尔的营地"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164521]=nil end
pfDB["units"]["enUS"][164524]="[KC] Chambers of Erdaya entered"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164524]=nil end
pfDB["units"]["zhCN"][164524]="[KC] 进入埃尔达亚之室"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164524]=nil end
pfDB["units"]["enUS"][164525]="[KC] Those Who Fled"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164525]=nil end
pfDB["units"]["zhCN"][164525]="[KC] 逃亡者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164525]=nil end
pfDB["units"]["enUS"][164526]="[KC] Destroy Watchtower"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164526]=nil end
pfDB["units"]["zhCN"][164526]="[KC] 摧毁瞭望塔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164526]=nil end
pfDB["units"]["enUS"][164530]="[KC] Scadeald Dance discovered"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164530]=nil end
pfDB["units"]["zhCN"][164530]="[KC] 发现斯卡德舞蹈"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164530]=nil end
pfDB["units"]["enUS"][164533]="[KC] Bishop Beorn"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164533]=nil end
pfDB["units"]["zhCN"][164533]="[KC] 贝奥恩主教"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164533]=nil end
pfDB["units"]["enUS"][164534]="[KC] Patriarch Khazemil"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164534]=nil end
pfDB["units"]["zhCN"][164534]="[KC] 卡泽米尔族长"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164534]=nil end
pfDB["units"]["enUS"][164556]="Confessor Mourn"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164556]=nil end
pfDB["units"]["zhCN"][164556]="忏悔者莫恩"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164556]=nil end
pfDB["units"]["enUS"][164557]="Blackrock Worg"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164557]=nil end
pfDB["units"]["zhCN"][164557]="黑石座狼"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164557]=nil end
pfDB["units"]["enUS"][164567]="Frostmane Mystic"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164567]=nil end
pfDB["units"]["zhCN"][164567]="霜鬃秘法师"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164567]=nil end
pfDB["units"]["enUS"][164589]="Mother"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164589]=nil end
pfDB["units"]["zhCN"][164589]="母亲"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164589]=nil end
pfDB["units"]["enUS"][164593]="Aisling"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164593]=nil end
pfDB["units"]["zhCN"][164593]="艾什琳"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164593]=nil end
pfCoA.npcAliases[164593]={"艾斯林"}
pfDB["units"]["enUS"][164594]="Ann"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164594]=nil end
pfDB["units"]["zhCN"][164594]="安"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164594]=nil end
pfDB["units"]["enUS"][164595]="Zelda"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164595]=nil end
pfDB["units"]["zhCN"][164595]="泽尔达"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164595]=nil end
pfCoA.npcAliases[164595]={"塞尔达"}
pfDB["units"]["enUS"][164596]="Hilda"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164596]=nil end
pfDB["units"]["zhCN"][164596]="希尔达"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164596]=nil end
pfDB["units"]["enUS"][164597]="Cathal"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164597]=nil end
pfDB["units"]["zhCN"][164597]="卡塔尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164597]=nil end
pfDB["units"]["enUS"][164598]="Cardinal Royce"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164598]=nil end
pfDB["units"]["zhCN"][164598]="罗伊斯枢机主教"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164598]=nil end
pfDB["units"]["enUS"][164599]="Sickly Slime"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164599]=nil end
pfDB["units"]["zhCN"][164599]="病态软泥"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164599]=nil end
pfDB["units"]["enUS"][164638]="Morik Runaferro"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164638]=nil end
pfDB["units"]["zhCN"][164638]="莫里克·符文铁"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164638]=nil end
pfDB["units"]["enUS"][164806]="Anzuldin, Leopard Loa"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164806]=nil end
pfDB["units"]["zhCN"][164806]="安祖尔丁，豹洛阿"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164806]=nil end
pfDB["units"]["enUS"][164897]="Scadeald Doe"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164897]=nil end
pfDB["units"]["zhCN"][164897]="斯卡德雌鹿"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164897]=nil end
pfDB["units"]["enUS"][164898]="Scadeald Stag"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164898]=nil end
pfDB["units"]["zhCN"][164898]="斯卡德雄鹿"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164898]=nil end
pfDB["units"]["enUS"][164910]="Sir Aidan Alpen"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164910]=nil end
pfDB["units"]["zhCN"][164910]="艾丹·阿尔彭爵士"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164910]=nil end
pfDB["units"]["enUS"][164911]="Sir Kellen Wildash"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164911]=nil end
pfDB["units"]["zhCN"][164911]="凯伦·野梣爵士"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164911]=nil end
pfDB["units"]["enUS"][164916]="Tzania, High Traitor"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164916]=nil end
pfDB["units"]["zhCN"][164916]="坦齐娅，高阶叛徒"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164916]=nil end
pfDB["units"]["enUS"][164943]="Lamar Ryback"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164943]=nil end
pfDB["units"]["zhCN"][164943]="拉马尔·雷巴克"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164943]=nil end
pfDB["units"]["enUS"][164944]="Possessed Crow"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164944]=nil end
pfDB["units"]["zhCN"][164944]="被附身的乌鸦"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164944]=nil end
pfDB["units"]["enUS"][164949]="Creepy Cow"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164949]=nil end
pfDB["units"]["zhCN"][164949]="诡异的奶牛"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164949]=nil end
pfDB["units"]["enUS"][164976]="Priestess Yoveatryd"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164976]=nil end
pfDB["units"]["zhCN"][164976]="女祭司约维亚特里德"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164976]=nil end
pfDB["units"]["enUS"][164979]="Mountaineer Gramgir"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164979]=nil end
pfDB["units"]["zhCN"][164979]="山地人格拉姆吉尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164979]=nil end
pfDB["units"]["enUS"][164980]="Guard Thair Spada"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164980]=nil end
pfDB["units"]["zhCN"][164980]="卫兵泰尔·斯帕达"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164980]=nil end
pfDB["units"]["enUS"][164981]="Baldur"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164981]=nil end
pfDB["units"]["zhCN"][164981]="巴尔德"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164981]=nil end
pfDB["units"]["enUS"][164994]="Brother Aldren"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164994]=nil end
pfDB["units"]["zhCN"][164994]="奥尔德伦修士"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164994]=nil end
pfDB["units"]["enUS"][164995]="Paladin Abigail"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164995]=nil end
pfDB["units"]["zhCN"][164995]="圣骑士阿比盖尔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164995]=nil end
pfDB["units"]["enUS"][164996]="Samuel Crowe"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164996]=nil end
pfDB["units"]["zhCN"][164996]="塞缪尔·克罗"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164996]=nil end
pfDB["units"]["enUS"][164997]="Fallen Crusader"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164997]=nil end
pfDB["units"]["zhCN"][164997]="堕落的十字军"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164997]=nil end
pfDB["units"]["enUS"][164998]="Ergrain Tattersail"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][164998]=nil end
pfDB["units"]["zhCN"][164998]="埃尔格兰·破帆"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164998]=nil end
pfCoA.npcAliases[164998]={"埃尔格兰·破尾"}
pfDB["units"]["enUS"][165502]="[KC] Well inspected"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][165502]=nil end
pfDB["units"]["zhCN"][165502]="[KC] 检查完毕"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][165502]=nil end
pfDB["units"]["enUS"][165503]="Yak Dung"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][165503]=nil end
pfDB["units"]["zhCN"][165503]="牦牛粪"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][165503]=nil end
pfDB["units"]["enUS"][165513]="Smart Tank"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][165513]=nil end
pfDB["units"]["zhCN"][165513]="智能坦克"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][165513]=nil end
pfDB["units"]["enUS"][165516]="[KC] Clue inspected"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][165516]=nil end
pfDB["units"]["zhCN"][165516]="[KC] 检查线索"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][165516]=nil end
pfDB["units"]["enUS"][165517]="[KC] Blackfathom Hold discovered"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][165517]=nil end
pfDB["units"]["zhCN"][165517]="[KC] 发现黑深渊要塞"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][165517]=nil end
pfDB["units"]["enUS"][165518]="[KC] Orders heard"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][165518]=nil end
pfDB["units"]["zhCN"][165518]="[KC] 听到命令"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][165518]=nil end
pfDB["units"]["enUS"][262704]="The Deceiver's Presence"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][262704]=nil end
pfDB["units"]["zhCN"][262704]="欺诈者的化身"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][262704]=nil end
pfDB["units"]["enUS"][362704]="The Deceiver's Presence"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][362704]=nil end
pfDB["units"]["zhCN"][362704]="欺诈者的化身"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][362704]=nil end
pfDB["units"]["enUS"][445303]="Learn Novice Riding Credit"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][445303]=nil end
pfDB["units"]["zhCN"][445303]="学习初级骑术信用"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][445303]=nil end
pfDB["units"]["enUS"][445304]="Furious Gilded Treant Pacified Credit"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][445304]=nil end
pfDB["units"]["zhCN"][445304]="狂怒的鎏金树人安抚计数"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][445304]=nil end
pfDB["units"]["enUS"][776785]="Hank Dullahan"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][776785]=nil end
pfDB["units"]["zhCN"][776785]="汉克·杜拉汉"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][776785]=nil end
pfDB["units"]["enUS"][9312001]="Fizzlebolt Gearwhistle"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][9312001]=nil end
pfDB["units"]["zhCN"][9312001]="菲兹尔博尔特·齿轮哨"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][9312001]=nil end
pfDB["units"]["enUS"][9312002]="Grizzik Scrapsnatch"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][9312002]=nil end
pfDB["units"]["zhCN"][9312002]="格里兹克·拾荒者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][9312002]=nil end
pfDB["units"]["enUS"][9312003]="Haywire Lootbot Prototype"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][9312003]=nil end
pfDB["units"]["zhCN"][9312003]="失控拾取机器人原型机"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][9312003]=nil end
pfDB["units"]["enUS"][9916113]="Torvald Greyfeather"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][9916113]=nil end
pfDB["units"]["zhCN"][9916113]="托瓦尔德·灰羽"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][9916113]=nil end
pfDB["units"]["enUS"][9916114]="Zul'khar"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][9916114]=nil end
pfDB["units"]["zhCN"][9916114]="祖尔卡"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][9916114]=nil end
pfDB["units"]["enUS"][9916222]="Stormfang"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][9916222]=nil end
pfDB["units"]["zhCN"][9916222]="风暴之牙"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][9916222]=nil end
pfDB["units"]["enUS"][9916223]="Vaelthara"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][9916223]=nil end
pfDB["units"]["zhCN"][9916223]="瓦尔莎拉"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][9916223]=nil end
pfDB["units"]["enUS"][9916224]="Nytharos"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][9916224]=nil end
pfDB["units"]["zhCN"][9916224]="尼萨罗斯"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][9916224]=nil end
pfDB["units"]["enUS"][9920210]="[KC] Logs tossed into the fire"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][9920210]=nil end
pfDB["units"]["zhCN"][9920210]="[KC] 木头扔进火里"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][9920210]=nil end
pfDB["units"]["enUS"][9920211]="Ealdmaine Caverns Quest Offer"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][9920211]=nil end
pfDB["units"]["zhCN"][9920211]="埃尔德梅恩洞穴任务提供者"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][9920211]=nil end

-- Brand-new CoA Objects (enUS + unified zhCN)
pfDB["objects"]["enUS"][422000]="Outlaw's Contract Board"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][422000]=nil end
pfDB["objects"]["zhCN"][422000]="亡命徒契约板"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][422000]=nil end
pfDB["objects"]["enUS"][1804480]="Outlaw's Contract Board"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][1804480]=nil end
pfDB["objects"]["zhCN"][1804480]="亡命徒契约板"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][1804480]=nil end
pfDB["objects"]["enUS"][2300631]="Weapon Crate"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300631]=nil end
pfDB["objects"]["zhCN"][2300631]="武器箱"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300631]=nil end
pfDB["objects"]["enUS"][2300632]="Arathon's Journal"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300632]=nil end
pfDB["objects"]["zhCN"][2300632]="阿拉松的日志"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300632]=nil end
pfDB["objects"]["enUS"][2300633]="Trogg Idol"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300633]=nil end
pfDB["objects"]["zhCN"][2300633]="穴居人神像"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300633]=nil end
pfDB["objects"]["enUS"][2300635]="Stolen Goods"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300635]=nil end
pfDB["objects"]["zhCN"][2300635]="赃物"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300635]=nil end
pfDB["objects"]["enUS"][2300636]="Hookweed"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300636]=nil end
pfDB["objects"]["zhCN"][2300636]="钩草"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300636]=nil end
pfDB["objects"]["enUS"][2300640]="Dunshire Wheat"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300640]=nil end
pfDB["objects"]["zhCN"][2300640]="邓郡小麦"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300640]=nil end
pfDB["objects"]["enUS"][2300642]="Dunshire Eggs"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300642]=nil end
pfDB["objects"]["zhCN"][2300642]="邓郡鸡蛋"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300642]=nil end
pfDB["objects"]["enUS"][2300643]="Kisswind Cow Milk"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300643]=nil end
pfDB["objects"]["zhCN"][2300643]="吻风牛奶"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300643]=nil end
pfDB["objects"]["enUS"][2300644]="Elven Medallion of the Sanctuary"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300644]=nil end
pfDB["objects"]["zhCN"][2300644]="圣所的精灵徽章"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300644]=nil end
pfDB["objects"]["enUS"][2300656]="Cage"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300656]=nil end
pfDB["objects"]["zhCN"][2300656]="牢笼"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300656]=nil end
pfDB["objects"]["enUS"][2300657]="Niche"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300657]=nil end
pfDB["objects"]["zhCN"][2300657]="壁龛"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300657]=nil end
pfDB["objects"]["enUS"][2300659]="Alanna's Tomb"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300659]=nil end
pfDB["objects"]["zhCN"][2300659]="阿兰娜的坟墓"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300659]=nil end
pfDB["objects"]["enUS"][2300660]="Blackwood Rifts"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300660]=nil end
pfDB["objects"]["zhCN"][2300660]="黑木裂隙"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300660]=nil end
pfDB["objects"]["enUS"][2300661]="First-Aid Supplies"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300661]=nil end
pfDB["objects"]["zhCN"][2300661]="急救物资"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300661]=nil end
pfDB["objects"]["enUS"][2300663]="Graysky Guard Insignia"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300663]=nil end
pfDB["objects"]["zhCN"][2300663]="灰空卫队徽章"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300663]=nil end
pfDB["objects"]["enUS"][2300664]="Medical Supplies"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300664]=nil end
pfDB["objects"]["zhCN"][2300664]="医疗物资"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300664]=nil end
pfDB["objects"]["enUS"][2300665]="Kharadol Blunderbuss"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300665]=nil end
pfDB["objects"]["zhCN"][2300665]="卡拉多尔的大口径火枪"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300665]=nil end
pfDB["objects"]["enUS"][2300666]="Guard's Ammunition"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300666]=nil end
pfDB["objects"]["zhCN"][2300666]="卫兵的弹药"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300666]=nil end
pfDB["objects"]["enUS"][2300669]="Nest"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300669]=nil end
pfDB["objects"]["zhCN"][2300669]="巢穴"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300669]=nil end
pfDB["objects"]["enUS"][2300670]="Gryphon Feather"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300670]=nil end
pfDB["objects"]["zhCN"][2300670]="狮鹫羽毛"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300670]=nil end
pfDB["objects"]["enUS"][2300683]="Fresh Mold"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300683]=nil end
pfDB["objects"]["zhCN"][2300683]="新鲜霉菌"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300683]=nil end
pfDB["objects"]["enUS"][2300684]="Catapult"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300684]=nil end
pfDB["objects"]["zhCN"][2300684]="投石车"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300684]=nil end
pfDB["objects"]["enUS"][2300686]="Belorita"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300686]=nil end
pfDB["objects"]["zhCN"][2300686]="贝洛丽塔"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300686]=nil end
pfDB["objects"]["enUS"][2300687]="Demonic Crystal"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300687]=nil end
pfDB["objects"]["zhCN"][2300687]="恶魔水晶"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300687]=nil end
pfDB["objects"]["enUS"][2300689]="Carden's Diary"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300689]=nil end
pfDB["objects"]["zhCN"][2300689]="卡登的日记"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300689]=nil end
pfDB["objects"]["enUS"][2300690]="Enchanted Gilded Vale Pinecone"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300690]=nil end
pfDB["objects"]["zhCN"][2300690]="附魔镀金谷松果"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300690]=nil end
pfDB["objects"]["enUS"][2300691]="Ealdir Runic Pebble"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300691]=nil end
pfDB["objects"]["zhCN"][2300691]="艾尔迪尔符文卵石"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300691]=nil end
pfDB["objects"]["enUS"][2300693]="Bone Amulet"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300693]=nil end
pfDB["objects"]["zhCN"][2300693]="骨制护符"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300693]=nil end
pfDB["objects"]["enUS"][2300695]="Grimoire of Morgwena"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300695]=nil end
pfDB["objects"]["zhCN"][2300695]="莫格温娜的魔典"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300695]=nil end
pfDB["objects"]["enUS"][2300699]="Glass Breach"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300699]=nil end
pfDB["objects"]["zhCN"][2300699]="玻璃裂口"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300699]=nil end
pfDB["objects"]["enUS"][2300700]="Metantenna Part"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300700]=nil end
pfDB["objects"]["zhCN"][2300700]="元天线部件"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300700]=nil end
pfDB["objects"]["enUS"][2300701]="Metantenna Part"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300701]=nil end
pfDB["objects"]["zhCN"][2300701]="元天线部件"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300701]=nil end
pfDB["objects"]["enUS"][2300702]="Metantenna Part"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300702]=nil end
pfDB["objects"]["zhCN"][2300702]="元天线部件"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300702]=nil end
pfDB["objects"]["enUS"][2300703]="Metantenna Part"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300703]=nil end
pfDB["objects"]["zhCN"][2300703]="元天线部件"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300703]=nil end
pfDB["objects"]["enUS"][2300704]="Metantenna Part"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300704]=nil end
pfDB["objects"]["zhCN"][2300704]="元天线部件"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300704]=nil end
pfDB["objects"]["enUS"][2300705]="Metantenna Part"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300705]=nil end
pfDB["objects"]["zhCN"][2300705]="元天线部件"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300705]=nil end
pfDB["objects"]["enUS"][2300706]="Metantenna Part"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300706]=nil end
pfDB["objects"]["zhCN"][2300706]="元天线部件"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300706]=nil end
pfDB["objects"]["enUS"][2300708]="Gryphon Eggs"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300708]=nil end
pfDB["objects"]["zhCN"][2300708]="狮鹫蛋"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300708]=nil end
pfDB["objects"]["enUS"][2300709]="Horde Supplies"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300709]=nil end
pfDB["objects"]["zhCN"][2300709]="部落补给品"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300709]=nil end
pfDB["objects"]["enUS"][2300710]="Weed"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300710]=nil end
pfDB["objects"]["zhCN"][2300710]="杂草"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300710]=nil end
pfDB["objects"]["enUS"][2300711]="Snow Pile"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300711]=nil end
pfDB["objects"]["zhCN"][2300711]="雪堆"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300711]=nil end
pfDB["objects"]["enUS"][2300712]="Weed"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300712]=nil end
pfDB["objects"]["zhCN"][2300712]="杂草"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300712]=nil end
pfDB["objects"]["enUS"][2300713]="Snow Pile"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300713]=nil end
pfDB["objects"]["zhCN"][2300713]="雪堆"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300713]=nil end
pfDB["objects"]["enUS"][2300714]="Pile of Stumps"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300714]=nil end
pfDB["objects"]["zhCN"][2300714]="一堆树桩"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300714]=nil end
pfDB["objects"]["enUS"][2300715]="The Three Sisters"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300715]=nil end
pfDB["objects"]["zhCN"][2300715]="三姐妹"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300715]=nil end
pfDB["objects"]["enUS"][2300716]="WANTED!"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300716]=nil end
pfDB["objects"]["zhCN"][2300716]="通缉！"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300716]=nil end
pfDB["objects"]["enUS"][2300717]="Incense Brazier"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300717]=nil end
pfDB["objects"]["zhCN"][2300717]="熏香火盆"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300717]=nil end
pfDB["objects"]["enUS"][2300718]="Incense Brazier"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300718]=nil end
pfDB["objects"]["zhCN"][2300718]="熏香火盆"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300718]=nil end
pfDB["objects"]["enUS"][2300807]="Kharadol Blunderbuss"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300807]=nil end
pfDB["objects"]["zhCN"][2300807]="卡拉多尔的大口径火枪"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300807]=nil end
pfDB["objects"]["enUS"][2301662]="Old Tank Modules"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2301662]=nil end
pfDB["objects"]["zhCN"][2301662]="旧坦克模块"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2301662]=nil end
pfDB["objects"]["enUS"][2301663]="Rotary Gyro-gnomic Component"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2301663]=nil end
pfDB["objects"]["zhCN"][2301663]="旋转侏儒陀螺组件"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2301663]=nil end
pfDB["objects"]["enUS"][2302000]="Dark Sorcery Puzzle"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2302000]=nil end
pfDB["objects"]["zhCN"][2302000]="黑暗巫术谜题"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2302000]=nil end
pfDB["objects"]["enUS"][2302001]="Dark Sorcery Clock"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2302001]=nil end
pfDB["objects"]["zhCN"][2302001]="黑暗巫术时钟"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2302001]=nil end
pfDB["objects"]["enUS"][2302002]="Dark Sorcery Orb"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2302002]=nil end
pfDB["objects"]["zhCN"][2302002]="黑暗巫术宝珠"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2302002]=nil end
pfDB["objects"]["enUS"][2302003]="Dark Sorcery Totem"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2302003]=nil end
pfDB["objects"]["zhCN"][2302003]="黑暗巫术图腾"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2302003]=nil end
pfDB["objects"]["enUS"][2302004]="Dark Sorcery Tile I"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2302004]=nil end
pfDB["objects"]["zhCN"][2302004]="黑暗巫术石板 I"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2302004]=nil end
pfDB["objects"]["enUS"][2302005]="Dark Sorcery Tile II"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2302005]=nil end
pfDB["objects"]["zhCN"][2302005]="黑暗巫术石板 II"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2302005]=nil end
pfDB["objects"]["enUS"][2302010]="Guild Missive"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2302010]=nil end
pfDB["objects"]["zhCN"][2302010]="公会信函"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2302010]=nil end
pfDB["objects"]["enUS"][2302011]="Encrypted Missive"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2302011]=nil end
pfDB["objects"]["zhCN"][2302011]="加密信函"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2302011]=nil end
pfDB["objects"]["enUS"][2310423]="Trapdoor"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2310423]=nil end
pfDB["objects"]["zhCN"][2310423]="暗门"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2310423]=nil end
pfDB["objects"]["enUS"][2310431]="Martha Argos Gravestone"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2310431]=nil end
pfDB["objects"]["zhCN"][2310431]="玛莎·阿戈斯墓碑"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2310431]=nil end
pfDB["objects"]["enUS"][2310432]="Snowmirror Flower"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2310432]=nil end
pfDB["objects"]["zhCN"][2310432]="雪镜花"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2310432]=nil end
pfDB["objects"]["enUS"][2310433]="Dark Moss"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2310433]=nil end
pfDB["objects"]["zhCN"][2310433]="暗苔"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2310433]=nil end
pfDB["objects"]["enUS"][9312001]="Discarded Prototype"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][9312001]=nil end
pfDB["objects"]["zhCN"][9312001]="被丢弃的原型机"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][9312001]=nil end
pfDB["objects"]["enUS"][9312002]="Volatile Fuel Canister"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][9312002]=nil end
pfDB["objects"]["zhCN"][9312002]="易挥发燃料罐"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][9312002]=nil end

-- Brand-new CoA Items (enUS + unified zhCN)
pfDB["items"]["enUS"][559850]="Lord Darengar's Seal"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559850]=nil end
pfDB["items"]["zhCN"][559850]="达伦加尔领主的印章"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559850]=nil end
pfDB["items"]["enUS"][559851]="Arathon's Journal"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559851]=nil end
pfDB["items"]["zhCN"][559851]="阿拉松的日志"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559851]=nil end
pfDB["items"]["enUS"][559852]="Notes: \"Agreement with Arathon Darengar\""; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559852]=nil end
pfDB["items"]["zhCN"][559852]="笔记：“与阿拉松·达伦加尔的协议”"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559852]=nil end
pfDB["items"]["enUS"][559853]="Golar Goods"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559853]=nil end
pfDB["items"]["zhCN"][559853]="戈拉尔货物"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559853]=nil end
pfDB["items"]["enUS"][559854]="Trogg Idol"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559854]=nil end
pfDB["items"]["zhCN"][559854]="穴居人神像"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559854]=nil end
pfDB["items"]["enUS"][559855]="Stolen Goods"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559855]=nil end
pfDB["items"]["zhCN"][559855]="赃物"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559855]=nil end
pfDB["items"]["enUS"][559856]="Hookweed"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559856]=nil end
pfDB["items"]["zhCN"][559856]="钩草"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559856]=nil end
pfDB["items"]["enUS"][559857]="Flask"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559857]=nil end
pfDB["items"]["zhCN"][559857]="药瓶"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559857]=nil end
pfDB["items"]["enUS"][559858]="Empty Flask"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559858]=nil end
pfDB["items"]["zhCN"][559858]="空药瓶"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559858]=nil end
pfDB["items"]["enUS"][559859]="Fey Dust"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559859]=nil end
pfDB["items"]["zhCN"][559859]="妖精之尘"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559859]=nil end
pfDB["items"]["enUS"][559860]="Beldred's Potion"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559860]=nil end
pfDB["items"]["zhCN"][559860]="贝尔德雷德的药水"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559860]=nil end
pfDB["items"]["enUS"][559861]="Dunshire Wheat"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559861]=nil end
pfDB["items"]["zhCN"][559861]="邓郡小麦"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559861]=nil end
pfDB["items"]["enUS"][559862]="Very Fine and Smooth Flour"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559862]=nil end
pfDB["items"]["zhCN"][559862]="极细滑面粉"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559862]=nil end
pfDB["items"]["enUS"][559863]="Windswept Sheep Milk"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559863]=nil end
pfDB["items"]["zhCN"][559863]="风袭羊奶"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559863]=nil end
pfDB["items"]["enUS"][559864]="Windswept Cow Milk"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559864]=nil end
pfDB["items"]["zhCN"][559864]="风袭牛奶"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559864]=nil end
pfDB["items"]["enUS"][559865]="Dunshire Egg"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559865]=nil end
pfDB["items"]["zhCN"][559865]="邓希尔鸡蛋"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559865]=nil end
pfDB["items"]["enUS"][559870]="Elven Medallion of the Sanctuary"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559870]=nil end
pfDB["items"]["zhCN"][559870]="圣所的精灵徽章"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559870]=nil end
pfDB["items"]["enUS"][559871]="Cargo"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559871]=nil end
pfDB["items"]["zhCN"][559871]="货物"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559871]=nil end
pfDB["items"]["enUS"][559872]="Scadeald Bear Pelt"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559872]=nil end
pfDB["items"]["zhCN"][559872]="斯卡德熊皮"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559872]=nil end
pfDB["items"]["enUS"][559873]="Cragarn's Head"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559873]=nil end
pfDB["items"]["zhCN"][559873]="克拉加恩的头颅"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559873]=nil end
pfDB["items"]["enUS"][559874]="Cairn's Cage Key"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559874]=nil end
pfDB["items"]["zhCN"][559874]="凯恩的笼子钥匙"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559874]=nil end
pfDB["items"]["enUS"][559875]="Abellon's Necklace"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559875]=nil end
pfDB["items"]["zhCN"][559875]="阿贝隆的项链"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559875]=nil end
pfDB["items"]["enUS"][559876]="Abellon's Keepsake"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559876]=nil end
pfDB["items"]["zhCN"][559876]="阿贝隆的纪念品"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559876]=nil end
pfDB["items"]["enUS"][559877]="Swiftwater Trout"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559877]=nil end
pfDB["items"]["zhCN"][559877]="激流鳟鱼"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559877]=nil end
pfDB["items"]["enUS"][559878]="Roll of Thick Bandage"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559878]=nil end
pfDB["items"]["zhCN"][559878]="一卷厚绷带"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559878]=nil end
pfDB["items"]["enUS"][559879]="Graysky Guard Insignia"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559879]=nil end
pfDB["items"]["zhCN"][559879]="灰空卫队徽章"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559879]=nil end
pfDB["items"]["enUS"][559880]="Zuramunda Master Key"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559880]=nil end
pfDB["items"]["zhCN"][559880]="祖拉蒙达万能钥匙"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559880]=nil end
pfDB["items"]["enUS"][559881]="Agramor's Head"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559881]=nil end
pfDB["items"]["zhCN"][559881]="阿格拉莫尔的头颅"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559881]=nil end
pfDB["items"]["enUS"][559883]="Medical Supplies"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559883]=nil end
pfDB["items"]["zhCN"][559883]="医疗物资"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559883]=nil end
pfDB["items"]["enUS"][559884]="Kharadol Blunderbuss"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559884]=nil end
pfDB["items"]["zhCN"][559884]="卡拉多尔的大口径火枪"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559884]=nil end
pfDB["items"]["enUS"][559885]="Guard Ammunition"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559885]=nil end
pfDB["items"]["zhCN"][559885]="卫兵弹药"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559885]=nil end
pfDB["items"]["enUS"][559886]="Torch"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559886]=nil end
pfDB["items"]["zhCN"][559886]="火炬"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559886]=nil end
pfDB["items"]["enUS"][559887]="Rallagh's Head, Chieftain of Scaidern"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559887]=nil end
pfDB["items"]["zhCN"][559887]="拉格的首级，斯卡德恩酋长"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559887]=nil end
pfDB["items"]["enUS"][559888]="Handwritten Orders of the Druids"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559888]=nil end
pfDB["items"]["zhCN"][559888]="德鲁伊的手写命令"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559888]=nil end
pfDB["items"]["enUS"][559889]="Thornad's Head, Chieftain of Galdearn"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559889]=nil end
pfDB["items"]["zhCN"][559889]="索纳德的首级，加尔达恩酋长"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559889]=nil end
pfDB["items"]["enUS"][559890]="Daumor Boar Meat"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559890]=nil end
pfDB["items"]["zhCN"][559890]="道莫尔野猪肉"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559890]=nil end
pfDB["items"]["enUS"][559891]="Gryphon Feather"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559891]=nil end
pfDB["items"]["zhCN"][559891]="狮鹫羽毛"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559891]=nil end
pfDB["items"]["enUS"][559892]="Food for Ralda"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559892]=nil end
pfDB["items"]["zhCN"][559892]="给拉尔达的食物"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559892]=nil end
pfDB["items"]["enUS"][559893]="Windswept Milk Bucket"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559893]=nil end
pfDB["items"]["zhCN"][559893]="风袭奶桶"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559893]=nil end
pfDB["items"]["enUS"][559894]="Fresh Mold"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559894]=nil end
pfDB["items"]["zhCN"][559894]="新鲜霉菌"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559894]=nil end
pfDB["items"]["enUS"][559895]="Bundle of Windswept Wool"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559895]=nil end
pfDB["items"]["zhCN"][559895]="一捆风袭羊毛"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559895]=nil end
pfDB["items"]["enUS"][559896]="Arathel's Explosives"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559896]=nil end
pfDB["items"]["zhCN"][559896]="阿拉瑟尔的炸药"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559896]=nil end
pfDB["items"]["enUS"][559897]="Yak Meat"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559897]=nil end
pfDB["items"]["zhCN"][559897]="牦牛肉"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559897]=nil end
pfDB["items"]["enUS"][559898]="Amphora"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559898]=nil end
pfDB["items"]["zhCN"][559898]="双耳陶罐"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559898]=nil end
pfDB["items"]["enUS"][559903]="Belorita"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559903]=nil end
pfDB["items"]["zhCN"][559903]="贝洛丽塔"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559903]=nil end
pfDB["items"]["enUS"][559904]="Magic Crystal of the Namarien Sanctuary"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559904]=nil end
pfDB["items"]["zhCN"][559904]="纳玛瑞恩圣所的魔法水晶"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559904]=nil end
pfDB["items"]["enUS"][559905]="Druidic Amber"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559905]=nil end
pfDB["items"]["zhCN"][559905]="德鲁伊琥珀"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559905]=nil end
pfDB["items"]["enUS"][559906]="Blessed Golden Seed"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559906]=nil end
pfDB["items"]["zhCN"][559906]="受祝福的金色种子"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559906]=nil end
pfDB["items"]["enUS"][559907]="Enchanted Gilded Vale Pinecone"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559907]=nil end
pfDB["items"]["zhCN"][559907]="附魔镀金谷松果"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559907]=nil end
pfDB["items"]["enUS"][559908]="Celedorn's Enchanted Bread"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559908]=nil end
pfDB["items"]["zhCN"][559908]="塞勒多恩的附魔面包"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559908]=nil end
pfDB["items"]["enUS"][559909]="Laurelin's Explosive Charges"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559909]=nil end
pfDB["items"]["zhCN"][559909]="劳瑞林的炸药包"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559909]=nil end
pfDB["items"]["enUS"][559910]="Ealdir Runic Pebble"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559910]=nil end
pfDB["items"]["zhCN"][559910]="艾尔迪尔符文卵石"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559910]=nil end
pfDB["items"]["enUS"][559911]="Telperion's Feline Amulet"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559911]=nil end
pfDB["items"]["zhCN"][559911]="泰尔佩瑞昂的猫形护符"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559911]=nil end
pfDB["items"]["enUS"][559913]="Bone Amulet"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559913]=nil end
pfDB["items"]["zhCN"][559913]="骨制护符"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559913]=nil end
pfDB["items"]["enUS"][559914]="Blessed Bone Amulet"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559914]=nil end
pfDB["items"]["zhCN"][559914]="受祝福的骨制护符"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559914]=nil end
pfDB["items"]["enUS"][559915]="Deirdre's Special Venom"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559915]=nil end
pfDB["items"]["zhCN"][559915]="黛尔德丽的特制毒液"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559915]=nil end
pfDB["items"]["enUS"][559916]="Serenya's Poisoned Snack"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559916]=nil end
pfDB["items"]["zhCN"][559916]="瑟蕾妮娅的下毒点心"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559916]=nil end
pfDB["items"]["enUS"][559917]="Graysky Regent Ring"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559917]=nil end
pfDB["items"]["zhCN"][559917]="灰空摄政戒指"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559917]=nil end
pfDB["items"]["enUS"][559918]="Bone Amulet Manipulated"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559918]=nil end
pfDB["items"]["zhCN"][559918]="被操控的骨制护符"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559918]=nil end
pfDB["items"]["enUS"][559919]="Morwena's Grimoire"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559919]=nil end
pfDB["items"]["zhCN"][559919]="莫格温娜的魔典"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559919]=nil end
pfDB["items"]["enUS"][559920]="Murloc Spike"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559920]=nil end
pfDB["items"]["zhCN"][559920]="鱼人尖刺"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559920]=nil end
pfDB["items"]["enUS"][559921]="Yak Feed"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559921]=nil end
pfDB["items"]["zhCN"][559921]="牦牛饲料"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559921]=nil end
pfDB["items"]["enUS"][559924]="Metantenna Part"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559924]=nil end
pfDB["items"]["zhCN"][559924]="麦坦泰纳零件"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559924]=nil end
pfDB["items"]["enUS"][559925]="Filled Amphora"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559925]=nil end
pfDB["items"]["zhCN"][559925]="装满的双耳陶罐"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559925]=nil end
pfDB["items"]["enUS"][559926]="Blackrock Battle Plans"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559926]=nil end
pfDB["items"]["zhCN"][559926]="黑石作战计划"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559926]=nil end
pfDB["items"]["enUS"][559927]="Boreos Gryphon Egg"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559927]=nil end
pfDB["items"]["zhCN"][559927]="北风狮鹫蛋"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559927]=nil end
pfDB["items"]["enUS"][559928]="Migbala's Head"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559928]=nil end
pfDB["items"]["zhCN"][559928]="米格巴拉的首级"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559928]=nil end
pfDB["items"]["enUS"][559929]="Spiritual Incense"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559929]=nil end
pfDB["items"]["zhCN"][559929]="灵魂熏香"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559929]=nil end
pfDB["items"]["enUS"][559930]="Wood Log"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559930]=nil end
pfDB["items"]["zhCN"][559930]="原木"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559930]=nil end
pfDB["items"]["enUS"][559931]="Candle of the Unity"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559931]=nil end
pfDB["items"]["zhCN"][559931]="团结蜡烛"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559931]=nil end
pfDB["items"]["enUS"][559932]="Ealdfrost Goat Meat"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559932]=nil end
pfDB["items"]["zhCN"][559932]="埃尔德弗罗斯特山羊肉"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559932]=nil end
pfDB["items"]["enUS"][559935]="Ketheric's Oath Ring"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559935]=nil end
pfDB["items"]["zhCN"][559935]="凯瑟里克的誓约之戒"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559935]=nil end
pfDB["items"]["enUS"][559936]="Dark Sorcery Puzzle"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559936]=nil end
pfDB["items"]["zhCN"][559936]="黑暗巫术谜题"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559936]=nil end
pfDB["items"]["enUS"][559937]="Dark Sorcery Clock"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559937]=nil end
pfDB["items"]["zhCN"][559937]="黑暗巫术时钟"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559937]=nil end
pfDB["items"]["enUS"][559938]="Dark Sorcery Orb"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559938]=nil end
pfDB["items"]["zhCN"][559938]="黑暗巫术宝珠"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559938]=nil end
pfDB["items"]["enUS"][559939]="Dark Sorcery Totem"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559939]=nil end
pfDB["items"]["zhCN"][559939]="黑暗巫术图腾"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559939]=nil end
pfDB["items"]["enUS"][559940]="Dark Sorcery Tile I"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559940]=nil end
pfDB["items"]["zhCN"][559940]="黑暗巫术石板 I"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559940]=nil end
pfDB["items"]["enUS"][559941]="Dark Sorcery Tile II"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559941]=nil end
pfDB["items"]["zhCN"][559941]="黑暗巫术石板 II"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559941]=nil end
pfDB["items"]["enUS"][559942]="Old Tank Modules"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559942]=nil end
pfDB["items"]["zhCN"][559942]="旧坦克模块"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559942]=nil end
pfDB["items"]["enUS"][559943]="Rotary Gyro-gnomic Component"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559943]=nil end
pfDB["items"]["zhCN"][559943]="旋转侏儒陀螺组件"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559943]=nil end
pfDB["items"]["enUS"][559944]="Kazadmere Fish"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559944]=nil end
pfDB["items"]["zhCN"][559944]="卡扎德米尔鱼"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559944]=nil end
pfDB["items"]["enUS"][559953]="Daumor Boar Meat"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559953]=nil end
pfDB["items"]["zhCN"][559953]="道莫尔野猪肉"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559953]=nil end
pfDB["items"]["enUS"][559954]="Almo's Bucket"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559954]=nil end
pfDB["items"]["zhCN"][559954]="阿尔莫的水桶"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559954]=nil end
pfDB["items"]["enUS"][559955]="Shears"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559955]=nil end
pfDB["items"]["zhCN"][559955]="剪刀"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559955]=nil end
pfDB["items"]["enUS"][559956]="Dark Iron Plans"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559956]=nil end
pfDB["items"]["zhCN"][559956]="黑铁计划书"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559956]=nil end
pfDB["items"]["enUS"][559957]="Seal of Anvilmar Senator"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559957]=nil end
pfDB["items"]["zhCN"][559957]="安维玛参议员印章"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559957]=nil end
pfDB["items"]["enUS"][559958]="Elemental Ember"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559958]=nil end
pfDB["items"]["zhCN"][559958]="元素余烬"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559958]=nil end
pfDB["items"]["enUS"][559961]="Hilda's Ointment"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559961]=nil end
pfDB["items"]["zhCN"][559961]="希尔达的药膏"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559961]=nil end
pfDB["items"]["enUS"][559962]="Zelda's Amulet"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][559962]=nil end
pfDB["items"]["zhCN"][559962]="泽尔达的护符"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][559962]=nil end
pfDB["items"]["enUS"][560337]="Fox Heart"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560337]=nil end
pfDB["items"]["zhCN"][560337]="狐狸之心"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560337]=nil end
pfDB["items"]["enUS"][560338]="Bear Teeth"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560338]=nil end
pfDB["items"]["zhCN"][560338]="熊牙"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560338]=nil end
pfDB["items"]["enUS"][560339]="Possessed Crow Eye"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560339]=nil end
pfDB["items"]["zhCN"][560339]="被附身的乌鸦之眼"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560339]=nil end
pfDB["items"]["enUS"][560340]="Hen Remains"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560340]=nil end
pfDB["items"]["zhCN"][560340]="母鸡残骸"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560340]=nil end
pfDB["items"]["enUS"][560341]="Ravia Velmor's Locket"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560341]=nil end
pfDB["items"]["zhCN"][560341]="拉维娅·维尔莫的吊坠"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560341]=nil end
pfDB["items"]["enUS"][560342]="Durghain Golar's Official Request"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560342]=nil end
pfDB["items"]["zhCN"][560342]="杜尔盖恩·戈拉尔的正式请求"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560342]=nil end
pfDB["items"]["enUS"][560343]="Snowsong Flowers"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560343]=nil end
pfDB["items"]["zhCN"][560343]="雪歌花"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560343]=nil end
pfDB["items"]["enUS"][560344]="Enchanted Trinket"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560344]=nil end
pfDB["items"]["zhCN"][560344]="附魔饰品"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560344]=nil end
pfDB["items"]["enUS"][560345]="Frostmane Idol"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560345]=nil end
pfDB["items"]["zhCN"][560345]="霜鬃神像"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560345]=nil end
pfDB["items"]["enUS"][560346]="Beast Meat"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560346]=nil end
pfDB["items"]["zhCN"][560346]="野兽肉"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560346]=nil end
pfDB["items"]["enUS"][560347]="Venison"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560347]=nil end
pfDB["items"]["zhCN"][560347]="鹿肉"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560347]=nil end
pfDB["items"]["enUS"][560348]="Dark Moss"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560348]=nil end
pfDB["items"]["zhCN"][560348]="暗色苔藓"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560348]=nil end
pfDB["items"]["enUS"][560349]="Yak Milk from Nivelarn"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560349]=nil end
pfDB["items"]["zhCN"][560349]="尼弗拉恩的牦牛奶"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560349]=nil end
pfDB["items"]["enUS"][560350]="Gorlin's Scroll"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560350]=nil end
pfDB["items"]["zhCN"][560350]="戈林的卷轴"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560350]=nil end
pfDB["items"]["enUS"][560351]="Flawless Ealdfrost Fox Pelt"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560351]=nil end
pfDB["items"]["zhCN"][560351]="无瑕的艾尔德弗罗斯特狐皮"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560351]=nil end
pfDB["items"]["enUS"][560352]="Wilted Flowers"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560352]=nil end
pfDB["items"]["zhCN"][560352]="枯萎的花"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560352]=nil end
pfDB["items"]["enUS"][560353]="Snowmirror Flower"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560353]=nil end
pfDB["items"]["zhCN"][560353]="雪镜花"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560353]=nil end
pfDB["items"]["enUS"][560354]="Black Warg Pelt"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560354]=nil end
pfDB["items"]["zhCN"][560354]="黑座狼皮"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560354]=nil end
pfDB["items"]["enUS"][560355]="Vaelor's Letter"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560355]=nil end
pfDB["items"]["zhCN"][560355]="瓦洛尔的信"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560355]=nil end
pfDB["items"]["enUS"][560356]="Shadowed Ore"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560356]=nil end
pfDB["items"]["zhCN"][560356]="影蚀矿石"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560356]=nil end
pfDB["items"]["enUS"][560357]="Shadowed Ore Fragment"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][560357]=nil end
pfDB["items"]["zhCN"][560357]="暗影矿石碎片"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][560357]=nil end
pfDB["items"]["enUS"][568525]="Dun Kazad Shotgun"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][568525]=nil end
pfDB["items"]["zhCN"][568525]="丹卡扎德霰弹枪"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][568525]=nil end
pfDB["items"]["enUS"][1009302]="Stormfang Pelt"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][1009302]=nil end
pfDB["items"]["zhCN"][1009302]="风暴之牙毛皮"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][1009302]=nil end
pfDB["items"]["enUS"][1009303]="Scarred Owlcat Pelt"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][1009303]=nil end
pfDB["items"]["zhCN"][1009303]="伤痕累累的枭兽皮"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][1009303]=nil end
pfDB["items"]["enUS"][1009304]="Tide-Warped Hide"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][1009304]=nil end
pfDB["items"]["zhCN"][1009304]="潮汐扭曲的兽皮"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][1009304]=nil end
pfDB["items"]["enUS"][9707001]="Strange Piece of Scrap"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][9707001]=nil end
pfDB["items"]["zhCN"][9707001]="奇怪的废料"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][9707001]=nil end
pfDB["items"]["enUS"][9707002]="Salvaged Gearbox"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][9707002]=nil end
pfDB["items"]["zhCN"][9707002]="回收的齿轮箱"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][9707002]=nil end
pfDB["items"]["enUS"][9707003]="Shredder Power Core"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][9707003]=nil end
pfDB["items"]["zhCN"][9707003]="伐木机动力核心"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][9707003]=nil end
pfDB["items"]["enUS"][9707004]="Volatile Fuel Canister"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][9707004]=nil end
pfDB["items"]["zhCN"][9707004]="易挥发燃料罐"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][9707004]=nil end
pfDB["items"]["enUS"][9707005]="Calibrated Logic Core"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][9707005]=nil end
pfDB["items"]["zhCN"][9707005]="校准逻辑核心"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][9707005]=nil end
pfDB["items"]["enUS"][9707006]="Lootbot Field Remote"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][9707006]=nil end
pfDB["items"]["zhCN"][9707006]="拾取机器人实地遥控器"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][9707006]=nil end
pfDB["items"]["enUS"][9707007]="Field Test Sample"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][9707007]=nil end
pfDB["items"]["zhCN"][9707007]="实地测试样本"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][9707007]=nil end
pfDB["items"]["enUS"][9707008]="Salvage License Application"; if pfDB["items"]["enUS-tbc"] then pfDB["items"]["enUS-tbc"][9707008]=nil end
pfDB["items"]["zhCN"][9707008]="回收许可证申请书"; if pfDB["items"]["zhCN-tbc"] then pfDB["items"]["zhCN-tbc"][9707008]=nil end

-- Objective tracker zhCN translations for new CoA quests (fill-gaps only)
if not pfCoA.textZh["abellon's keepsake buried"] then pfCoA.textZh["abellon's keepsake buried"]="埋葬阿贝隆的遗物" end
if not pfCoA.textZh["access the petitioner's chamber"] then pfCoA.textZh["access the petitioner's chamber"]="进入请愿者厅" end
if not pfCoA.textZh["aisling's blessing"] then pfCoA.textZh["aisling's blessing"]="艾什琳的祝福" end
if not pfCoA.textZh["alanna's tomb discovered"] then pfCoA.textZh["alanna's tomb discovered"]="发现阿兰娜的坟墓" end
if not pfCoA.textZh["altar of the loa found"] then pfCoA.textZh["altar of the loa found"]="找到洛阿祭坛" end
if not pfCoA.textZh["ambush site discovered"] then pfCoA.textZh["ambush site discovered"]="发现伏击地点" end
if not pfCoA.textZh["andraste recruit defeated"] then pfCoA.textZh["andraste recruit defeated"]="击败安德拉斯特新兵" end
if not pfCoA.textZh["ann's blessing"] then pfCoA.textZh["ann's blessing"]="安的祝福" end
if not pfCoA.textZh["anzuldin questioned"] then pfCoA.textZh["anzuldin questioned"]="审问安祖尔丁" end
if not pfCoA.textZh["arathel's camp reached"] then pfCoA.textZh["arathel's camp reached"]="抵达阿拉塞尔的营地" end
if not pfCoA.textZh["baile escada found"] then pfCoA.textZh["baile escada found"]="找到巴列斯卡达" end
if not pfCoA.textZh["baugwolf informed"] then pfCoA.textZh["baugwolf informed"]="通知鲍格沃尔夫" end
if not pfCoA.textZh["beldred's blessing"] then pfCoA.textZh["beldred's blessing"]="贝尔德雷德的祝福" end
if not pfCoA.textZh["beldred's potion tested"] then pfCoA.textZh["beldred's potion tested"]="测试贝尔德雷德的药水" end
if not pfCoA.textZh["beorn informed"] then pfCoA.textZh["beorn informed"]="通知贝奥恩" end
if not pfCoA.textZh["bishop degarn informed"] then pfCoA.textZh["bishop degarn informed"]="通知德加恩主教" end
if not pfCoA.textZh["blackfathom hold discovered"] then pfCoA.textZh["blackfathom hold discovered"]="发现黑暗深渊堡垒" end
if not pfCoA.textZh["blackrock orcs disciplined"] then pfCoA.textZh["blackrock orcs disciplined"]="教训黑石兽人" end
if not pfCoA.textZh["blackwood rifts closed"] then pfCoA.textZh["blackwood rifts closed"]="关闭黑木裂隙" end
if not pfCoA.textZh["blessing of the great stag obtained"] then pfCoA.textZh["blessing of the great stag obtained"]="获得巨鹿的祝福" end
if not pfCoA.textZh["blood elf magisters slain"] then pfCoA.textZh["blood elf magisters slain"]="消灭血精灵魔导师" end
if not pfCoA.textZh["bloodpaw gnoll"] then pfCoA.textZh["bloodpaw gnoll"]="血爪豺狼人" end
if not pfCoA.textZh["braicag heights watchtower destroyed"] then pfCoA.textZh["braicag heights watchtower destroyed"]="摧毁布赖卡格高地哨塔" end
if not pfCoA.textZh["captain amros dhagor informed"] then pfCoA.textZh["captain amros dhagor informed"]="通知阿姆罗斯·达戈尔队长" end
if not pfCoA.textZh["cardinal royce"] then pfCoA.textZh["cardinal royce"]="罗伊斯枢机主教" end
if not pfCoA.textZh["catapults destroyed"] then pfCoA.textZh["catapults destroyed"]="摧毁投石车" end
if not pfCoA.textZh["cellar trapdoor in grandmother's remedy used"] then pfCoA.textZh["cellar trapdoor in grandmother's remedy used"]="使用“祖母的良药”地窖暗门" end
if not pfCoA.textZh["chambers of erdaya entered"] then pfCoA.textZh["chambers of erdaya entered"]="进入厄尔达娅之厅" end
if not pfCoA.textZh["citizens informed"] then pfCoA.textZh["citizens informed"]="通知居民" end
if not pfCoA.textZh["clues analyzed in shadewell cave"] then pfCoA.textZh["clues analyzed in shadewell cave"]="在影井洞穴分析线索" end
if not pfCoA.textZh["clues found"] then pfCoA.textZh["clues found"]="找到线索" end
if not pfCoA.textZh["clues investigated at shadowall falls"] then pfCoA.textZh["clues investigated at shadowall falls"]="在影墙瀑布调查线索" end
if not pfCoA.textZh["clues of the plot gathered"] then pfCoA.textZh["clues of the plot gathered"]="收集阴谋线索" end
if not pfCoA.textZh["confession heard"] then pfCoA.textZh["confession heard"]="聆听忏悔" end
if not pfCoA.textZh["conversation overheard"] then pfCoA.textZh["conversation overheard"]="偷听对话" end
if not pfCoA.textZh["corpse inspected"] then pfCoA.textZh["corpse inspected"]="检查尸体" end
if not pfCoA.textZh["corpses burned"] then pfCoA.textZh["corpses burned"]="焚烧尸体" end
if not pfCoA.textZh["crusaders found"] then pfCoA.textZh["crusaders found"]="找到十字军" end
if not pfCoA.textZh["dalignir interviewed"] then pfCoA.textZh["dalignir interviewed"]="询问达利格尼尔" end
if not pfCoA.textZh["darvin found"] then pfCoA.textZh["darvin found"]="找到达尔文" end
if not pfCoA.textZh["demonic crystals destroyed"] then pfCoA.textZh["demonic crystals destroyed"]="摧毁恶魔水晶" end
if not pfCoA.textZh["destroyed trogg idol"] then pfCoA.textZh["destroyed trogg idol"]="摧毁穴居人神像" end
if not pfCoA.textZh["distribute celedorn's enchanted bread"] then pfCoA.textZh["distribute celedorn's enchanted bread"]="分发塞勒多恩的附魔面包" end
if not pfCoA.textZh["druid investigated"] then pfCoA.textZh["druid investigated"]="调查德鲁伊" end
if not pfCoA.textZh["dunshire pie prepared"] then pfCoA.textZh["dunshire pie prepared"]="制作邓希尔馅饼" end
if not pfCoA.textZh["ealdir disguise"] then pfCoA.textZh["ealdir disguise"]="艾尔迪尔伪装" end
if not pfCoA.textZh["ealdmaine aspirant defeated"] then pfCoA.textZh["ealdmaine aspirant defeated"]="击败埃尔德梅恩候补者" end
if not pfCoA.textZh["ealdmaine caverns discovered"] then pfCoA.textZh["ealdmaine caverns discovered"]="发现埃尔德梅恩洞穴" end
if not pfCoA.textZh["engrym informed"] then pfCoA.textZh["engrym informed"]="通知恩格里姆" end
if not pfCoA.textZh["engrym talked"] then pfCoA.textZh["engrym talked"]="与恩格里姆交谈" end
if not pfCoA.textZh["farignar informed"] then pfCoA.textZh["farignar informed"]="通知法里格纳" end
if not pfCoA.textZh["fate of the captives uncovered"] then pfCoA.textZh["fate of the captives uncovered"]="查明俘虏的命运" end
if not pfCoA.textZh["find agent arendor"] then pfCoA.textZh["find agent arendor"]="找到特工阿伦多尔" end
if not pfCoA.textZh["flight completed"] then pfCoA.textZh["flight completed"]="完成飞行" end
if not pfCoA.textZh["fort boreos discovered"] then pfCoA.textZh["fort boreos discovered"]="发现博雷奥斯堡" end
if not pfCoA.textZh["furious treants pacified"] then pfCoA.textZh["furious treants pacified"]="安抚狂怒的树人" end
if not pfCoA.textZh["galdaern ealdir slain"] then pfCoA.textZh["galdaern ealdir slain"]="消灭加尔代恩艾尔迪尔" end
if not pfCoA.textZh["galdaern village discovered"] then pfCoA.textZh["galdaern village discovered"]="发现加尔代恩村" end
if not pfCoA.textZh["hallowind initiates defeated"] then pfCoA.textZh["hallowind initiates defeated"]="击败圣风新兵" end
if not pfCoA.textZh["horde supplies destroyed"] then pfCoA.textZh["horde supplies destroyed"]="摧毁部落补给品" end
if not pfCoA.textZh["hostages freed"] then pfCoA.textZh["hostages freed"]="解救人质" end
if not pfCoA.textZh["hushed ealdir freed"] then pfCoA.textZh["hushed ealdir freed"]="解救沉寂的艾尔迪尔" end
if not pfCoA.textZh["incense brazier lit"] then pfCoA.textZh["incense brazier lit"]="点燃香炉火盆" end
if not pfCoA.textZh["injured andraste soldier"] then pfCoA.textZh["injured andraste soldier"]="受伤的安德拉斯特士兵" end
if not pfCoA.textZh["khazemil informed"] then pfCoA.textZh["khazemil informed"]="通知卡泽米尔" end
if not pfCoA.textZh["kneel (/kneel) before the loa"] then pfCoA.textZh["kneel (/kneel) before the loa"]="在洛阿面前下跪（/kneel）" end
if not pfCoA.textZh["learn more about the church of the holy light"] then pfCoA.textZh["learn more about the church of the holy light"]="深入了解圣光教会" end
if not pfCoA.textZh["learn more about the creed of the pantheon"] then pfCoA.textZh["learn more about the creed of the pantheon"]="深入了解万神殿信条" end
if not pfCoA.textZh["learn more about the tenets of the creed of the pantheon"] then pfCoA.textZh["learn more about the tenets of the creed of the pantheon"]="了解万神殿信条的教义" end
if not pfCoA.textZh["learn more about the tenets of the holy light"] then pfCoA.textZh["learn more about the tenets of the holy light"]="了解圣光教义" end
if not pfCoA.textZh["learn novice riding"] then pfCoA.textZh["learn novice riding"]="学习初级骑术" end
if not pfCoA.textZh["listen to the nobles' meeting"] then pfCoA.textZh["listen to the nobles' meeting"]="旁听贵族议会" end
if not pfCoA.textZh["logs tossed into the fire"] then pfCoA.textZh["logs tossed into the fire"]="将木柴投入火中" end
if not pfCoA.textZh["magical barrier crossed"] then pfCoA.textZh["magical barrier crossed"]="穿越魔法屏障" end
if not pfCoA.textZh["metantenna station discovered"] then pfCoA.textZh["metantenna station discovered"]="发现麦坦泰纳站" end
if not pfCoA.textZh["miners found"] then pfCoA.textZh["miners found"]="找到矿工" end
if not pfCoA.textZh["mugs of beer served"] then pfCoA.textZh["mugs of beer served"]="端上啤酒" end
if not pfCoA.textZh["nests cleaned"] then pfCoA.textZh["nests cleaned"]="清理巢穴" end
if not pfCoA.textZh["orders heard"] then pfCoA.textZh["orders heard"]="听取命令" end
if not pfCoA.textZh["patriarch arbilun informed"] then pfCoA.textZh["patriarch arbilun informed"]="通知阿尔比伦族长" end
if not pfCoA.textZh["phantasmal bound"] then pfCoA.textZh["phantasmal bound"]="束缚幻影" end
if not pfCoA.textZh["prayers offered"] then pfCoA.textZh["prayers offered"]="献上祈祷" end
if not pfCoA.textZh["report to baugwolf"] then pfCoA.textZh["report to baugwolf"]="向鲍格沃尔夫报到" end
if not pfCoA.textZh["rockrend prisoner freed"] then pfCoA.textZh["rockrend prisoner freed"]="解救碎岩囚犯" end
if not pfCoA.textZh["rothfuss confronted"] then pfCoA.textZh["rothfuss confronted"]="质问罗斯弗斯" end
if not pfCoA.textZh["scaidern ealdir slain"] then pfCoA.textZh["scaidern ealdir slain"]="消灭斯凯代恩艾尔迪尔" end
if not pfCoA.textZh["scaidern village discovered"] then pfCoA.textZh["scaidern village discovered"]="发现斯凯代恩村" end
if not pfCoA.textZh["smart tank delivered"] then pfCoA.textZh["smart tank delivered"]="运送智能坦克" end
if not pfCoA.textZh["speak with commander moore"] then pfCoA.textZh["speak with commander moore"]="与指挥官摩尔交谈" end
if not pfCoA.textZh["stables cleaned"] then pfCoA.textZh["stables cleaned"]="清理马厩" end
if not pfCoA.textZh["supplies inspected"] then pfCoA.textZh["supplies inspected"]="检查补给品" end
if not pfCoA.textZh["survivors located"] then pfCoA.textZh["survivors located"]="找到幸存者" end
if not pfCoA.textZh["talk to dalignir"] then pfCoA.textZh["talk to dalignir"]="与达利格尼尔交谈" end
if not pfCoA.textZh["tell aisling what became of alanna"] then pfCoA.textZh["tell aisling what became of alanna"]="将阿兰娜的遭遇告诉艾什琳" end
if not pfCoA.textZh["thargas anvilmar informed"] then pfCoA.textZh["thargas anvilmar informed"]="通知萨加斯·安威玛尔" end
if not pfCoA.textZh["three sisters found"] then pfCoA.textZh["three sisters found"]="找到三姐妹" end
if not pfCoA.textZh["tracks inspected"] then pfCoA.textZh["tracks inspected"]="检查足迹" end
if not pfCoA.textZh["unkor the ruthless defeated"] then pfCoA.textZh["unkor the ruthless defeated"]="击败无情者昂科尔" end
if not pfCoA.textZh["use key"] then pfCoA.textZh["use key"]="使用钥匙" end
if not pfCoA.textZh["well inspected"] then pfCoA.textZh["well inspected"]="调查水井" end
if not pfCoA.textZh["wounded dryads healed"] then pfCoA.textZh["wounded dryads healed"]="治疗受伤的树妖" end
if not pfCoA.textZh["wounded soldiers tended"] then pfCoA.textZh["wounded soldiers tended"]="照料受伤的士兵" end
if not pfCoA.textZh["yaks fed"] then pfCoA.textZh["yaks fed"]="喂食牦牛" end
