-- HM_pfQuest.lua
-- 英文→中文翻译：任务名、NPC名、物品名
-- 提供公共方法供其他插件调用，同时自动 HOOK pfQuest 和游戏原生 UI

HM_pfQuest = HM_pfQuest or CreateFrame("Frame")

-- 翻译查找表
HM_pfQuest.questCN = {}    -- [questId] = "中文任务名"
HM_pfQuest.unitCN = {}     -- [unitId] = "中文NPC名"
HM_pfQuest.itemCN = {}     -- [itemId] = "中文物品名"

-- 反向查找表 (英文名 → 中文名)
HM_pfQuest.questEnToCN = {}
HM_pfQuest.unitEnToCN = {}
HM_pfQuest.itemEnToCN = {}

-- 补充表：pfDB 中缺失的数据，手动维护（local 避免全局查找开销）
-- 补充表：pfDB 中缺失的数据，手动维护
local questExtra = {
    -- Path of Ascension
    [1903520] = { en = "Path to Ascension: Rank Up Your Spells", cn = "飞升之路：升级你的法术" },
    [1903540] = { en = "Path to Ascension: Visit an Innkeeper", cn = "飞升之路：拜访旅店老板" },
    [580168] = { en = "Path to Ascension: Less Running, More Ressing", cn = "飞升之路：少跑路，多复活" },
    [4420430] = { en = "Path to Ascension: Novice Rider", cn = "飞升之路：新手骑手" },
    [4420439] = { en = "Path to Ascension: Novice Rider", cn = "飞升之路：新手骑手" },
    [1903556] = { en = "Path to Ascension: Mount Up!", cn = "飞升之路：上马！" },
    [1903553] = { en = "Path to Ascension: Dungeon Finder", cn = "飞升之路：地下城查找器" },
    [4420435] = { en = "Path to Ascension: Novice Rider", cn = "飞升之路：新手骑手" },
    [1903557] = { en = "Path to Ascension: Mount Up!", cn = "飞升之路：上马！" },
    [4420437] = { en = "Path to Ascension: Novice Rider", cn = "飞升之路：新手骑手" },
    [4420432] = { en = "Path to Ascension: Novice Rider", cn = "飞升之路：新手骑手" },
    [4420434] = { en = "Path to Ascension: Novice Rider", cn = "飞升之路：新手骑手" },
    [100466] = { en = "Path to Ascension: Westfall", cn = "飞升之路：西部荒野" },
    -- Elwynn Forest
    [17000] = { en = "Stolen Supplies", cn = "被偷的补给品" },
    [100073] = { en = "Supply Run", cn = "补给运送" },
    [17001] = { en = "Extravagant Order", cn = "奢侈的订单" },
    [17002] = { en = "The Master's Orders", cn = "主人的命令" },
    [17003] = { en = "Slimy Solution", cn = "粘稠的溶液" },
    [17004] = { en = "Disarming the Gnolls", cn = "解除豺狼人的武装" },
    [17005] = { en = "Last Memento", cn = "最后的遗物" },
    [17008] = { en = "Reclaim the Harvest", cn = "收回收获" },
    [1660056] = { en = "Agria's Medicine", cn = "阿格莉亚的药" },
    [1660057] = { en = "Seven Years of Bad Luck", cn = "七年厄运" },
    [1660058] = { en = "Worm-Eaten Apple", cn = "虫蛀的苹果" },
    [1660059] = { en = "Goldshire's Generosity", cn = "闪金镇的慷慨" },
    [1660000] = { en = "Bookworm", cn = "书虫" },
    [1660001] = { en = "Knowledge Corrupts", cn = "知识腐化" },
    [1660002] = { en = "The Ruins of Northshire", cn = "北郡的废墟" },
    [1660003] = { en = "Accursed Sisterhood", cn = "被诅咒的修女会" },
    [1660004] = { en = "Words That Shepherd Madness", cn = "引导疯狂的话语" },
    [1660036] = { en = "Oracular Idol", cn = "预言神像" },
    [100074] = { en = "A Betrayal Within", cn = "内部的背叛" },
    [1660055] = { en = "The Maid I Left Behind", cn = "我留下的女仆" },
    [1660038] = { en = "The Saddest Among Us", cn = "我们中最悲伤的人" },
    [1660005] = { en = "The Threat Swept Downstream", cn = "顺流而下的威胁" },
    [1660060] = { en = "Stay a While", cn = "稍作停留" },
    [100071] = { en = "Defias Disruption", cn = "迪菲亚破坏行动" },
    -- Dun Morogh
    [254000] = { en = "A Small Mistake", cn = "一个小错误" },
    [254001] = { en = "We Found Her!", cn = "我们找到她了！" },
    [254002] = { en = "The Scout's Favor", cn = "侦察兵的请求" },
    [254003] = { en = "Old Mirsinth", cn = "老米尔辛斯" },
    [1660006] = { en = "Smoke on the Wind", cn = "风中的烟" },
    [1660007] = { en = "A Promising Path", cn = "有希望的道路" },
    [1660008] = { en = "A Fitting Disguise", cn = "合适的伪装" },
    [1660009] = { en = "His Radiant Majesty", cn = "光辉圣君" },
    [1660010] = { en = "Deciphering Radiation", cn = "解读辐射" },
    [1660011] = { en = "Soaking the Masses", cn = "浸染群众" },
    [1660039] = { en = "Sever the Right Hand", cn = "斩断右手" },
    [1660076] = { en = "A Growing Business", cn = "日益壮大的生意" },
    [1660077] = { en = "Thunderbrew's Hop", cn = "雷酒的啤酒花" },
    [1660080] = { en = "Stay a While", cn = "稍作停留" },
    [1660079] = { en = "Live-Fire Demo", cn = "实弹演示" },
    [1660078] = { en = "Bots on Strike", cn = "罢工的机器人" },
    [254004] = { en = "A Brother's Betrayal", cn = "兄弟的背叛" },
    [254005] = { en = "The True Story", cn = "真实的故事" },
    [500005] = { en = "Timber for the Coldhewn", cn = "冷铸营地的木材" },
    [500006] = { en = "Icehide the Unbroken", cn = "不破的冰皮兽" },
    -- Teldrassil
    [1660012] = { en = "The Carrion Road", cn = "腐肉之路" },
    [1660013] = { en = "The Sister Who Never Returned", cn = "永不归来的姐妹" },
    [1660014] = { en = "Finding the Good Meat", cn = "寻找好肉" },
    [1660015] = { en = "Transsubstantiating the Flesh", cn = "化体" },
    [1660016] = { en = "Communion Banquet", cn = "圣餐宴会" },
    [1660017] = { en = "A Trail of Petals", cn = "花瓣之径" },
    [1660040] = { en = "Restless entrails", cn = "不安的内脏" },
    [1660071] = { en = "A Dark Warning", cn = "黑暗的警告" },
    [1660072] = { en = "The Aid of Theren-Dion", cn = "瑟伦迪翁的援助" },
    [1660073] = { en = "No Place for Scavengers", cn = "没有食腐者的容身之地" },
    [1660074] = { en = "Termites in Teldrassil", cn = "泰达希尔的蚁害" },
    [1660075] = { en = "Stay a While", cn = "稍作停留" },
    [1660085] = { en = "Elydna's Heirloom", cn = "艾丽德娜的传家宝" },
    -- Durotar
    [254008] = { en = "To Find a Cure", cn = "寻找解药" },
    [254009] = { en = "A Dangerous Sample", cn = "危险的样本" },
    [254010] = { en = "Knowledge of the Centaurs", cn = "半人马的知识" },
    [1660018] = { en = "Those Who Fell", cn = "逝者" },
    [1660019] = { en = "The Way is Shut", cn = "此路不通" },
    [1660020] = { en = "The Sinister Triad", cn = "邪恶三巨头" },
    [1660021] = { en = "So That He May Hear Again", cn = "让他再度听见" },
    [1660022] = { en = "A Sinister Ritual", cn = "邪恶仪式" },
    [1660023] = { en = "Innocents for Sinners", cn = "替罪的无辜者" },
    [1660037] = { en = "Unease Makes Tongues Wag", cn = "不安使人多嘴" },
    [1660041] = { en = "A Door Left Ajar", cn = "微掩的门" },
    [1660061] = { en = "Esgramor's Master", cn = "埃斯格拉莫的主人" },
    [254011] = { en = "Shinies!", cn = "亮晶晶！" },
    [1660062] = { en = "Echoes of Hirsutta", cn = "希尔苏塔的回响" },
    [1660063] = { en = "Auction the Past", cn = "拍卖过去" },
    [1660065] = { en = "Stay a While", cn = "稍作停留" },
    [1660064] = { en = "Durotar's Dire Drought", cn = "杜隆塔尔的严重干旱" },
    [254012] = { en = "The Queen's Decree", cn = "女王的谕令" },
    [254013] = { en = "Avianna's Rose", cn = "艾维安娜的玫瑰" },
    [254014] = { en = "The Last Piece", cn = "最后一块碎片" },
    [254015] = { en = "Reversion", cn = "逆转" },
    -- Tirisfal Glades
    [363] = { en = "Rude Awakening", cn = "粗暴的觉醒" },
    [6395] = { en = "Marla's Last Wish", cn = "玛拉的遗愿" },
    [1660024] = { en = "Monsters With Noble Intentions", cn = "高尚的怪物" },
    [1660025] = { en = "Restless Family Members", cn = "不安的家人" },
    [1660026] = { en = "An Unspeakable Secret", cn = "不可言说的秘密" },
    [1660028] = { en = "A Noble Heritage", cn = "贵族遗产" },
    [1660027] = { en = "The True Heir of the Cains", cn = "凯恩家族的真正继承人" },
    [1660029] = { en = "The Friends We Make Along the Way", cn = "一路结交的朋友" },
    [1660042] = { en = "I'm Home", cn = "我回家了" },
    [1660050] = { en = "Apothecary Flemer", cn = "药剂师弗莱默" },
    [254064] = { en = "The Nature of Freedom", cn = "自由的本质" },
    [1660052] = { en = "Spotless Standing", cn = "清白的名声" },
    [1660054] = { en = "Stay a While", cn = "稍作停留" },
    [1660051] = { en = "More Than the Sum of its Parts", cn = "整体大于部分之和" },
    [1660053] = { en = "Scarlet Correspondence", cn = "血色信件" },
    [254053] = { en = "A Humble Duty", cn = "谦卑的职责" },
    [254054] = { en = "The Balnirs' Rest", cn = "巴尔尼尔一家的安息" },
    [254056] = { en = "Brewing Disarray", cn = "酝酿混乱" },
    [254057] = { en = "This Is Justice", cn = "这就是正义" },
    -- Mulgore
    [1660030] = { en = "Death and Tribute", cn = "死亡与贡品" },
    [1660031] = { en = "Death and Exile", cn = "死亡与放逐" },
    [1660032] = { en = "Death and Dishonor", cn = "死亡与耻辱" },
    [1660033] = { en = "Death and Justice", cn = "死亡与正义" },
    [1660034] = { en = "Death by Laughter", cn = "笑死" },
    [1660035] = { en = "To Whom I Devote", cn = "我献身于谁" },
    [1660043] = { en = "Fighting Over Carrion", cn = "争夺腐肉" },
    [1660066] = { en = "Smoke on the Horizon", cn = "地平线上的烟" },
    [1660067] = { en = "Amphora of Sacred Water", cn = "圣水双耳瓶" },
    [1660070] = { en = "Stay a While", cn = "稍作停留" },
    [1660068] = { en = "Exile of Embers", cn = "余烬的放逐" },
    [1660069] = { en = "The Smoke that Remembers", cn = "铭记的烟" },
    [500004] = { en = "The Circle's Rite", cn = "循环的仪式" },
}
local unitExtra = {
    [75118] = { en = "Beginner's Book of Ascension", cn = "飞升入门典籍" },
    [15274] = { en = "Mana Wyrm", cn = "法力游龙" },
    [97921] = { en = "Garion Hunter", cn = "加里昂·亨特" },
    [161700] = { en = "Bianca Spada", cn = "比安卡·斯帕达" },
    [161701] = { en = "Moroi Spada", cn = "莫罗伊·斯帕达" },
    [161702] = { en = "Sister Alma", cn = "阿尔玛修女" },
    [161705] = { en = "Injured Northshire Guard", cn = "负伤北郡卫兵" },
    [161712] = { en = "Accursed Censor", cn = "被诅咒的监察者" },
    [161713] = { en = "Wayward Theologian", cn = "迷途神学者" },
    [161716] = { en = "Shadewell Murloc", cn = "暗影泉穴鱼人" },
    [161717] = { en = "Shadewell Murloc Oracle", cn = "暗影泉鱼人先知" },
    [161736] = { en = "Defias Plunderer", cn = "迪菲亚劫掠者" },
    [161844] = { en = "Father Harnos", cn = "哈诺斯神父" },
    [162800] = { en = "Dulcinea", cn = "杜尔西内亚" },
    [162802] = { en = "Aldia Crayon", cn = "奥尔迪亚·克雷永" },
    [162805] = { en = "Clara the Mad", cn = "疯女人克拉拉" },
    [162806] = { en = "Aliscar Lend", cn = "阿里斯卡·伦德" },
    [162943] = { en = "Arcane Projection of Aliscar", cn = "阿里斯卡的奥术投影" },
    [162809] = { en = "Rowena", cn = "罗威娜" },
    [162811] = { en = "Darron", cn = "达伦" },
    [162814] = { en = "Ainora", cn = "艾诺拉" },
    [162815] = { en = "Aldia", cn = "奥尔迪亚" },
    [162807] = { en = "Harvend Thorm", cn = "哈文德·索姆" },
    [162801] = { en = "Eldor Hammer", cn = "埃尔多·汉默" },
    [162826] = { en = "Joaquin", cn = "华金" },
    [991516] = { en = "Suspicious Guard", cn = "形迹可疑的卫兵" },
    [9000017] = { en = "Esyra", cn = "艾西拉" },
    [197] = { en = "Marshal McBride", cn = "麦克布莱德元帅" },
    [240] = { en = "Marshal Dughan", cn = "杜根元帅" },
    [250] = { en = "Pa Maclure", cn = "帕·麦克卢尔" },
    [253] = { en = "William Pestle", cn = "威廉·佩斯特" },
    [261] = { en = "Guard Thomas", cn = "卫兵托马斯" },
    [295] = { en = "Innkeeper Farley", cn = "旅店老板法利" },
    [658] = { en = "Sten Stoutarm", cn = "斯滕·壮臂" },
    [713] = { en = "Balir Frosthammer", cn = "巴利尔·霜锤" },
    [823] = { en = "Deputy Willem", cn = "副警长威廉" },
    [917] = { en = "Keryn Sylvius", cn = "凯琳·西尔维厄斯" },
    [955] = { en = "Sergeant De Vries", cn = "德弗里斯中士" },
    [6778] = { en = "Melika Isenstrider", cn = "梅莉卡·铁行者" },
    [11916] = { en = "Imelda", cn = "伊梅尔达" },
    [466] = { en = "General Marcus Jonathan", cn = "马库斯·乔纳森将军" },
    [254000] = { en = "Efry Cogspark", cn = "埃夫里·火花齿轮" },
    [161718] = { en = "Groldha", cn = "格罗尔达" },
    [161720] = { en = "Arathror", cn = "阿拉斯罗尔" },
    [161719] = { en = "Dead Crewman", cn = "死去的船员" },
    [161820] = { en = "Redna", cn = "蕾德娜" },
    [161839] = { en = "Lahud", cn = "拉胡德" },
    [162882] = { en = "Norhi Thunderbrew", cn = "诺希·雷酒" },
    [254002] = { en = "Mountaineer Tagnur", cn = "登山者塔格努尔" },
    [162883] = { en = "Eyma Thunderbrew", cn = "艾玛·雷酒" },
    [7954] = { en = "Binjy Featherwhistle", cn = "宾吉·羽哨" },
    [162901] = { en = "Gravedigger Nonuid", cn = "掘墓人诺努伊德" },
    [162891] = { en = "Gornarn", cn = "戈尔纳恩" },
    [162917] = { en = "Target", cn = "训练假人" },
    [162884] = { en = "Ikoras", cn = "伊科拉斯" },
    [254003] = { en = "Mirsinth the Exile", cn = "流亡者米尔辛斯" },
    [765556] = { en = "Brunna Ironhew", cn = "布伦娜·铁凿" },
    [764536] = { en = "Old Kargan Stouthew", cn = "老卡甘·壮凿" },
    [254004] = { en = "Damaged Security Bot", cn = "损坏的安保机器人" },
    [254005] = { en = "Security Bot AN-32", cn = "AN-32型安保机器人" },
    [161772] = { en = "Radiant Fanatic", cn = "光辉狂热者" },
    [161776] = { en = "Radiant Slime", cn = "光辉软泥怪" },
    [161835] = { en = "Right Hand of His Majesty", cn = "圣辉陛下的右手" },
    [161775] = { en = "His Radiant Majesty", cn = "光辉圣君" },
    [161786] = { en = "Radiant Devotee", cn = "光辉信徒" },
    [162888] = { en = "Out-of-Control Automaton v1.1", cn = "失控自动机v1.1" },
    [162889] = { en = "Out-of-Control Automaton v1.2", cn = "失控自动机v1.2" },
    [162890] = { en = "Out-of-Control Automaton v1.3", cn = "失控自动机v1.3" },
    [254006] = { en = "Jun'Kon", cn = "君肯" },
    [76555] = { en = "Icehide", cn = "冰皮兽" },
    [2083] = { en = "Syral Bladeleaf", cn = "西拉尔·刃叶" },
    [2078] = { en = "Athridas Bearmantle", cn = "阿斯里达斯·熊袍" },
    [2151] = { en = "Moon Priestess Amara", cn = "月之女祭司阿玛拉" },
    [3567] = { en = "Tallonkai Swiftroot", cn = "塔隆凯·疾根" },
    [6736] = { en = "Innkeeper Keldamyr", cn = "旅店老板凯尔达米尔" },
    [6780] = { en = "Porthannius", cn = "波尔汉尼厄斯" },
    [449169] = { en = "Sylindra Starweave", cn = "西林德拉·星织" },
    [161725] = { en = "Thariel Wingstroke", cn = "萨瑞尔·振翼" },
    [161726] = { en = "Aryandel", cn = "阿里安德尔" },
    [161727] = { en = "Lady Aegya", cn = "艾吉雅夫人" },
    [161728] = { en = "Gilgaen", cn = "吉尔盖恩" },
    [161848] = { en = "Eldya", cn = "艾尔迪亚" },
    [161916] = { en = "Sheelem", cn = "希勒姆" },
    [162879] = { en = "Kaladir", cn = "卡拉迪尔" },
    [162880] = { en = "Adrilia Soultemper", cn = "阿德里莉亚·魂锻" },
    [162881] = { en = "Alenna Whisperbough", cn = "阿蕾娜·轻语枝" },
    [162870] = { en = "Theren-Dion Sentinel", cn = "瑟伦迪翁哨兵" },
    [162871] = { en = "Theren-Dion Sentinel", cn = "瑟伦迪翁哨兵" },
    [162872] = { en = "Theren-Dion Sentinel", cn = "瑟伦迪翁哨兵" },
    [162873] = { en = "Theren-Dion Sentinel", cn = "瑟伦迪翁哨兵" },
    [162856] = { en = "Theren-Dion Sentinel", cn = "瑟伦迪翁哨兵" },
    [161735] = { en = "Rotworm", cn = "腐蠕虫" },
    [161782] = { en = "Fallen Aspirant", cn = "堕落追梦者" },
    [161783] = { en = "Aberrant Flesh Remnant", cn = "畸变血肉残块" },
    [161784] = { en = "Elydna Wingstroke", cn = "艾丽德娜·振翼" },
    [161787] = { en = "Fretful Withered Treant", cn = "焦躁枯萎树人" },
    [161832] = { en = "Rotting Flesh Spawn", cn = "腐肉衍生体" },
    [162874] = { en = "Frenzied Vulture", cn = "狂乱秃鹫" },
    [162876] = { en = "Barkshredder Termite", cn = "碎皮白蚁" },
    [162877] = { en = "Barkshredder Queen", cn = "碎皮白蚁后" },
    [162925] = { en = "Vulture Egg", cn = "秃鹫蛋" },
    [3287] = { en = "Hana'zua", cn = "哈纳祖阿" },
    [161732] = { en = "Esgramor", cn = "埃斯格拉莫" },
    [161733] = { en = "Swa'li", cn = "斯瓦利" },
    [161734] = { en = "Anjali", cn = "安贾莉" },
    [254011] = { en = "Sakari", cn = "萨卡里" },
    [7953] = { en = "Xar'Ti", cn = "萨尔提" },
    [162839] = { en = "Karagar", cn = "卡拉加尔" },
    [162840] = { en = "Rilly", cn = "莉丽" },
    [162838] = { en = "Foreman Dirgran", cn = "工头迪尔格兰" },
    [162836] = { en = "Thirsty Peon", cn = "口渴的苦工" },
    [254012] = { en = "Queen Erethina", cn = "艾瑞希娜女王" },
    [254013] = { en = "Sakari", cn = "萨卡里" },
    [254014] = { en = "Sakari", cn = "萨卡里" },
    [30719] = { en = "Uneasy Citizen", cn = "惶恐居民" },
    [161790] = { en = "Hirsutta the Witch", cn = "女巫希尔苏塔" },
    [161792] = { en = "Elder Guardian Spirit", cn = "远古守护之灵" },
    [161793] = { en = "Sinister Bat", cn = "诡影蝙蝠" },
    [161794] = { en = "Sinister Snake", cn = "诡影毒蛇" },
    [161795] = { en = "Sinister Spider", cn = "诡影蜘蛛" },
    [161807] = { en = "Voodoo Devotee", cn = "巫毒信徒" },
    [161833] = { en = "Techla'Tu, The Gatekeeper", cn = "守门人泰克拉图" },
    [161854] = { en = "Enchanted Tiki Mask", cn = "附魔提基面具" },
    [161855] = { en = "Chattering Tiki Mask", cn = "喋喋提基面具" },
    [161856] = { en = "Possessed Tiki Mask", cn = "被附身的提基面具" },
    [254015] = { en = "Xaitoth", cn = "赛托斯" },
    [162834] = { en = "Rivenruin Myrmidon", cn = "裂墟重装步兵" },
    [162835] = { en = "Rivenruin Sorceress", cn = "裂墟女巫" },
    [162916] = { en = "Rivenruin Brute", cn = "裂墟蛮兵" },
    [162841] = { en = "Bagamul Skyfang", cn = "巴加穆尔·天牙" },
    [254016] = { en = "Queen Erethina", cn = "艾瑞希娜女王" },
    [161739] = { en = "Anthon", cn = "安东" },
    [161740] = { en = "Riscell Cain", cn = "里塞尔·凯恩" },
    [161742] = { en = "Deathguard Eric", cn = "死亡守卫埃里克" },
    [161746] = { en = "Kalis", cn = "卡利斯" },
    [161747] = { en = "Thris", cn = "思里斯" },
    [161741] = { en = "Exsangue", cn = "埃克桑格" },
    [4773] = { en = "Velma Warnam", cn = "维尔玛·沃纳姆" },
    [162843] = { en = "Apothecary Flemer", cn = "药剂师弗莱默" },
    [1518] = { en = "Apothecary Johaan", cn = "药剂师约翰" },
    [1519] = { en = "Deathguard Simmer", cn = "死亡守卫西默" },
    [749136] = { en = "Rod Toxicstrike", cn = "罗德·毒击" },
    [162844] = { en = "Delcard Sading", cn = "德尔卡德·萨丁" },
    [162847] = { en = "Dark Priestess Ashara", cn = "黑暗女祭司阿莎拉" },
    [991483] = { en = "Father Alastor", cn = "阿拉斯托神父" },
    [764555] = { en = "Warden Kaelthar Graveborn", cn = "典狱长凯尔萨·墓生" },
    [764554] = { en = "Apothecary Ralden", cn = "药剂师拉尔登" },
    [161762] = { en = "Mother", cn = "母亲" },
    [161763] = { en = "Father", cn = "父亲" },
    [161764] = { en = "Cousin Salem", cn = "堂兄塞勒姆" },
    [161765] = { en = "Uncle Abel", cn = "亚伯舅舅" },
    [161836] = { en = "Hound of House Cain", cn = "凯恩家猎犬" },
    [161752] = { en = "Ghoul", cn = "食尸鬼" },
    [161743] = { en = "Necrotic Bear", cn = "坏死巨熊" },
    [161749] = { en = "Zombie", cn = "僵尸" },
    [161753] = { en = "Brainless Majordomo", cn = "无脑管家" },
    [161754] = { en = "Brainless Maid", cn = "无脑女仆" },
    [161755] = { en = "Brainless Stablemaster", cn = "无脑马厩主" },
    [161757] = { en = "Aberrant Progeny", cn = "畸变子嗣" },
    [254584] = { en = "Mallek the Tormented", cn = "受折磨的马莱克" },
    [162842] = { en = "Sporephase Guardian", cn = "孢子卫士" },
    [162853] = { en = "Brightwater Rebel", cn = "亮水叛军" },
    [162854] = { en = "Brightwater Rebel", cn = "亮水叛军" },
    [162857] = { en = "Alric Sading", cn = "阿尔里克·萨丁" },
    [162859] = { en = "Scarlet Soldier", cn = "血色士兵" },
    [162860] = { en = "Scarlet Mage", cn = "血色法师" },
    [162861] = { en = "Scarlet Battler", cn = "血色斗士" },
    [254936] = { en = "Jorum Balnir", cn = "乔鲁姆·巴尔尼尔" },
    [254937] = { en = "Vara Balnir", cn = "瓦拉·巴尔尼尔" },
    [254938] = { en = "Jarim Balnir", cn = "贾里姆·巴尔尼尔" },
    [13158] = { en = "Lieutenant Sanders", cn = "桑德斯中尉" },
    [161817] = { en = "Redhorn", cn = "红角" },
    [161818] = { en = "Morriga Hollowhoof", cn = "莫里加·空蹄" },
    [161819] = { en = "Sage Nauchol", cn = "智者诺乔尔" },
    [161840] = { en = "Hyena Spirit", cn = "土狼之灵" },
    [162902] = { en = "Handros", cn = "汉卓斯" },
    [162903] = { en = "Ammus Grey-Eye", cn = "安姆斯·灰目" },
    [162904] = { en = "Arkan Fairwind", cn = "阿尔坎·清风" },
    [162906] = { en = "Sage Muudren", cn = "智者穆德伦" },
    [162908] = { en = "Ancestress Emnil", cn = "先祖祖母艾米妮尔" },
    [991485] = { en = "Tharok Windhoof", cn = "萨罗克·风蹄" },
    [3690] = { en = "Kar Stormsinger", cn = "卡尔·风暴歌者" },
    [161809] = { en = "Grimtotem Marauder", cn = "恐怖图腾掠夺者" },
    [161810] = { en = "Grimtotem Patrol", cn = "恐怖图腾巡逻兵" },
    [161834] = { en = "Cruel Carrion Spirit", cn = "残酷腐尸之灵" },
    [161850] = { en = "Aquiline Totem", cn = "鹰形图腾" },
    [161851] = { en = "Owlish Totem", cn = "枭形图腾" },
    [161852] = { en = "Taurine Totem", cn = "牛头图腾" },
    [161816] = { en = "Malgorm Hollowhoof", cn = "马尔戈姆·空蹄" },
    [162907] = { en = "Devouring Fire", cn = "吞噬之火" },
    [162909] = { en = "Thick Kodo", cn = "厚皮科多兽" },
}
local itemExtra = {
    [1397885] = { en = "Adventurer's Cache", cn = "冒险者奖励" },
    [2302043] = { en = "Loop of the Frost Hills", cn = "冰原指环" },
    [1397884] = { en = "Adventurer's Satchel", cn = "冒险者行囊" },
    [559159] = { en = "Oracular Idol", cn = "预言神像" },
    [5055565] = { en = "Tattered Orders", cn = "破损的命令" },
    [558956] = { en = "Elgris Blossom Petals", cn = "艾尔格里斯花瓣" },
    [558957] = { en = "Dun Kazad Liquor Concentrate", cn = "丹卡扎德烈酒浓缩液" },
    [558958] = { en = "Pumpkin Juice", cn = "南瓜汁" },
    [558959] = { en = "Murloc Eyeball", cn = "鱼人眼球" },
    [558960] = { en = "Agria's Incomplete Potion", cn = "阿格莉亚的不完整药剂" },
    [558961] = { en = "Pumpkin", cn = "南瓜" },
    [558962] = { en = "Melon", cn = "甜瓜" },
    [558963] = { en = "Apple", cn = "苹果" },
    [157001] = { en = "Gem Encrusted Spider Silk", cn = "嵌宝蛛丝" },
    [157006] = { en = "Simple Crystal Vial", cn = "简易水晶瓶" },
    [157002] = { en = "Depleted Mana Gem", cn = "耗尽法力宝石" },
    [157007] = { en = "Gnoll Sword", cn = "豺狼人剑" },
    [157008] = { en = "Gnoll Axe", cn = "豺狼人斧" },
    [157012] = { en = "Smudged Note", cn = "污迹便条" },
    [157014] = { en = "Mirror Lake Apple", cn = "明镜湖苹果" },
    [559130] = { en = "Lost Page I", cn = "遗失书页I" },
    [559131] = { en = "Lost Page II", cn = "遗失书页II" },
    [559132] = { en = "Lost Page III", cn = "遗失书页III" },
    [559133] = { en = "Lost Page IV", cn = "遗失书页IV" },
    [254000] = { en = "Security Bot AN-29", cn = "AN-29型安保机器人" },
    [254001] = { en = "Security Bot AN-32", cn = "AN-32型安保机器人" },
    [559142] = { en = "Radiant Armor Piece", cn = "光辉护甲碎片" },
    [559161] = { en = "Contamination Extractor", cn = "污染提取器" },
    [559162] = { en = "Radioactive Slime Mutagen", cn = "放射性软泥诱变剂" },
    [559163] = { en = "Radiation Sprayer", cn = "辐射喷雾器" },
    [558964] = { en = "Thunderbrew Hop", cn = "雷酒啤酒花" },
    [558950] = { en = "Gornarn Blunderbuss", cn = "戈尔纳恩火枪" },
    [558965] = { en = "Reusable Mechanical Parts", cn = "可复用机械零件" },
    [254002] = { en = "Mirsinth's Totem", cn = "米尔辛斯的图腾" },
    [662336] = { en = "Frostpine Log", cn = "霜松原木" },
    [559143] = { en = "Cut of Good Meat", cn = "好肉切块" },
    [559144] = { en = "Good Flesh Amalgam", cn = "好肉融合物" },
    [559145] = { en = "Blessed Good Flesh Amalgam", cn = "受祝福的好肉融合物" },
    [11584] = { en = "Cactus Apple Surprise", cn = "仙人掌苹果惊喜" },
    [254005] = { en = "Strange Flower", cn = "奇异花朵" },
    [254006] = { en = "Xaitoth's Blood", cn = "赛托斯之血" },
    [559146] = { en = "Witch's Amulet", cn = "女巫护符" },
    [559148] = { en = "Bat Spiritual Essence", cn = "蝙蝠精魂" },
    [559149] = { en = "Spider Spiritual Essence", cn = "蜘蛛精魂" },
    [559150] = { en = "Serpent Spiritual Essence", cn = "毒蛇精魂" },
    [559155] = { en = "Spiritual Unrest", cn = "灵魂不安" },
    [559158] = { en = "Unremarkable Stone", cn = "不起眼的石头" },
    [559172] = { en = "Fire Elemental Shackles", cn = "火焰元素镣铐" },
    [559173] = { en = "Earth Elemental Shackles", cn = "大地元素镣铐" },
    [559174] = { en = "Air Elemental Shackles", cn = "空气元素镣铐" },
    [559175] = { en = "Water Elemental Shackles", cn = "水流元素镣铐" },
    [558973] = { en = "Empty Dirgran's Pitcher", cn = "迪尔格兰的空水罐" },
    [558974] = { en = "Full Dirgran's Pitcher", cn = "迪尔格兰的满水罐" },
    [254007] = { en = "Metallic Debris", cn = "金属碎片" },
    [558966] = { en = "Elven Relic of Old", cn = "古代精灵遗物" },
    [254008] = { en = "Ouru'Gai Crystal", cn = "乌鲁盖水晶" },
    [16333] = { en = "Samuel's Remains", cn = "塞缪尔的遗骸" },
    [559164] = { en = "Gaudy Painting", cn = "华美画作" },
    [559165] = { en = "Shimmering Jewel", cn = "闪烁珠宝" },
    [559166] = { en = "Crystal Ball", cn = "水晶球" },
    [559167] = { en = "Family Signet", cn = "家族印章" },
    [559138] = { en = "Majordomo's Key Fragment", cn = "管家钥匙碎片" },
    [559139] = { en = "Maid's Key Fragment", cn = "女仆钥匙碎片" },
    [559140] = { en = "Stablemaster's Key Fragment", cn = "马厩主钥匙碎片" },
    [354655] = { en = "Rod Toxicstrike's Concoction", cn = "罗德·毒击的混合物" },
    [558953] = { en = "Encapsulated Necrotic Spores", cn = "包裹的坏死孢子" },
    [558954] = { en = "Clinging Necrotic Spores", cn = "附着的坏死孢子" },
    [558955] = { en = "Scarlet Letter", cn = "血色信件" },
    [354678] = { en = "Lieutenant Sanders's Head", cn = "桑德斯中尉的头颅" },
    [354654] = { en = "Ralden's Transformation Elixir", cn = "拉尔登的变形灵药" },
    [559156] = { en = "Grimtotem Marauder Mane", cn = "恐怖图腾掠夺者鬃毛" },
    [559168] = { en = "Offering Bone", cn = "祭品之骨" },
    [559151] = { en = "Grimtotem Armor Piece", cn = "恐怖图腾护甲碎片" },
    [559152] = { en = "Exalted Pendant", cn = "崇高吊坠" },
    [558972] = { en = "Full Sanctuary Amphora", cn = "满圣所双耳瓶" },
    [558971] = { en = "Empty Sanctuary Amphora", cn = "空圣所双耳瓶" },
    [558967] = { en = "Holy Water Blessing", cn = "圣水祝福" },
    [558968] = { en = "Prairie Sap", cn = "草原树液" },
    [558969] = { en = "Kodo Tallow", cn = "科多兽脂" },
    [662335] = { en = "Ritual Totem", cn = "仪式图腾" },
    [20797] = { en = "Lynx Collar", cn = "山猫项圈" },
    [20482] = { en = "Arcane Sliver", cn = "奥术裂片" },
    [20799] = { en = "Felendren's Head", cn = "费伦德伦的头颅" },
}

HM_pfQuest.ready = false

-- 构建 pfDB["*"]["loc"] 供 pfQuest 内部渲染使用（不填充缓存表，缓存采用懒加载）
local function TranslateQuests()
    local enUS = pfDB["quests"]["enUS"]
    local zhCN = pfDB["quests"]["zhCN"]
    if not enUS or not zhCN then return end

    local newLoc = {}
    for id, data in pairs(enUS) do
        local newData = {}
        for k, v in pairs(data) do
            newData[k] = v
        end
        if zhCN[id] and zhCN[id]["T"] then
            newData["T"] = zhCN[id]["T"]
        end
        newLoc[id] = newData
    end
    pfDB["quests"]["loc"] = newLoc
end

local function TranslateUnits()
    local enUS = pfDB["units"]["enUS"]
    local zhCN = pfDB["units"]["zhCN"]
    if not enUS or not zhCN then return end

    local newLoc = {}
    for id, name in pairs(enUS) do
        if zhCN[id] then
            newLoc[id] = zhCN[id]
        else
            newLoc[id] = name
        end
    end
    pfDB["units"]["loc"] = newLoc
end

local function TranslateItems()
    local enUS = pfDB["items"]["enUS"]
    local zhCN = pfDB["items"]["zhCN"]
    if not enUS or not zhCN then return end

    local newLoc = {}
    for id, name in pairs(enUS) do
        if zhCN[id] then
            newLoc[id] = zhCN[id]
        else
            newLoc[id] = name
        end
    end
    pfDB["items"]["loc"] = newLoc
end

-- 通过 ID 获取中文名（懒加载：先查缓存，未命中则从 pfDB 总表查并缓存；pfDB 无则查补充表）
function HM_pfQuest:GetQuestCN(id)
    if self.questCN[id] ~= nil then return self.questCN[id] end
    if not self.ready then return nil end
    local zhCN = pfDB["quests"] and pfDB["quests"]["zhCN"]
    if zhCN and zhCN[id] and zhCN[id]["T"] then
        self.questCN[id] = zhCN[id]["T"]
        return self.questCN[id]
    end
    if questExtra[id] then
        self.questCN[id] = questExtra[id].cn
        return self.questCN[id]
    end
    self.questCN[id] = false
    return nil
end

function HM_pfQuest:GetUnitCN(id)
    if self.unitCN[id] ~= nil then return self.unitCN[id] end
    if not self.ready then return nil end
    local zhCN = pfDB["units"] and pfDB["units"]["zhCN"]
    if zhCN and zhCN[id] then
        self.unitCN[id] = zhCN[id]
        return self.unitCN[id]
    end
    if unitExtra[id] then
        self.unitCN[id] = unitExtra[id].cn
        return self.unitCN[id]
    end
    self.unitCN[id] = false
    return nil
end

function HM_pfQuest:GetItemCN(id)
    if self.itemCN[id] ~= nil then return self.itemCN[id] end
    if not self.ready then return nil end
    local zhCN = pfDB["items"] and pfDB["items"]["zhCN"]
    if zhCN and zhCN[id] then
        self.itemCN[id] = zhCN[id]
        return self.itemCN[id]
    end
    if itemExtra[id] then
        self.itemCN[id] = itemExtra[id].cn
        return self.itemCN[id]
    end
    self.itemCN[id] = false
    return nil
end

-- 英文名 → 中文名（懒加载：先查缓存，未命中则遍历 enUS 找 ID 后查 zhCN；pfDB 无则查补充表）
function HM_pfQuest:QuestToCN(enName)
    if self.questEnToCN[enName] ~= nil then return self.questEnToCN[enName] end
    if not self.ready then return nil end
    enName = strtrim(enName)
    local enUS = pfDB["quests"] and pfDB["quests"]["enUS"]
    local zhCN = pfDB["quests"] and pfDB["quests"]["zhCN"]
    if enUS and zhCN then
        for id, data in pairs(enUS) do
            if data["T"] == enName and zhCN[id] and zhCN[id]["T"] then
                self.questEnToCN[enName] = zhCN[id]["T"]
                self.questCN[id] = zhCN[id]["T"]
                return self.questEnToCN[enName]
            end
        end
    end
    for id, extra in pairs(questExtra) do
        if extra.en == enName then
            self.questEnToCN[enName] = extra.cn
            self.questCN[id] = extra.cn
            return self.questEnToCN[enName]
        end
    end
    self.questEnToCN[enName] = false
    return nil
end

function HM_pfQuest:UnitToCN(enName)
    if self.unitEnToCN[enName] ~= nil then return self.unitEnToCN[enName] end
    if not self.ready then return nil end
    local enUS = pfDB["units"] and pfDB["units"]["enUS"]
    local zhCN = pfDB["units"] and pfDB["units"]["zhCN"]
    if enUS and zhCN then
        for id, name in pairs(enUS) do
            if name == enName and zhCN[id] then
                self.unitEnToCN[enName] = zhCN[id]
                self.unitCN[id] = zhCN[id]
                return self.unitEnToCN[enName]
            end
        end
    end
    for id, extra in pairs(unitExtra) do
        if extra.en == enName then
            self.unitEnToCN[enName] = extra.cn
            self.unitCN[id] = extra.cn
            return self.unitEnToCN[enName]
        end
    end
    self.unitEnToCN[enName] = false
    return nil
end

function HM_pfQuest:ItemToCN(enName)
    if self.itemEnToCN[enName] ~= nil then return self.itemEnToCN[enName] end
    if not self.ready then return nil end
    local enUS = pfDB["items"] and pfDB["items"]["enUS"]
    local zhCN = pfDB["items"] and pfDB["items"]["zhCN"]
    if enUS and zhCN then
        for id, name in pairs(enUS) do
            if name == enName and zhCN[id] then
                self.itemEnToCN[enName] = zhCN[id]
                self.itemCN[id] = zhCN[id]
                return self.itemEnToCN[enName]
            end
        end
    end
    for id, extra in pairs(itemExtra) do
        if extra.en == enName then
            self.itemEnToCN[enName] = extra.cn
            self.itemCN[id] = extra.cn
            return self.itemEnToCN[enName]
        end
    end
    self.itemEnToCN[enName] = false
    return nil
end

-- 通过英文任务名或 questlog 反查中文名（懒加载，含 questlog 兜底并缓存）
function HM_pfQuest:TranslateQuestTitle(enTitle)
    if not enTitle then return nil end
    local cn = self:QuestToCN(enTitle)
    if cn then return cn end
    if pfQuest and pfQuest.questlog then
        for qid, data in pairs(pfQuest.questlog) do
            if data.title == enTitle then
                cn = self:GetQuestCN(qid)
                if cn then
                    self.questEnToCN[enTitle] = cn
                    return cn
                end
            end
        end
    end
    return enTitle
end

-- -- HOOK: 任务追踪器标题翻译
-- -- 原理: ButtonEvent 是显示函数，self.title 只用于 SetText 显示。
-- --       ButtonAdd/ButtonClick 用 self.title 做 questlog 匹配，必须保留英文。
-- --       因此在 ButtonEvent 中临时替换为中文，显示完立即恢复英文。
local function HookTracker()
    if not tracker or not tracker.ButtonEvent or tracker._hm_hooked then return end
    tracker._hm_hooked = true
    local orig = tracker.ButtonEvent
    tracker.ButtonEvent = function(self)
        local btn = self or this
        if btn and btn.title and btn.questid and type(btn.questid) == "number" then
            local cn = HM_pfQuest:GetQuestCN(btn.questid)
            if cn then
                local origTitle = btn.title
                btn.title = cn
                orig(self)
                btn.title = origTitle
                return
            end
        end
        orig(self)
    end
end

-- 初始化
HM_pfQuest:RegisterEvent("ADDON_LOADED")
HM_pfQuest:SetScript("OnEvent", function()
    if event == "ADDON_LOADED" and arg1 == "pfQuest" then
        this.waitStart = GetTime()
        this:SetScript("OnUpdate", function()
            if GetTime() - this.waitStart > 30 then
                this:SetScript("OnUpdate", nil)
                return
            end

            if not pfDatabase or not pfDatabase.localized then return end
            if not pfDB then return end

            this:SetScript("OnUpdate", nil)

            if pfDB["quests"] then TranslateQuests() end
            if pfDB["units"] then TranslateUnits() end
            if pfDB["items"] then TranslateItems() end
            HM_pfQuest.ready = true
            HookTracker()
        end)
    end
end)