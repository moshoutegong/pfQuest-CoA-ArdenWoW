-- ArdenWoW 2026-12-17 delta patch (Revendreth, Azzar Faire, Ascension PvP, The Barrens)
-- Non-destructive patch: 131 quests, 555 NPCs (incl. 1 rename + 2 Azzar Faire fixes), 26 objects (incl. 1 rename).
pfCoA = pfCoA or {}
pfCoA.imported = pfCoA.imported or {}
pfCoA.friendText = pfCoA.friendText or {}
local en = pfDB["units"]["enUS"]
local zh = pfDB["units"]["zhCN"]
local enTbc = pfDB["units"]["enUS-tbc"]
local zhTbc = pfDB["units"]["zhCN-tbc"]
local function u(id, e, z)
  if not en[id] then en[id] = e end
  zh[id] = z
  if enTbc and enTbc[id] then enTbc[id] = nil end
  if zhTbc and zhTbc[id] then zhTbc[id] = nil end
end

-- NPCs (552 new + 1 renamed + 2 Azzar Faire terminology fixes)
u(99496,"Arcane Platform","奥术平台")
u(99500,"Platform","平台")
u(99501,"Platform","平台")
u(99502,"Platform","平台")
u(99508,"Fel Reaver","魔能机甲")
u(99509,"Bullet Romper Mecha","弹幕狂欢机甲")
u(99514,"Wrathful Fel Reaver","狂怒的魔能机甲")
u(99516,"Bullet Romper Soak Zone","弹幕狂欢分摊区")
u(99517,"Bullet Romper Soak Explosion","弹幕狂欢分摊爆炸")
u(99518,"Bullet Romper Mecha","弹幕狂欢机甲")
u(99519,"Bullet Romper Explosion Zone","弹幕狂欢爆炸区")
u(99520,"Fel Pillar","邪能之柱")
u(99521,"Bullet Romper Fire Laser","弹幕狂欢烈焰激光")
u(99522,"Bullet Romper Fire Center","弹幕狂欢烈焰中心")
u(99525,"Void eye","虚空之眼")
u(99526,"Void tentacle","虚空触须")
u(99527,"Void Wave","虚空浪潮")
u(99528,"Void Mob","虚空怪物")
u(99529,"Gravitational Anchoring Suit","重力锚定服")
u(99530,"Cannon","火炮")
u(99531,"Duck","鸭子")
u(99532,"Takk","塔克")
u(99546,"Frog","小青蛙")
u(99547,"Duck","鸭子")
u(99548,"Bare Bear","秃毛熊")
u(99549,"Bomb","炸弹")
u(99550,"Vehicle Race","载具竞速")
u(99555,"Minigame Box","小游戏箱子")
u(99560,"Eye void","虚空魔眼")
u(99564,"Void Falling Rocks","虚空落石")
u(99575,"Pool of Tar","焦油池")
u(99576,"Race Coin","竞速金币")
u(99577,"Back Bomb","后置炸弹")
u(99579,"Big Missile","巨型导弹")
u(99582,"Aceleration zone","加速区域")
u(99592,"Parkour: CheckPoint","跑酷：检查点")
u(99593,"Parkour: Goal","跑酷：终点")
u(99608,"Awakened Wrathful Guardian","觉醒的狂怒守护者")
u(99610,"Fire Elemental","火元素")
u(99640,"Belle","贝尔")
u(99641,"PARKOUR_TYPE_KULTIRAN","跑酷类型：库尔提拉斯")
u(99642,"PARKOUR_TYPE_GNOMO","跑酷类型：侏儒")
u(99643,"PARKOUR_TYPE_TITAN","跑酷类型：泰坦")
u(99644,"PARKOUR_TYPE_FIRE","跑酷类型：火焰")
u(99645,"PARKOUR_TYPE_EMERAL_DREAM","跑酷类型：翡翠梦境")
u(99646,"PARKOUR_TYPE_NAGA","跑酷类型：纳迦")
u(99647,"PARKOUR_TYPE_IRON","跑酷类型：钢铁")
u(99648,"PARKOUR_TYPE_ZANDALARI","跑酷类型：赞达拉")
u(99649,"PARKOUR_TYPE_LEGION","跑酷类型：军团")
u(99652,"Portal","传送门")
u(99677,"Wonka Food","旺卡食物")
u(99678,"Depredator","掠食者")
u(99679,"Barrel","木桶")
u(99709,"Great Temple: Smoke","大神殿：烟雾")
u(99710,"Noggenfogger Mycologist","诺格弗格真菌学家")
u(99711,"Noggenfogger Mycologist","诺格弗格真菌学家")
u(99715,"Noggenfogger Mycologist","诺格弗格真菌学家")
u(99730,"Otto Wonka","奥托·旺卡")
u(99734,"Wonka Game","旺卡游戏")
u(99735,"Brann Bronzebeard","布莱恩·铜须")
u(99741,"Yellow Wonka Mount","黄色旺卡坐骑")
u(99742,"Green Wonka Mount","绿色旺卡坐骑")
u(99743,"Orange Wonka Mount","橙色旺卡坐骑")
u(99744,"Purple Wonka Mount","紫色旺卡坐骑")
u(99745,"Blue Wonka Mount","蓝色旺卡坐骑")
u(99749,"Wonka","旺卡")
u(99751,"Hand grenade","手雷")
u(99752,"Wonka Egg","旺卡蛋")
u(99753,"WaterZone","水域")
u(99754,"Plant","植物")
u(99755,"Storm","风暴")
u(99756,"Storm","风暴")
u(99757,"Devourawonkas","噬旺卡兽")
u(99758,"Void Spike","虚空尖刺")
u(99763,"Vortex Transform","漩涡变形")
u(99764,"Celestial Serpent","星界巨蛇")
u(161508,"Azzar Crawler","阿扎尔爬行者")
u(161509,"Hermit of Azzar","阿扎尔隐士")
u(161513,"Azzar Craghopper","阿扎尔岩跃者")
u(161575,"Azzar Stag","阿扎尔雄鹿")
u(161576,"Azzar Bee","阿扎尔蜜蜂")
u(161578,"Azzar Howler","阿扎尔嚎叫者")
u(161610,"Azzar Doe","阿扎尔雌鹿")
pfDB["units"]["enUS"][165614]="Azzar Faire Guard"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][165614]=nil end
pfDB["units"]["zhCN"][165614]="阿扎尔博览会守卫"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][165614]=nil end
pfDB["units"]["enUS"][165615]="Azzar Faire Assistant"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][165615]=nil end
pfDB["units"]["zhCN"][165615]="阿扎尔博览会助手"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][165615]=nil end
u(255230,"Theramore Soldier","塞拉摩士兵")
u(255231,"Theramore Mender","塞拉摩治愈者")
u(255232,"Dieter Holdston","迪特·霍尔德斯顿")
u(255233,"Captain Farran","法伦上尉")
u(255283,"Viktorin Newbery","维克托林·纽伯里")
u(255296,"Soslenu Irontusks","索斯勒努·铁牙")
u(255297,"Hausisse Irontusks","豪西斯·铁牙")
u(371898,"Master Engineer Grak","主工程师格拉克")
u(371899,"Trixy","特里克西")
u(371902,"Synix","赛尼克斯")
u(371903,"Gizmo","吉兹莫")
u(371904,"Kamamaw Mojamba","卡玛莫·莫赞巴")
u(371905,"Nohana Erol","诺哈娜·埃罗尔")
u(371906,"Finner Wonka","芬纳·旺卡")
u(371907,"Swipz Undarug","斯维普兹·安达鲁格")
u(371908,"Lyswy","莱斯维")
u(371909,"Wixie","维克西")
u(371910,"Zanket","赞凯特")
u(371911,"Xoxis","佐克西斯")
pfDB["units"]["enUS"][371912]="Nats"; if pfDB["units"]["enUS-tbc"] then pfDB["units"]["enUS-tbc"][371912]=nil end
pfDB["units"]["zhCN"][371912]="纳茨"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][371912]=nil end
u(371913,"Miki Xipoff","米琪·齐波夫")
u(371914,"Murfe Xipoff","墨菲·齐波夫")
u(371915,"Gobish","哥比什")
u(371916,"Labley","拉布利")
u(371917,"Mojojuju","莫乔朱朱")
u(371918,"Arcane Projection of Amadeus","阿马德乌斯的奥术投影")
u(371920,"Mizzle","米兹尔")
u(371921,"Rikky","里基")
u(371922,"Snagg","斯纳格")
u(371923,"Brumm","布鲁姆")
u(371924,"Betty","贝蒂")
u(371925,"Nix Winncket","尼克斯·温克特")
u(371926,"Greely Noggenfogger","格里利·诺格弗格")
u(371927,"Aldara Wiltedsong","奥尔达拉·凋歌")
u(371928,"Pipa, Queen of Diamonds","方块女王皮帕")
u(371929,"Hobart","霍巴特")
u(371931,"Azzar Faire Assistant","暗月马戏团助手")
u(371932,"Beach Bar Manager","海滩酒吧经理")
u(371933,"Roller Coaster Builder","过山车建造师")
u(371934,"Nixy","尼克西")
u(371935,"Faälda Wiltedsong","法尔达·凋歌")
u(371936,"Takk","塔克")
u(371937,"Belle","贝尔")
u(371945,"Faire Nurse","博览会护士")
u(371950,"Blingfizz Stindy","布林菲兹·斯廷迪")
u(371951,"Glinkora","格林科拉")
u(371952,"Carl Goodup","卡尔·古德阿普")
u(371953,"Boomie Sparks","布米·火花")
u(371954,"Griftah","格里伏塔")
u(371959,"Costumed Entertainer","盛装艺人")
u(371960,"Locko Locomotion","洛科·疾行")
u(371962,"Mega","梅加")
u(371963,"Zorkle","佐克尔")
u(371964,"Noggenfogger Mycologist","诺格弗格真菌学家")
u(371965,"Noggenfogger Mycologist","诺格弗格真菌学家")
u(371968,"Danny McBeef","丹尼·麦比夫")
u(371972,"Injured Visitor","受伤的游客")
u(371973,"Injured Visitor","受伤的游客")
u(371974,"Faire Priest","博览会牧师")
u(371975,"Barkeep Nazrim","酒吧老板纳兹里姆")
u(371976,"Faire Visitor","博览会游客")
u(371977,"Faire Visitor","博览会游客")
u(371978,"Faire Visitor","博览会游客")
u(371979,"Faire Visitor","博览会游客")
u(371980,"Noggenfogger Alchemist","诺格弗格炼金师")
u(371981,"Noggenfogger Alchemist","诺格弗格炼金师")
u(371982,"Noggenfogger Dealer","诺格弗格商人")
u(371983,"Marco","马可")
u(371984,"Leonel","莱昂内尔")
u(371985,"Azzar Faire Guide","阿扎尔博览会向导")
u(371987,"Azzar Faire Guide","阿扎尔博览会向导")
u(371988,"Azzar Faire Guide","阿扎尔博览会向导")
u(371989,"Azzar Faire Guide","阿扎尔博览会向导")
u(371992,"Azzar Faire Guide","阿扎尔博览会向导")
u(371996,"Azzar Faire Server","阿扎尔博览会侍者")
u(371997,"Azzar Faire Server","阿扎尔博览会侍者")
u(372011,"Clingy Wonka","粘人的旺卡")
u(372012,"Cockroach","蟑螂")
u(372013,"Rat","老鼠")
u(372014,"Carnivaruz","卡尼瓦鲁兹")
u(372015,"Moss Elemental","苔藓元素")
u(372016,"Azzar Crawler","阿扎尔爬行者")
u(372017,"Juggling Volunteer","杂耍志愿者")
u(372018,"Saving Wonka","拯救旺卡")
u(372029,"Azzar Faire Lucky Box bought","已购买阿扎尔博览会幸运盒")
u(372032,"Skeptic Spirit","怀疑之灵")
u(372033,"Archaeologist","考古学家")
u(372034,"Seeds planted","已播下种子")
u(372035,"Corrupted animals eliminated","已清除腐化动物")
u(372036,"Carnivorous plant","食人植物")
u(372037,"Yth'qwa's Misfit Abomination","伊斯夸的畸形憎恶")
u(372038,"Erky","厄基")
u(372039,"Azzar Craghopper","阿扎尔岩跃者")
u(372040,"Azzar Howler","阿扎尔嚎叫者")
u(372041,"Azzar Swoop","阿扎尔猛禽")
u(372042,"Azzar Toad","阿扎尔蟾蜍")
u(372043,"Corrupted Azzar Craghopper","腐化的阿扎尔岩跳兽")
u(372044,"Corrupted Azzar Howler","腐化的阿扎尔嚎叫者")
u(372045,"Corrupted Azzar Swoop","腐化的阿扎尔猛禽")
u(372046,"Corrupted Azzar Toad","腐化的阿扎尔蟾蜍")
u(372047,"Intoxicated Faire Visitor","醉酒的博览会游客")
u(372048,"Beach Lover","海滩爱好者")
u(372049,"Beach Lover","海滩爱好者")
u(372050,"Beach Lover","海滩爱好者")
u(372051,"Beach Lover","海滩爱好者")
u(372054,"Dung Flies","粪蝇")
u(372061,"Roller Coaster Nut-Tightener","过山车拧螺母工")
u(372062,"Roller Coaster Nut-Tightener","过山车拧螺母工")
u(372063,"Roller Coaster Nut-Tightener","过山车拧螺母工")
u(372064,"Roller Coaster Nut-Tightener","过山车拧螺母工")
u(372065,"Roller Coaster Nut-Tightener","过山车拧螺母工")
u(372072,"Buzzed Faire Visitor","微醺的博览会游客")
u(372073,"Buzzed Faire Visitor","微醺的博览会游客")
u(372074,"Drunken Reveler","醉酒的狂欢者")
u(372075,"Drunken Reveler","醉酒的狂欢者")
u(372076,"Drunken Reveler","醉酒的狂欢者")
u(372077,"Drunken Reveler","醉酒的狂欢者")
u(372078,"Drunken Reveler","醉酒的狂欢者")
u(372079,"Drunken Reveler","醉酒的狂欢者")
u(372080,"Drunken Reveler","醉酒的狂欢者")
u(372081,"Drunken Reveler","醉酒的狂欢者")
u(372082,"Drunken Reveler","醉酒的狂欢者")
u(372083,"Drunken Reveler","醉酒的狂欢者")
u(372084,"Skittering Shadowfang","爬行影牙")
u(372085,"Shadowfang Hatchling","影牙幼蛛")
u(372086,"Malacnara","玛拉克纳拉")
u(372088,"Enthusiastic Visitor","热情的游客")
u(372089,"Enthusiastic Visitor","热情的游客")
u(372090,"Pig","猪")
u(372091,"Horse","马")
u(372092,"Bird","鸟")
u(372093,"Wolf","狼")
u(372094,"Elune","艾露恩")
u(372095,"Azzar Rat","阿扎尔老鼠")
u(372096,"Azzar Roach","阿扎尔蟑螂")
u(372097,"Azzar Moccasin","阿扎尔水蝮蛇")
u(372098,"Azzar Squirrel","阿扎尔松鼠")
u(372099,"Azzar Parrot","阿扎尔鹦鹉")
u(372100,"Azzar Spiderling","阿扎尔小蜘蛛")
u(372101,"Azzar Raccoon","阿扎尔浣熊")
u(372104,"Azzar Snake","阿扎尔蛇")
u(372105,"Roller Coaster Nut-Tightener","过山车拧螺母工")
u(372114,"Sayge","塞格")
u(372115,"Awakened Wrathful Guardian","觉醒的狂怒守护者")
u(372119,"Webbed Faire-goer","被网住的博览会游客")
u(372120,"Mud Slime","泥浆软泥怪")
u(372121,"Noggenfogger Mycologist","诺格弗格真菌学家")
u(372122,"Noggenfogger Mycologist","诺格弗格真菌学家")
u(372124,"Beach Lover","海滩爱好者")
u(372125,"Beach Lover","海滩爱好者")
u(372128,"Bearmo the Curious","好奇的贝尔莫")
u(372162,"Azzar Swoop","阿扎尔猛禽")
u(372163,"Azzar Faire Guard","暗月马戏团守卫")
u(372164,"Sommelier","侍酒师")
u(372165,"Sommelier","侍酒师")
u(372166,"Drunken Reveler","醉酒的狂欢者")
u(372168,"Azzar Faire Guard","暗月马戏团守卫")
u(372169,"Vicious Rat","凶猛的老鼠")
u(372175,"Selma","塞尔玛")
u(372176,"Amadeus","阿马德乌斯")
u(372177,"Kilag","基拉格")
u(372179,"Refreshing Water Delivered","已送达清凉泉水")
u(372180,"Bridda","布里达")
u(372790,"Hymir","希米尔")
u(372792,"Cocoon Remains","蛛茧残骸")
u(372793,"Rescued Faire-goer","获救的博览会游客")
u(372794,"Old Reelix","老里利克斯")
u(372795,"Krakkle","克拉克尔")
u(372796,"Unlucky Faire-goer","倒霉的博览会游客")
u(372797,"Unlucky Faire-goer","倒霉的博览会游客")
u(372798,"Unlucky Faire-goer","倒霉的博览会游客")
u(373386,"Mushroomorphosis","蘑菇变形术")
u(379183,"Light Crystal","圣光水晶")
u(9102000,"Lord Vasile","瓦西里勋爵")
u(9102001,"Sinrunner Blanchy","罪奔者布兰契")
u(9102002,"Sinheart","罪心")
u(9102010,"Prince Renathal","雷纳索尔王子")
u(9102011,"Rendle","伦德尔")
u(9102012,"Cudgelface","棍脸")
u(9102013,"Lord Chamberlain","宫务大臣")
u(9102014,"Defiant Soul","顽抗的灵魂")
u(9102015,"Darkhaven Coachman","暗湾镇马车夫")
u(9102016,"Rendle","伦德尔")
u(9102017,"Cudgelface","棍脸")
u(9102018,"Lord Chamberlain","宫务大臣")
u(9102019,"Nadjia the Mistblade","娜德佳，迷雾之刃")
u(9102020,"Lord Chamberlain","宫务大臣")
u(9102021,"Darkhaven Coachman","暗湾镇马车夫")
u(9102022,"Lord Chamberlain","宫务大臣")
u(9102023,"Mistress Mihaela","米哈埃拉夫人")
u(9102024,"Dormant Stoneborn","休眠的石裔魔")
u(9102025,"General Kaal","卡尔将军")
u(9102026,"Myskia","密丝吉亚")
u(9102027,"Lord Chamberlain","宫务大臣")
u(9102028,"Sire Denathrius","德纳修斯大帝")
u(9102029,"The Tithelord","什一税领主")
u(9102030,"The Fearstalker","恐惧潜猎者")
u(9102031,"The Stonewright","顽石匠")
u(9102032,"The Countess","女伯爵")
u(9102033,"Echelon","艾谢朗")
u(9102034,"Prison Warden","监狱典狱官")
u(9102035,"Lord Chamberlain","宫务大臣")
u(9102036,"Echelon","艾谢朗")
u(9102037,"Temel","特梅尔")
u(9102038,"Echelon","艾谢朗")
u(9102039,"Lord Chamberlain","宫务大臣")
u(9102040,"Sire Denathrius","德纳修斯大帝")
u(9102041,"The Accuser","指控官")
u(9102042,"The Fearstalker","恐惧潜猎者")
u(9102043,"Sinreader Nicola","读罪者尼古拉")
u(9102044,"Houndmaster Loksey","驯犬者洛克希")
u(9102045,"Flockmaster Sergio","蝠群大师塞尔吉奥")
u(9102046,"Duskterror","暮色恐魔")
u(9102047,"Houndmaster Loksey","驯犬者洛克希")
u(9102048,"The Fearstalker","恐惧潜猎者")
u(9102049,"Crimelord Tiana","犯罪领主蒂安娜")
u(9102050,"Yoshai the Merciless","无情的约沙伊")
u(9102051,"Truulax","图鲁拉克斯")
u(9102052,"Honored Hopebreaker","尊贵的碎望者")
u(9102053,"The Accuser","指控官")
u(9102054,"The Accuser","指控官")
u(9102055,"The Accuser","指控官")
u(9102056,"General Draven","德莱文将军")
u(9102057,"Watchmaster Boromod","守望大师波罗莫德")
u(9102058,"Tactician Sakaa","战术家萨卡")
u(9102059,"General Draven","德莱文将军")
u(9102060,"Stonehead","石头脑袋")
u(9102061,"Lost Sybille","迷失的希比尔")
u(9102062,"Theotar","西奥塔")
u(9102063,"Tubbins","塔宾斯")
u(9102064,"Theotar","西奥塔")
u(9102065,"Theotar","西奥塔")
u(9102066,"Theotar","西奥塔")
u(9102067,"Sinfall Lift Attendant","堕罪堡升降梯侍者")
u(9102068,"Breakfist","碎拳")
u(9102069,"Theotar","西奥塔")
u(9102070,"Vorpalia","沃帕莉亚")
u(9102071,"Sinfall Mirror Attendant","堕罪堡魔镜侍者")
u(9102072,"Prince Renathal","雷纳索尔王子")
u(9102073,"Anima-Starved Moth","渴求心能的飞蛾")
u(9102074,"The Accuser","指控官")
u(9102075,"General Draven","德莱文将军")
u(9102076,"Projection of Prince Renathal","雷纳索尔王子的投影")
u(9102077,"Horde Emissary","部落大使")
u(9102078,"Alliance Emissary","联盟特使")
u(9102083,"Devourer Mite","吞噬者螨虫")
u(9102084,"Unbidden Worldeater","不请自来的噬界者")
u(9102085,"Famished Straggler","饥肠辘辘的落单者")
u(9102086,"Avowed Zealot","宣罪者狂热者")
u(9102087,"Carved Lookout","雕石哨兵")
u(9102088,"Inquisitor Stelia","审判官斯泰莉亚")
u(9102089,"Inquisitor Vilhelm","审判官维尔海姆")
u(9102090,"Avowed Ritualist","宣罪者祭师")
u(9102091,"Crimson Assassin","猩红刺客")
u(9102092,"Ravenous Thirstlurker","贪婪的渴血潜伏者")
u(9102093,"Invasive Mite","入侵螨虫")
u(9102094,"Hopebreaker Marku","碎望者马库")
u(9102095,"Hopebreaker Vilstav","碎望者维尔斯塔夫")
u(9102096,"Hopebreaker Mursa","碎望者穆尔萨")
u(9102097,"The Fearstalker","恐惧潜猎者")
u(9102098,"Forbidden Scribe","禁忌抄写员")
u(9102099,"Marquis Pummeler","侯爵痛击者")
u(9102100,"Scorched Bandit","焦灼的强盗")
u(9102101,"Blistering Ash Ghoul","炽热的灰烬食尸鬼")
u(9102102,"Sire Ladinas","拉迪纳斯勋爵")
u(9102103,"Lurking Monitor","潜伏的监视者")
u(9102104,"Grand Monitor Rorok","大监视者罗罗克")
u(9102105,"Chamberlain's Warden","宫务大臣的守卫")
u(9102106,"Depraved Collector","堕落的收集者")
u(9102107,"Lord Chamberlain","宫务大臣")
u(9102108,"Menagerie Beastwarden","兽栏看守者")
u(9102109,"Menagerie Gargon","兽栏加尔贡")
u(9102110,"Echelon's Gargoyle","艾谢朗的石像鬼")
u(9102111,"Bloated Gorger","膨胀的饕餮者")
u(9102114,"Myskia","密丝吉亚")
u(9102115,"General Kaal","卡尔将军")
u(9102116,"The Accuser","指控官")
u(9102117,"Prison Warden","监狱典狱官")
u(9102118,"Darkhaven Carriage","暗湾镇马车")
u(9102119,"Riding Bat","蝙蝠")
u(9102120,"Rendle","伦德尔")
u(9102121,"Nadjia the Mistblade","娜德佳，迷雾之刃")
u(9102126,"The Accuser","指控官")
u(9102127,"Camille","卡米尔")
u(9102128,"Lord Chamberlain","宫务大臣")
u(9102131,"Pridefall Carriage","傲堕马车")
u(9102132,"Darkhaven Carriage","暗湾镇马车")
u(9102133,"Rendle","伦德尔")
u(9102134,"Lord Chamberlain","宫务大臣")
u(9102135,"Carriage Nightmare","马车梦魇")
u(9102136,"General Draven","德莱文将军")
u(9102137,"Darkhaven Coachman","暗湾镇马车夫")
u(9102138,"Nadjia the Mistblade","娜德佳，迷雾之刃")
u(9102139,"Innkeeper Sorrowgrave","旅店老板哀墓")
u(9102140,"Provisioner Thessaly","补给官塞萨莉")
u(9102141,"Quartermaster Vellum","军需官维勒姆")
u(9102142,"Innkeeper Mirelle","旅店老板米蕾尔")
u(9102196,"Mirror Attendant","魔镜侍从")
u(9102197,"Mirror Shimmer","镜面微光")
u(9102198,"Ambient Sound","环境音效")
u(9102199,"Pridefall Dredger","傲堕泥仆")
u(9102200,"Stone Fiend","石魔")
u(9102201,"Darkhaven Debtor","暗湾镇负债者")
u(9102202,"Vesper Bat","暮色蝙蝠")
u(9102203,"Crypt Beetle","地穴甲虫")
u(9102204,"Horrific Bonemauler","骇人碎骨者")
u(9102205,"Fiendish Terrorwing","凶恶恐翼蝠")
u(9102206,"Manor Leecher","庄园吸血虫")
u(9102207,"Revendreth Rat","雷文德斯老鼠")
u(9102208,"Bladewing Guard","刃翼卫兵")
u(9102209,"Briarbane Cavalier","棘祸骑兵")
u(9102210,"Briarbane Footman","棘祸步兵")
u(9102211,"Sinstone Roach","罪碑蟑螂")
u(9102212,"Stoneborn Rebel","石裔魔叛军")
u(9102213,"Bonemauler Alpha","碎骨者头领")
u(9102214,"Devourer Mite","吞噬者螨虫")
u(9102215,"Animus Mite","心能螨虫")
u(9102216,"Manifestation of Pride","傲慢具象")
u(9102217,"Docile Devourer","温顺的吞噬者")
u(9102218,"Carved Sniffer","雕石嗅探兽")
u(9102219,"Retained Trafficker","受雇走私者")
u(9102220,"Ebon Crawler","黑檀爬行者")
u(9102221,"Briarbane Sentinel","棘祸哨兵")
u(9102222,"Arrogant Soul","傲慢的灵魂")
u(9102223,"Darkhaven Dredger","暗湾镇泥仆")
u(9102224,"Venthyr Harvester","温西尔收割者")
u(9102225,"Stonevigil Collector","石哨收集者")
u(9102226,"Gargon Oppressor","加尔贡压迫者")
u(9102227,"Fiendish Anima Thief","凶恶的心能窃贼")
u(9102228,"Stonevigil Citizen","石哨市民")
u(9102229,"Lurking Bonemauler","潜伏的碎骨者")
u(9102230,"Muckpool Vandal","泥潭破坏者")
u(9102231,"Ripened Laborer","成熟的劳工")
u(9102232,"Starving Dredbat","饥饿的泥蝠")
u(9102233,"Aggressive Bonemauler","好斗的碎骨者")
u(9102234,"Wanecrypt Watcher","枯穴守望者")
u(9102235,"Honored Hopebreaker","尊贵的碎望者")
u(9102236,"Shaping Gargon","塑形加尔贡")
u(9102237,"Lurking Fearspinner","潜伏的惧织蛛")
u(9102238,"Ravenous Thirstlurker","贪婪的渴血潜伏者")
u(9102239,"Engorged Fearspinner","饱食的惧织蛛")
u(9102240,"Malicious Hopebreaker","恶毒的碎愿者")
u(9102241,"Lodge Watcher","猎屋守望者")
u(9102242,"Loyalist Fearleacher","保皇派汲惧者")
u(9102243,"Scavenging Bonemauler","拾荒碎骨者")
u(9102244,"Thirsting Mite","饥渴螨虫")
u(9102245,"Dread Crawler","恐惧爬行者")
u(9102246,"Blackbale Extortionist","黑囊勒索者")
u(9102247,"Chalice Resident","圣杯区居民")
u(9102248,"District Aristocrat","城区贵族")
u(9102249,"Darkwall Betrayer","暗墙背叛者")
u(9102250,"Chalice Dredger","圣杯区泥仆")
u(9102251,"Avowed Absolutist","宣罪者绝对派")
u(9102252,"Avowed Tormentor","宣罪者折磨者")
u(9102254,"Stone Legion Lookout","顽石军团瞭望员")
u(9102255,"Darkwall Suppresser","暗墙镇压者")
u(9102256,"Avowed Usher","宣罪者引路人")
u(9102257,"Depraved Guarantor","堕落的担保人")
u(9102258,"Depraved Caregiver","堕落的看护者")
u(9102259,"Fugitive Soul","逃亡的灵魂")
u(9102260,"Carved Tracker","雕石追踪者")
u(9102262,"Excavation Enforcer","发掘场执行者")
u(9102263,"Nefarious Collector","邪恶的收集者")
u(9102264,"Entombed Soul","被掩埋的灵魂")
u(9102265,"Beleaguered Excavator","受困的发掘者")
u(9102266,"Redelav Attendant","雷德拉夫侍从")
u(9102267,"Redelav Footman","雷德拉夫步兵")
u(9102268,"Redelav Steward","雷德拉夫管家")
u(9102269,"Old Gate Dredger","旧门泥仆")
u(9102270,"Sinstone Rampager","罪碑暴怒者")
u(9102271,"Archivam Assassin","典藏院刺客")
u(9102272,"Armed Protector","武装保护者")
u(9102273,"Carousing Aristocrat","狂欢的贵族")
u(9102274,"Chiseled Bandog","凿石獒犬")
u(9102275,"Royal Servant","皇室仆从")
u(9102276,"Ambitious Duelist","野心勃勃的决斗者")
u(9102277,"Stoneborn Keeper","石裔魔看守者")
u(9102278,"Noble Patron","贵族赞助人")
u(9102279,"Malevolent Minion","恶毒的爪牙")
u(9102280,"Dutiful Laborer","尽职的劳工")
u(9102281,"Carved Servant","雕石仆从")
u(9102282,"Bog Dredger","沼泽泥仆")
u(9102283,"Crazed Ash Ghoul","疯狂的灰烬食尸鬼")
u(9102284,"Blistering Ash Ghoul","炽热的灰烬食尸鬼")
u(9102285,"Abandoned Ash Ghoul","被遗弃的灰烬食尸鬼")
u(9102286,"Desiccation Refugee","枯竭难民")
u(9102287,"Ashen Ravager","灰烬破坏者")
u(9102288,"Shrouded Marauder","蒙面劫掠者")
u(9102289,"Stone Legion Enforcer","顽石军团执行者")
u(9102290,"Dread Spinner","恐惧织蛛")
u(9102291,"Mad Ward","疯狂的受护者")
u(9102292,"Feral Ritualist","狂野祭师")
u(9102293,"Blistering Inquisitor","灼热审判官")
u(9102294,"Dredbat Handler","泥蝠驯养师")
u(9102295,"The Fearstalker","恐惧潜猎者")
u(9102296,"The Accuser","指控官")
u(9102297,"Avowed Warden","宣罪者典狱官")
u(9102298,"Nathrian Raider","纳斯利亚掠袭者")
u(9102299,"Castellan Gorvane","城主戈尔万")
u(9102300,"Forest Spider","森林蜘蛛")
u(9102301,"Forest Spider","森林蜘蛛")
u(9102302,"Forest Spider","森林蜘蛛")
u(9102319,"Blistering Ash Ghoul","炽热的灰烬食尸鬼")
u(9199800,"Darkhaven Carriage","暗湾镇马车")
u(9199801,"Lord Chamberlain","宫务大臣")
u(9199802,"Darkhaven Carriage","暗湾镇马车")
u(9199803,"General Draven","德莱文将军")
u(9199804,"Lord Chamberlain","宫务大臣")
u(9199805,"Rendle","伦德尔")
u(9199806,"Scene Director","场景导演")
u(9199807,"Traveler","旅行者")
u(9199810,"Darkhaven Carriage","暗湾镇马车")
u(9199811,"Lord Chamberlain","宫务大臣")
u(9199812,"Nadjia the Mistblade","娜德佳，迷雾之刃")
u(9199813,"Darkhaven Carriage","暗湾镇马车")
u(9199814,"Darkhaven Carriage","暗湾镇马车")
u(9199815,"Lord Chamberlain","宫务大臣")
u(9199816,"Nadjia the Mistblade","娜德佳，迷雾之刃")
u(9199817,"Scene Director","场景导演")
u(9199818,"Traveler","旅行者")
u(9199820,"The Accuser","指控官")
u(9199830,"Prince Renathal","雷纳索尔王子")
u(9199831,"Theotar","西奥塔")
u(9199832,"Venthyr Exile","温西尔流放者")
u(9199833,"Venthyr Exile","温西尔流放者")
u(9199834,"Venthyr Exile","温西尔流放者")
u(9199835,"Venthyr Exile","温西尔流放者")
u(9199836,"Venthyr Exile","温西尔流放者")
u(9199837,"Venthyr Exile","温西尔流放者")
u(9199838,"Prince Renathal","雷纳索尔王子")
u(9199850,"Anima Spirit","心能之灵")
u(9199851,"Anima Spirit","心能之灵")
u(9199852,"Anima Spirit","心能之灵")
u(9199853,"Anima Spirit","心能之灵")
u(9199854,"Anima Spirit","心能之灵")
u(9199855,"Anima Spirit","心能之灵")
u(9199856,"Anima Spirit","心能之灵")
u(9199857,"Anima Spirit","心能之灵")
u(9199858,"Anima Spirit","心能之灵")
u(9199859,"Anima Spirit","心能之灵")
u(9199990,"Scene darkhaven_coach","场景：暗湾镇马车")
u(9199991,"Scene exodus","场景：大撤离")
u(9199992,"Scene mirror_truth","场景：真实之镜")
u(9199993,"Scene pridefall_coach","场景：傲堕马车")
u(9426000,"The Abominable Greench","讨厌的格林奇")
u(9426001,"Greatfather Winter","冬天爷爷")
u(9426002,"Stolen Sleigh","被盗的雪橇")
u(9426003,"Metzen the Reindeer","驯鹿梅森")
u(9426004,"Harnessed Reindeer","套着挽具的驯鹿")
u(9426005,"Harnessed Reindeer","套着挽具的驯鹿")
u(9426006,"Harnessed Reindeer","套着挽具的驯鹿")
u(9426007,"Freed Reindeer","重获自由的驯鹿")
u(9426008,"Goblin Bomb-Bot","地精炸弹机器人")
u(9426009,"Wrapped Present","包装好的礼物")
u(9426010,"Little Greench","小格林奇")
u(9426011,"Present Bomb","礼物炸弹")
u(9426012,"Greench Gremlin","格林奇小魔怪")
u(9426013,"Abominable Brute","讨厌的蛮徒")
u(9426014,"Grumpy Snowman","暴躁的雪人")
u(9426015,"Stolen Sleigh","被盗的雪橇")
u(9426016,"Present Bomb Ring","礼物炸弹环")
u(9997102,"Azzar Faire Portal Used","已使用的阿扎尔博览会传送门")
u(9997103,"Scanned","已扫描")
u(9997600,"Fire Eater","吞火者")
u(9997601,"Fire Eater","吞火者")
u(9997602,"Fire Eater","吞火者")
u(9997603,"Azzar Faire Assistant","暗月马戏团助手")
u(9997795,"Brew Zone","酿酒区")
u(9997796,"Deep Sea Turtle","深海巨龟")
u(9997810,"Azzar Faire Portal","阿扎尔博览会传送门")

-- Objects (25 new + 1 renamed)
pfDB["objects"]["enUS"][2300134]="Sleeper's Mushroom"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300134]=nil end
pfDB["objects"]["zhCN"][2300134]="沉睡者蘑菇"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300134]=nil end
pfDB["objects"]["enUS"][2300135]="Trash"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300135]=nil end
pfDB["objects"]["zhCN"][2300135]="垃圾"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300135]=nil end
pfDB["objects"]["enUS"][2300137]="Troll Bone"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300137]=nil end
pfDB["objects"]["zhCN"][2300137]="巨魔骸骨"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300137]=nil end
pfDB["objects"]["enUS"][2300138]="Cursed Vrykul Bone"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300138]=nil end
pfDB["objects"]["zhCN"][2300138]="被诅咒的维库人骸骨"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300138]=nil end
pfDB["objects"]["enUS"][2300139]="Contemporary Bone"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300139]=nil end
pfDB["objects"]["zhCN"][2300139]="近代骸骨"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300139]=nil end
pfDB["objects"]["enUS"][2300141]="Yth'qwa sample"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300141]=nil end
pfDB["objects"]["zhCN"][2300141]="伊斯夸样本"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300141]=nil end
pfDB["objects"]["enUS"][2300146]="Beer Mug"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300146]=nil end
pfDB["objects"]["zhCN"][2300146]="啤酒杯"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300146]=nil end
pfDB["objects"]["enUS"][2300150]="Glass Shards"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300150]=nil end
pfDB["objects"]["zhCN"][2300150]="玻璃碎片"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300150]=nil end
pfDB["objects"]["enUS"][2300176]="Yth'qwa sample"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300176]=nil end
pfDB["objects"]["zhCN"][2300176]="伊斯夸样本"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300176]=nil end
pfDB["objects"]["enUS"][2300177]="Yth'qwa sample"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300177]=nil end
pfDB["objects"]["zhCN"][2300177]="伊斯夸样本"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300177]=nil end
pfDB["objects"]["enUS"][2300178]="Yth'qwa sample"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300178]=nil end
pfDB["objects"]["zhCN"][2300178]="伊斯夸样本"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300178]=nil end
pfDB["objects"]["enUS"][2300179]="Yth'qwa sample"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300179]=nil end
pfDB["objects"]["zhCN"][2300179]="伊斯夸样本"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300179]=nil end
pfDB["objects"]["enUS"][2300180]="Yth'qwa sample"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300180]=nil end
pfDB["objects"]["zhCN"][2300180]="伊斯夸样本"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300180]=nil end
pfDB["objects"]["enUS"][2300181]="Yth'qwa sample"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300181]=nil end
pfDB["objects"]["zhCN"][2300181]="伊斯夸样本"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300181]=nil end
pfDB["objects"]["enUS"][2300250]="Banana Bunch"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300250]=nil end
pfDB["objects"]["zhCN"][2300250]="Banana Bunch"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300250]=nil end
pfDB["objects"]["enUS"][2300594]="Ancient Troll Chest"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300594]=nil end
pfDB["objects"]["zhCN"][2300594]="远古巨魔宝箱"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300594]=nil end
pfDB["objects"]["enUS"][2300595]="Fossilized Remains of Yth'qwa"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][2300595]=nil end
pfDB["objects"]["zhCN"][2300595]="伊斯夸的化石遗骸"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][2300595]=nil end
pfDB["objects"]["enUS"][9101003]="Spilled Anima Canister"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][9101003]=nil end
pfDB["objects"]["zhCN"][9101003]="倾倒的心能罐"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][9101003]=nil end
pfDB["objects"]["enUS"][9101004]="Anima Cage"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][9101004]=nil end
pfDB["objects"]["zhCN"][9101004]="心能牢笼"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][9101004]=nil end
pfDB["objects"]["enUS"][9101007]="Hidden Sinstone Fragment"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][9101007]=nil end
pfDB["objects"]["zhCN"][9101007]="隐藏的罪碑碎片"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][9101007]=nil end
pfDB["objects"]["enUS"][9101012]="Scorched Plank"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][9101012]=nil end
pfDB["objects"]["zhCN"][9101012]="焦黑的木板"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][9101012]=nil end
pfDB["objects"]["enUS"][9101013]="Forcefully Fragrant Fronds"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][9101013]=nil end
pfDB["objects"]["zhCN"][9101013]="浓郁芳香的蕨叶"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][9101013]=nil end
pfDB["objects"]["enUS"][9101014]="Grave Gravel"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][9101014]=nil end
pfDB["objects"]["zhCN"][9101014]="墓地砂砾"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][9101014]=nil end
pfDB["objects"]["enUS"][9101015]="Spicy Scorchshroom"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][9101015]=nil end
pfDB["objects"]["zhCN"][9101015]="辛辣焦菇"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][9101015]=nil end
pfDB["objects"]["enUS"][9101016]="Luminous Lightroot"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][9101016]=nil end
pfDB["objects"]["zhCN"][9101016]="发光光根"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][9101016]=nil end
pfDB["objects"]["enUS"][9900008]="Rock Smasher"; if pfDB["objects"]["enUS-tbc"] then pfDB["objects"]["enUS-tbc"][9900008]=nil end
pfDB["objects"]["zhCN"][9900008]="碎岩者"; if pfDB["objects"]["zhCN-tbc"] then pfDB["objects"]["zhCN-tbc"][9900008]=nil end

-- Quests (131 new quests from 2026-12-17 update)
pfDB["quests"]["data"][101100]={["lvl"]=-1}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][101100]=nil end
pfDB["quests"]["enUS"][101100]={["D"]="The war is not won by standing at the gates, hero. Take the field in any battleground or arena and cut down the enemy wherever you find them.",["O"]="Land 50 killing blows on enemy players in battlegrounds or arenas.",["T"]="Battlefield Reaper"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][101100]=nil end
pfDB["quests"]["zhCN"][101100]={["D"]="英雄，站在城门前可赢不了战争。踏入任意战场或竞技场，无论在何处遭遇敌人，都将他们斩于马下。",["O"]="在战场或竞技场中对敌方玩家造成50次最后一击。",["T"]="战场收割者"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][101100]=nil end
pfCoA.imported[101100]=true; pfCoA.friendText[101100]=true
pfDB["quests"]["data"][101101]={["lvl"]=-1}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][101101]=nil end
pfDB["quests"]["enUS"][101101]={["D"]="Every foe fights differently. Learn them all. Defeat enemy players of five different classes in battlegrounds or arenas.",["O"]="Land killing blows on enemy players of 5 different classes in battlegrounds or arenas.",["T"]="Know Your Enemy"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][101101]=nil end
pfDB["quests"]["zhCN"][101101]={["D"]="每个敌人的战斗方式各不相同，你必须全部洞悉。在战场或竞技场中击败五种不同职业的敌方玩家。",["O"]="在战场或竞技场中对5种不同职业的敌方玩家造成最后一击。",["T"]="知己知彼"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][101101]=nil end
pfCoA.imported[101101]=true; pfCoA.friendText[101101]=true
pfDB["quests"]["data"][101102]={["lvl"]=-1}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][101102]=nil end
pfDB["quests"]["enUS"][101102]={["D"]="One victory is luck. Three in a row is a message. Win three battlegrounds without a loss, and do not leave the field before the battle is decided.",["O"]="Win 3 battlegrounds in a row.",["T"]="Unbroken Banner"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][101102]=nil end
pfDB["quests"]["zhCN"][101102]={["D"]="赢一场靠运气，三连胜才是实力的宣言。连续赢得三场战场且不能战败，并且在胜负揭晓前绝不可离开战场。",["O"]="连续赢得3场战场胜利。",["T"]="不倒战旗"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][101102]=nil end
pfCoA.imported[101102]=true; pfCoA.friendText[101102]=true
pfDB["quests"]["data"][101103]={["lvl"]=-1}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][101103]=nil end
pfDB["quests"]["enUS"][101103]={["D"]="Those who walk the High-Risk path wager everything they carry. Hunt five different High-Risk players in the open world and take their wager.",["O"]="Land killing blows on 5 different High-Risk players in the open world.",["T"]="High-Risk Hunter"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][101103]=nil end
pfDB["quests"]["zhCN"][101103]={["D"]="踏上高风险之路的人，押上的是自己身上的一切。在野外猎杀五名不同的高风险模式玩家，夺走他们的赌注。",["O"]="在野外对5名不同的高风险模式玩家造成最后一击。",["T"]="高风险猎手"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][101103]=nil end
pfCoA.imported[101103]=true; pfCoA.friendText[101103]=true
pfDB["quests"]["data"][101104]={["lvl"]=-1}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][101104]=nil end
pfDB["quests"]["enUS"][101104]={["D"]="Any fool can win a single fight. Defeat five different High-Risk players in the open world without falling once. If you die, the count starts over.",["O"]="Land killing blows on 5 different High-Risk players in the open world without dying.",["T"]="High-Risk Rampage"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][101104]=nil end
pfDB["quests"]["zhCN"][101104]={["D"]="随便哪个蠢货都能赢下一场战斗。在一次都不阵亡的情况下，于野外击败五名不同的高风险模式玩家。只要你死亡，计数就会重新开始。",["O"]="在不阵亡的情况下，在野外对5名不同的高风险模式玩家造成最后一击。",["T"]="高风险狂潮"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][101104]=nil end
pfCoA.imported[101104]=true; pfCoA.friendText[101104]=true
pfDB["quests"]["data"][255022]={["lvl"]=21,["start"]={["U"]={255296}},["end"]={["U"]={255296}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][255022]=nil end
pfDB["quests"]["enUS"][255022]={["D"]="The human fort atop the mountain has long been too close for comfort. Warchief Thrall ordered us to leave them alone, and leave them alone we have, as they had done the same in kind.$B$BBut yesterday my daughter was cut down by human blade, and though she lives, it is only by the strength of her will. She is not a warrior, she was only gathering food for our dinner.$B$BThe peace our warchief wishes will not happen while they seek bloodshed, I am sure he too will understand.",["O"]="Slay Theramore Marines and Theramore Menders at Fort Airheart",["T"]="Blood Must Have Blood"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][255022]=nil end
pfDB["quests"]["zhCN"][255022]={["D"]="山顶上那座人类要塞离我们实在太近，早已让人如鲠在喉。大酋长萨尔曾下令让我们不要去招惹他们，我们也一直照办，而他们此前同样与我们井水不犯河水。$B$B可就在昨天，我的女儿倒在了人类的利刃之下，如今能保住性命，全凭她顽强的意志。她根本不是战士，只是去为我们采集晚饭的食材罢了。$B$B只要他们还在嗜血挑衅，大酋长所期盼的和平就绝无可能实现，我相信他也会理解的。",["O"]="在艾尔哈特堡击杀塞拉摩海军陆战队员和塞拉摩治愈者。",["T"]="血债血偿"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][255022]=nil end
pfCoA.imported[255022]=true; pfCoA.friendText[255022]=true
pfDB["quests"]["data"][255023]={["lvl"]=21,["start"]={["U"]={255297}},["end"]={["U"]={255297}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][255023]=nil end
pfDB["quests"]["enUS"][255023]={["D"]="You...please, listen...$B$BWhen they left me for dead...they said Captain Farran...ordered them to attack...$B$B...Wants war...with Taurajo...$B$B<The Tauren seems to be struggling to talk through her injuries, but it sounds like you should kill this Captain Farran.>",["O"]="Kill Captain Farran at Fort Airheart.",["T"]="Daelin's Legacy"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][255023]=nil end
pfDB["quests"]["zhCN"][255023]={["D"]="你……求你，听我说……$B$B他们以为我死了，丢下我的时候……说……是法伦上尉……下令让他们发动袭击的……$B$B……他想向……陶拉祖……开战……$B$B<这名牛头人似乎正忍着伤痛艰难地吐字，但听她的意思，你应该去杀掉这个法伦上尉。>",["O"]="在艾尔哈特堡击杀法伦上尉。",["T"]="戴林的遗产"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][255023]=nil end
pfCoA.imported[255023]=true; pfCoA.friendText[255023]=true
pfDB["quests"]["data"][255024]={["lvl"]=21,["start"]={["U"]={255283}},["end"]={["U"]={255283}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][255024]=nil end
pfDB["quests"]["enUS"][255024]={["D"]="Wait!$B$B<The human, surprisingly, seems to speak mostly fluent orcish.>$B$BBefore you kill me, at least hear me out, I'm not your enemy. None of us are supposed to be, war with the Horde is the last thing Lady Proudmoore wants. Our orders were to keep the peace, but our captain was originally one of Daelin's men, seems like he's still more loyal to his old Grand Admiral than he is to Lady Proudmoore...$B$BNot that I can blame only him, I was the only one who spoke up against him, so I've been deemed a traitor. I know you don't have any reason to trust me, but I'd like to get out of here so I can report all this to Lady Proudmoore. She wants peace with your people, and I at least believe in her ideals...seems like I'm the only one.",["O"]="Escort Viktorin Newbery out of Fort Airheart",["T"]="Traitor Amongst Traitors"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][255024]=nil end
pfDB["quests"]["zhCN"][255024]={["D"]="慢着！$B$B<令人惊讶的是，这个人类竟然能说一口相当流利的兽人语。>$B$B在动手杀我之前，至少听我把话说完，我不是你的敌人。我们本都不该是你的敌人——与部落开战是普罗德摩尔女士最不愿看到的事情。我们接到的命令是维护和平，可我们的上尉原本是戴林的手下，看来比起普罗德摩尔女士，他依然更忠于他昔日的海军上将……$B$B不过我也不能只怪他一个人，这里只有我站出来反对过他，结果被他们打成了叛徒。我知道你没有任何理由信任我，但我希望能离开这里，把这一切如实禀报给普罗德摩尔女士。她渴望与你们的族人和平共处，至少我坚信她的理念……尽管这里似乎只有我一个人这样想。",["O"]="护送维克托林·纽伯里离开艾尔哈特堡。",["T"]="叛徒中的叛徒"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][255024]=nil end
pfCoA.imported[255024]=true; pfCoA.friendText[255024]=true
pfDB["quests"]["data"][865000]={["lvl"]=-1}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][865000]=nil end
pfDB["quests"]["enUS"][865000]={["D"]="You there! You look like you've got what it takes. Why don't you step into the arena and fight to the death.",["O"]="Participate in 10 1v1 Arena Matches",["T"]="Proving Grounds: 1v1 Rated"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][865000]=nil end
pfDB["quests"]["zhCN"][865000]={["D"]="那边的家伙！你看起来挺有两下子的。何不踏入竞技场，来一场生死搏杀呢？",["O"]="参加10场1v1竞技场比赛。",["T"]="试炼场：1v1评级赛"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][865000]=nil end
pfCoA.imported[865000]=true; pfCoA.friendText[865000]=true
pfDB["quests"]["data"][865001]={["lvl"]=-1}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][865001]=nil end
pfDB["quests"]["enUS"][865001]={["D"]="You there! You look like you've got what it takes. Why don't you step into the arena and fight to the death.",["O"]="Participate in 10 2v2 Arena Matches",["T"]="Proving Grounds: 2v2 Rated"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][865001]=nil end
pfDB["quests"]["zhCN"][865001]={["D"]="那边的家伙！你看起来挺有两下子的。何不踏入竞技场，来一场生死搏杀呢？",["O"]="参加10场2v2竞技场比赛。",["T"]="试炼场：2v2评级赛"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][865001]=nil end
pfCoA.imported[865001]=true; pfCoA.friendText[865001]=true
pfDB["quests"]["data"][865003]={["lvl"]=-1}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][865003]=nil end
pfDB["quests"]["enUS"][865003]={["D"]="Not quite ready to step into rated arenas? Want to prune your fighting toolkit before heading into the big-leagues? Skirmish Arenas will allow you to test your grit!  Skirmishes do not incur any rating loss and allow you to test your build in Arenas!",["O"]="Participate in 10 3v3 Skirmish Arena Matches",["T"]="Proving Grounds: 3v3 Skirmish"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][865003]=nil end
pfDB["quests"]["zhCN"][865003]={["D"]="还没准备好踏入评级竞技场？想在进军高端赛场前打磨一下自己的战斗技巧？竞技场练习赛正适合用来检验你的胆魄！练习赛不会扣除任何等级分，还能让你在竞技场中尽情测试你的配装与构筑！",["O"]="参加10场3v3竞技场练习赛。",["T"]="试炼场：3v3练习赛"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][865003]=nil end
pfCoA.imported[865003]=true; pfCoA.friendText[865003]=true
pfDB["quests"]["data"][866001]={["lvl"]=-1}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][866001]=nil end
pfDB["quests"]["enUS"][866001]={["D"]="Not quite ready to step into rated arenas? Want to prune your fighting toolkit before heading into the big-leagues? Skirmish Arenas will allow you to test your grit!  Skirmishes do not incur any rating loss and allow you to test your build in Arenas!",["O"]="Participate in 10 2v2 Skirmish Arena Matches",["T"]="Proving Grounds: 2v2 Skirmish"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][866001]=nil end
pfDB["quests"]["zhCN"][866001]={["D"]="还没准备好踏入评级竞技场？想在进军高端赛场前打磨一下自己的战斗技巧？竞技场练习赛正适合用来检验你的胆魄！练习赛不会扣除任何等级分，还能让你在竞技场中尽情测试你的配装与构筑！",["O"]="参加10场2v2竞技场练习赛。",["T"]="试炼场：2v2练习赛"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][866001]=nil end
pfCoA.imported[866001]=true; pfCoA.friendText[866001]=true
pfDB["quests"]["data"][1650201]={["lvl"]=-1,["start"]={["U"]={165611}},["end"]={["U"]={371902}},["obj"]={["I"]={9997101}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650201]=nil end
pfDB["quests"]["enUS"][1650201]={["D"]="The spectacular and sensational Azzar Faire is now open to all of you!$B$B<The promoter approaches you.>$B$BGet ready for an explosion of fun with thrilling games, amazing prizes, and the tropical charm of a paradise island!$B$BIf you dare to join the party, hand this coupon to Synix at the main entrance of the Azzar Faire. Don't think twice!$B$BGrab your ticket and visit the Azzar Faire!",["O"]="Deliver the Azzar Faire Promotional Ticket to Synix at the Azzar Faire.",["T"]="Azzar Faire"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650201]=nil end
pfDB["quests"]["zhCN"][1650201]={["D"]="盛大而轰动的阿扎尔博览会现已向所有人敞开大门！$B$B<阿扎尔博览会推广人向你走来。>$B$B准备好迎接一场欢乐狂潮吧——刺激的游戏、丰厚的奖品，还有天堂海岛般迷人的热带风情在等着你！$B$B如果你敢加入这场狂欢派对，就把这张宣传券交给阿扎尔博览会正门的赛尼克斯。别再犹豫了！$B$B拿起你的门票，来阿扎尔博览会尽情畅玩吧！",["O"]="将阿扎尔博览会宣传券交给阿扎尔博览会的赛尼克斯。",["T"]="阿扎尔博览会"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650201]=nil end
pfCoA.imported[1650201]=true; pfCoA.friendText[1650201]=true
pfDB["quests"]["data"][1650202]={["lvl"]=-1,["start"]={["U"]={371902}},["end"]={["U"]={371902}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650202]=nil end
pfDB["quests"]["enUS"][1650202]={["D"]="Before I let you loose in there, I need to give you the standard Goblin Security Screening. Nothing personal, you understand; it's Faire policy.$B$B<Synix steps out from behind the Faire map and waves a humming scanner over you.>$B$B<The scanner chirps and whirs as it scans you from head to toe. You notice a growing crowd of curious goblins watching the reading.>$B$BRelax, the technology is perfectly safe. Mostly. It only takes a few seconds and then you're free to have fun!",["O"]="Hold still while Synix runs her security scanner over you.",["T"]="Goblin Security Screening"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650202]=nil end
pfDB["quests"]["zhCN"][1650202]={["D"]="在放你进去尽情玩乐之前，我得先给你做一次标准的地精安检。别介意，你也理解，这是博览会的规定。$B$B<赛尼克斯从博览会地图后面走出来，挥舞着一台嗡嗡作响的扫描仪扫过你。>$B$B<扫描仪发出嘀嘀声和嗡鸣声，把你从头到脚扫了一遍。你注意到越聚越多好奇的地精正盯着上面的读数看。>$B$B放轻松，这项技术绝对安全——大体上是这样。只需几秒钟，然后你就可以尽情去玩了！",["O"]="站在原地别动，让赛尼克斯用安检扫描仪扫描你。",["T"]="地精安检"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650202]=nil end
pfCoA.imported[1650202]=true; pfCoA.friendText[1650202]=true
pfDB["quests"]["data"][1650203]={["lvl"]=-1,["start"]={["U"]={371902}},["end"]={["U"]={371902}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650203]=nil end
pfDB["quests"]["enUS"][1650203]={["D"]="The barely contained excitement, the blinding lights, and the shouts of pure joy from other visitors can be quite disorienting, I know. Thus, before diving into the fun, you would do well to locate the main points of interest.$B$BWe highly recommend checking out the big central tent, the fairgrounds, the beach bar, and of course, the roller coaster.$B$BOnce you've hit all the hot spots, swing back here!",["O"]="Speak with the workers to get more information about the main points of interest in the Azzar Faire.",["T"]="Faire Points of Interest"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650203]=nil end
pfDB["quests"]["zhCN"][1650203]={["D"]="我知道，难以抑制的兴奋感、耀眼的灯光，再加上其他游客发自内心的欢呼声，很容易让人晕头转向。因此，在投身欢乐之前，你最好先摸清各个主要热门景点的位置。$B$B我们强烈建议你去看看中央大帐篷、游乐区、海滩酒吧，当然，还有过山车。$B$B把这些热门景点都逛完之后，再回到这里找我吧！",["O"]="与工作人员交谈，了解阿扎尔博览会主要热门景点的更多信息。",["T"]="博览会热门景点"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650203]=nil end
pfCoA.imported[1650203]=true; pfCoA.friendText[1650203]=true
pfDB["quests"]["data"][1650204]={["lvl"]=-1,["start"]={["U"]={371902}},["end"]={["U"]={371903}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650204]=nil end
pfDB["quests"]["enUS"][1650204]={["D"]="I'd say you're in luck! Today a very special person is visiting us!$B$BGizmo, the creator and founder of our wonderful faire, is here in the park and has decided to share a delightful snack with all the leisure, culture, and fun enthusiasts. If you also live the faire with the same passion as he does, don't think twice and go meet him. You'll find him in the big central tent. I wouldn't miss this unique opportunity to meet the genius behind all this magic if I were you!",["O"]="Speak with Gizmo, the founder of the faire, in the big central tent.",["T"]="The Face of the Faire"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650204]=nil end
pfDB["quests"]["zhCN"][1650204]={["D"]="我得说你真是走运！今天有位非常特别的大人物来访！$B$B吉兹莫——我们这座精彩博览会的缔造者兼创始人——此刻就在园区里，并且决定与所有热爱休闲、文化与欢乐的同好们一起享用美味茶点。如果你也像他一样对博览会满怀热忱，就别犹豫了，快去见见他吧。他就在中央大帐篷里。换作是我，绝不会错过这个结识幕后天才的千载难逢的机会！",["O"]="前往中央大帐篷，与博览会创始人吉兹莫交谈。",["T"]="博览会的灵魂人物"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650204]=nil end
pfCoA.imported[1650204]=true; pfCoA.friendText[1650204]=true
pfDB["quests"]["data"][1650205]={["lvl"]=-1,["start"]={["U"]={371903}},["end"]={["U"]={371903}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650205]=nil end
pfDB["quests"]["enUS"][1650205]={["D"]="Friend! Here, take a pin! It's the latest souvenir from the Azzar Faire, and it's completely free for you. Wear it proudly as a symbol of this incredible faire.$B$B<Gizmo pins the souvenir on you.>$B$BBe honest, don't you feel that this room lacks a bit of color? The long faces of the investors... they don't reflect the true spirit of the faire. I understand their focus is solely on the money the business generates, but with the global success we are experiencing, they could afford to smile a bit more!$B$BLet's brighten up the atmosphere! Help me distribute these colorful pins and thank them for how well-invested their money is in this faire. It will be a good way to break the ice and do some networking. You never know when you might need someone with resources in the future, right?",["O"]="Give an Azzar Pin to the faire's main investors: Pipa, Aldara, Greely and Hobart.",["T"]="Those Who Bring the Dough"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650205]=nil end
pfDB["quests"]["zhCN"][1650205]={["D"]="朋友！来，拿一枚徽章吧！这是阿扎尔博览会最新推出的纪念品，完全免费送给你。自豪地戴上它，作为这座非凡博览会的象征。$B$B<吉兹莫把纪念徽章别在了你的身上。>$B$B说实话，你不觉得这屋里缺了点色彩吗？投资人们拉着一张张苦瓜脸……这可不符合博览会的真正精神。我理解他们眼里只有生意赚来的钱，但如今我们取得了举世瞩目的成功，他们也该多笑一笑嘛！$B$B让我们活跃一下气氛吧！帮我把这些色彩缤纷的徽章发给他们，感谢他们把资金投在了这座前景大好的博览会上。这既能打破僵局，也是拓展人脉的好办法。谁知道你以后什么时候会需要财力雄厚的人脉呢，对吧？",["O"]="将阿扎尔徽章交给博览会的主要投资人：皮帕、奥达拉、格里利和霍巴特。",["T"]="幕后金主"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650205]=nil end
pfCoA.imported[1650205]=true; pfCoA.friendText[1650205]=true
pfDB["quests"]["data"][1650206]={["lvl"]=-1,["start"]={["U"]={371904}},["end"]={["U"]={371904}},["obj"]={["I"]={558503}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650206]=nil end
pfDB["quests"]["enUS"][1650206]={["D"]="$R! Listen to me for a moment, okay?$B$BLook, I be a bit outta it. Da mushrooms from da troll temple put ya in orbit. Da ting is, my stash be out and I be needin' your help to get more. Da problem is, da Noggenfogger toxicologists be takin' control of da temple and its mushrooms, makin' it impossible to get any. Especially in dis state.$B$BWould ya do me da favor? Go into da temple and get a dozen mushrooms. It won't be too complicated; it'll take ya just a few minutes at most. Deal?",["O"]="Get 12 Sleeper's Mushrooms for Kamamaw Mojamba.",["T"]="The Troll Mushrooms"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650206]=nil end
pfDB["quests"]["zhCN"][1650206]={["D"]="$R！先听我说两句，行不？$B$B你看，我这会儿脑子有点飘。巨魔神庙里长出来的沉睡者蘑菇劲儿大得能把人送上天。问题是，我的存货全用光了，得靠你帮我再弄点来。麻烦在于，诺格弗格的毒理学家占了神庙，把蘑菇全给霸占了，根本没法拿到——尤其是以我现在的这副状态。$B$B能帮我个忙吗？去神庙里摘一打沉睡者蘑菇回来。不会太麻烦的，顶多花你几分钟。一言为定？",["O"]="为卡玛莫·莫赞巴收集12个沉睡者蘑菇。",["T"]="巨魔蘑菇"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650206]=nil end
pfCoA.imported[1650206]=true; pfCoA.friendText[1650206]=true
pfDB["quests"]["data"][1650207]={["lvl"]=-1,["start"]={["U"]={371905}},["end"]={["U"]={371906}},["obj"]={["I"]={558525,558535}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650207]=nil end
pfDB["quests"]["enUS"][1650207]={["D"]="Those damn Finner Wonka's hawkstrider chicks drive me crazy. Their bulging, squeaky, boiled egg eyes represent everything I hate. It's not just a personal opinion; those birds are truly a plague on this island. Do me a favor and grab a sledgehammer to crack their eggshells like nuts. My rifle will also do it.$B$B<A malicious smile spreads across Nohana's face.>$B$BOnce you are done, display their corpses to Finner Wonka.$B$BThe island needs control, and we will ensure it at gunpoint.",["O"]="Shoot 7 Wild Wonkas and take their remains to Finner Wonka.",["T"]="Hunting Wonkas"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650207]=nil end
pfDB["quests"]["zhCN"][1650207]={["D"]="芬纳·旺卡养的那些该死的陆行鸟雏鸟快把我逼疯了。它们那双鼓溜溜、吱吱叫、活像水煮蛋的眼睛，简直集齐了我讨厌的一切。这可不只是我的个人偏见，那些鸟在这座岛上简直是一场瘟疫。帮我个忙，抡起大锤像敲坚果一样砸碎它们的蛋壳吧——用我的步枪也行。$B$B<诺哈娜·埃罗尔的脸上浮现出一丝恶意的笑容。>$B$B等你办完事，就把它们的尸体亮给芬纳·旺卡看。$B$B这座岛需要管控，而我们将用枪口来确保这一点。",["O"]="射杀7只野生旺卡，并将它们的残骸带给芬纳·旺卡。",["T"]="猎杀旺卡"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650207]=nil end
pfCoA.imported[1650207]=true; pfCoA.friendText[1650207]=true
pfDB["quests"]["data"][1650208]={["lvl"]=-1,["start"]={["U"]={371906}},["end"]={["U"]={371905}},["obj"]={["I"]={558533}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650208]=nil end
pfDB["quests"]["enUS"][1650208]={["D"]="My hawkstrider babies don't harm the island's fauna; in fact, they add a touch of color and charm, perfectly fitting with the faire, I'd say!$B$BThe presence of that hunter, however, of Nohana Erol, endangers my little ones. Take for granted that the wonkas under my care will be safe, but those who have left the nest... I fear for them.$B$BHelp me before it's too late. Seek out the wild wonkas and offer them tender and sweet bananas, but only those that have fallen from the tree.$B$BThen, don’t miss the opportunity and bring Nohana some bananas, so she’ll know that the wonkas have a new ally... and that she has a new enemy on this island.",["O"]="Feed 7 Wild Wonkas and take 5 Tender and Sweet Bananas to Nohana Erol.",["T"]="Saving Wonkas"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650208]=nil end
pfDB["quests"]["zhCN"][1650208]={["D"]="我的陆行鸟宝宝们根本不会伤害岛上的动物；恰恰相反，它们还增添了一抹色彩与魅力，依我看，和博览会再相配不过了！$B$B然而，诺哈娜·埃罗尔那个猎人的出现，却威胁到了我的小宝贝们。在我身边照看的旺卡自然安全无虞，可那些已经离巢的……我真替它们担心。$B$B趁还来得及，帮帮我吧。去寻找野生旺卡，给它们喂食鲜嫩香甜的香蕉——但只能挑从树上掉落下来的。$B$B之后，别忘了给诺哈娜·埃罗尔也送去一些香蕉，好让她明白，旺卡们有了新的盟友……而她在这座岛上多了一个新敌人。",["O"]="喂食7只野生旺卡，并将5根鲜嫩香甜的香蕉带给诺哈娜·埃罗尔。",["T"]="拯救旺卡"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650208]=nil end
pfCoA.imported[1650208]=true; pfCoA.friendText[1650208]=true
pfDB["quests"]["data"][1650209]={["lvl"]=-1,["start"]={["U"]={371907}},["end"]={["U"]={371907}},["obj"]={["I"]={558504}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650209]=nil end
pfDB["quests"]["enUS"][1650209]={["D"]="One looks for a humble job to earn a livin' and ends up bein' paid in faire tickets. Can ya believe it?$B$BLook, how 'bout helpin' me out? Im da chief environmental sustainability officer of da faire, which is just another way of sayin' I pick up da trash. If ya help me a little wit' dis by collectin' garbage, I promise I'll reward ya. Think of it as not only helpin' me but also somehow savin' da world an' all dat stuff.$B$BIf ya collect 12 recyclable scraps, I'll be more than happy.",["O"]="Collect 12 Recyclable Scraps around the faire.",["T"]="Recyclin' at da Fair"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650209]=nil end
pfDB["quests"]["zhCN"][1650209]={["D"]="本来只想找份踏实的差事混口饭吃，结果薪水竟然是用博览会奖券发的。你敢信吗？$B$B听着，帮我搭把手怎么样？我是博览会的首席环境可持续发展官——说白了就是捡垃圾的。要是你能帮我分担点活儿，捡些垃圾回来，我保证给你报酬。你就当这不仅是在帮我，还顺带着拯救世界什么的。$B$B只要你能收集12份可回收废料，我就心满意足了。",["O"]="在博览会周围收集12份可回收废料。",["T"]="博览会回收行动"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650209]=nil end
pfCoA.imported[1650209]=true; pfCoA.friendText[1650209]=true
pfDB["quests"]["data"][1650210]={["lvl"]=-1,["start"]={["U"]={371907}},["end"]={["U"]={371907}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650210]=nil end
pfDB["quests"]["enUS"][1650210]={["D"]="Da goblins always boast 'bout dey efficiency, but I ain't so sure chuckin' all da faire's trash off da cliff was dey brightest idea. Over da weeks, dey've created a whole mountain o' filth. And it's still growin', mon.$B$BDa problem ain't just da smell no more; it's all da roaches and othah crittahs dat've made dat dump deir new home. So, how 'bout dis: you give me a hand squashin' some bugs, and I'll toss ya a few tokens? Stomp on a few roaches for me, and while ya at it, fumigate da stubborn flies buzzin' 'round da garbage.$B$BYou'll find da barrels o' poison on da way to da dump.",["O"]="Squash 12 Cockroaches and use the poison from the Fumigation Barrels to fumigate the dung flies at the Fairground Dump.",["T"]="Containin' da Pests"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650210]=nil end
pfDB["quests"]["zhCN"][1650210]={["D"]="地精们总爱吹嘘自己办事效率有多高，可把博览会的垃圾全往悬崖下扔，我真不觉得这是什么高明主意。几个星期下来，他们硬生生堆出了一座污秽山，而且还在越堆越高呢，伙计。$B$B现在麻烦可不只是臭味了，还有把垃圾场当成新家的成群蟑螂和其他害虫。这样吧：你帮我踩死些虫子，我扔给你几枚代币怎么样？替我踩扁几只蟑螂，顺便把围着垃圾嗡嗡乱飞的讨厌粪蝇也用烟熏一熏。$B$B在去垃圾场的路上，你就能找到装有毒药的木桶。",["O"]="踩死12只蟑螂，并使用熏蒸木桶里的毒药熏杀游乐区垃圾场的粪蝇。",["T"]="控制害虫"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650210]=nil end
pfCoA.imported[1650210]=true; pfCoA.friendText[1650210]=true
pfDB["quests"]["data"][1650211]={["lvl"]=-1,["start"]={["U"]={371908}},["end"]={["U"]={371908}},["obj"]={["I"]={558508}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650211]=nil end
pfDB["quests"]["enUS"][1650211]={["D"]="Psst, friend. Listen up, but don't look too interested. Would you like to do a quick and easy little job? I've got a proposition for you.$B$BWiltedsong bottles are made of some seriously high-quality glass, almost as good as the booze they hold. That's why they're always under tight watch. Lucky for us, though, those drunk revelers tend to sneak off with a bottle or two, and no one's the wiser.$B$BThat's where you come in. Find those drunken fools, take their bottles, and then smash them to bits. Bring me… let's say, 12 glass shards, and we've got ourselves a deal. In return, I'll reward you handsomely. Sounds good?",["O"]="Get glass bottles from the Drunken Revelers, smash the bottles, and collect 12 Glass shards.",["T"]="Good Use for Glass"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650211]=nil end
pfDB["quests"]["zhCN"][1650211]={["D"]="嘘，朋友。仔细听着，别表现得太感兴趣。想不想接一桩又快又轻松的小活？我这儿有个提议。$B$B凋歌酒瓶用的是顶级的优质玻璃，几乎和里面装的美酒一样讲究。正因如此，它们一向看管得很严。不过算咱们走运，那些醉酒的狂欢者总爱偷偷顺走一两瓶，而且没人会察觉。$B$B这就轮到你出场了。去找那些喝得烂醉的蠢货，抢走他们的酒瓶，然后砸个稀巴烂。给我带回……嗯，就12块玻璃碎片吧，咱们这笔买卖就算成了。作为回报，我会给你丰厚的报酬。怎么样？",["O"]="从醉酒的狂欢者手中弄到玻璃瓶，将其砸碎并收集12块玻璃碎片。",["T"]="玻璃妙用"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650211]=nil end
pfCoA.imported[1650211]=true; pfCoA.friendText[1650211]=true
pfDB["quests"]["data"][1650212]={["lvl"]=-1,["end"]={["U"]={371909}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650212]=nil end
pfDB["quests"]["enUS"][1650212]={["D"]="Wixie, my mentor, gave everything to protect the natural beauty of this island when the goblins of Azzar started building the faire. They harassed her relentlessly, and in the end, drained her strength to keep fighting. Still, her courage and determination are something I deeply admire. I can't let the sacrifices she's made be in vain.$B$BThe east side of the island is dying. The plants are withering, and the animals have gone mad from the corruption that seeps from within. It's up to us to heal this wounded land.$B$BIf you choose to help, let Wixie know that her fight goes on. And who knows, maybe she'll reward you with some of those faire tokens that have found their way into the forest, thanks to the tourists.",["O"]="Get rid of 7 corrupted animals and replant 5 healthy seeds in the Cursed Vrykul Ruins.",["T"]="Balance on the Island"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650212]=nil end
pfDB["quests"]["zhCN"][1650212]={["D"]="我的导师维克西在阿扎尔地精开始修建博览会时，为了守护这座海岛的自然美景付出了一切。他们没完没了地骚扰她，最终耗尽了她继续抗争的力气。即便如此，她的勇气与决心仍令我深感敬佩。我不能让她的牺牲白费。$B$B海岛东侧正在死去。植物不断枯萎，动物们也因大地深处渗出的腐化而陷入疯狂。治愈这片满目疮痍的土地，就靠我们了。$B$B如果你愿意伸出援手，就去告诉维克西，她的抗争仍在继续。谁知道呢，也许她还会拿出几枚游客掉进森林里的博览会代币来酬谢你。",["O"]="在被诅咒的维库人废墟中消灭7只腐化动物并重新种下5颗健康种子。",["T"]="海岛的平衡"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650212]=nil end
pfCoA.imported[1650212]=true; pfCoA.friendText[1650212]=true
pfDB["quests"]["data"][1650213]={["lvl"]=-1,["start"]={["U"]={371911}},["end"]={["U"]={371910}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650213]=nil end
pfDB["quests"]["enUS"][1650213]={["D"]="Hey there, darling! Enjoying paradise? This sun works wonders, doesn't it?$B$B<Xoxis gives you a wink, her ever-contagious smile lighting up her face.>$B$BListen, I've got a little problem... They delivered a barrel of alcohol that's supposed to be at the Azzar Faire tavern, but it ended up here at my beach bar instead. And, well, none of my workers can leave this place unattended, and the barrel weighs about as much as our grill master... Would you be a sweetheart and take the barrel over to Zanket at the tavern?$B$BI'm sure he'll make it worth your while, and if not... well, I'll have a little chat with him myself!",["O"]="Transport the barrel of alcohol from the beach bar to the tavern.",["T"]="Restocking the Alcohol"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650213]=nil end
pfDB["quests"]["zhCN"][1650213]={["D"]="嗨，亲爱的！在天堂玩得开心吗？这阳光可真叫人舒坦，不是吗？$B$B<佐克西斯朝你眨了眨眼，她那极具感染力的笑容瞬间点亮了整张脸。>$B$B听着，我遇到点小麻烦……他们送来一桶原本该送到阿扎尔博览会旅店的酒，结果却错送到了我的海滩酒吧。可我手下的伙计们谁都走不开，而且这酒桶沉得快赶上咱们的烧烤大师了……你能大发慈悲，帮我把这桶酒送到旅店交给赞凯特吗？$B$B我相信他不会亏待你的，要是他敢小气……哼，我亲自找他好好谈谈！",["O"]="将酒桶从海滩酒吧运送到旅店。",["T"]="补充酒水"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650213]=nil end
pfCoA.imported[1650213]=true; pfCoA.friendText[1650213]=true
pfDB["quests"]["data"][1650214]={["lvl"]=-1,["start"]={["U"]={371912}},["end"]={["U"]={371912}},["obj"]={["I"]={558509}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650214]=nil end
pfDB["quests"]["enUS"][1650214]={["D"]="We got security problem on island, make visitors unhappy. You know carnivorous plants? There's lots of them at east exit of fair. Most are small, like little bugs, not very dangerous. But one is big, big like hobgoblin. Big threat.$B$BFair's security team can't kill it. You can.$B$BMe, security chief, ask you to kill Carnivaruz and bring me its head. You get good reward for that.",["O"]="Kill Carnivaruz and bring its head to Nats, the security chief of the Faire.",["T"]="Eliminate Carnivaruz"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650214]=nil end
pfDB["quests"]["zhCN"][1650214]={["D"]="岛上出了安保问题，游客很不高兴。你知道食肉植物吗？博览会东出口那里有很多。大部分都很小，跟小虫子一样，没什么危险。但有一株很大，像狗头人一样大。威胁很大。$B$B博览会安保队杀不死它。你能行。$B$B我，安保主管，请你杀死卡尼瓦鲁兹，把它的头颅带给我。干成了给你丰厚报酬。",["O"]="杀死卡尼瓦鲁兹，并将它的头颅带给博览会安保主管纳茨。",["T"]="消灭卡尼瓦鲁兹"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650214]=nil end
pfCoA.imported[1650214]=true; pfCoA.friendText[1650214]=true
pfDB["quests"]["data"][1650215]={["lvl"]=-1,["start"]={["U"]={371912}},["end"]={["U"]={371912}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650215]=nil end
pfDB["quests"]["enUS"][1650215]={["D"]="Fair's security team always useful but very busy. Can you help us?$B$BMosslings are threat to customers in swampy area near ruined tower. More and more are appearing. We need to kill them now!$B$BNast is strong but needs to stay at fair to deal with trouble. Can you go and finish off mosslings? You get good reward for that!",["O"]="Kill 10 Moss Elementals in the swamp.",["T"]="Clean Up the Moss"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650215]=nil end
pfDB["quests"]["zhCN"][1650215]={["D"]="博览会安保队一直很管用，但实在太忙了。你能帮帮我们吗？$B$B在废墟高塔附近的沼泽地带，苔藓元素正在威胁游客。它们出现得越来越多，我们必须立刻消灭它们！$B$B纳茨很强壮，但得留在博览会处理麻烦。你能去把那些苔藓元素解决掉吗？干成了给你丰厚报酬！",["O"]="在沼泽中杀死10个苔藓元素。",["T"]="清理苔藓"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650215]=nil end
pfCoA.imported[1650215]=true; pfCoA.friendText[1650215]=true
pfDB["quests"]["data"][1650216]={["lvl"]=-1,["start"]={["U"]={371913}},["end"]={["U"]={371913}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650216]=nil end
pfDB["quests"]["enUS"][1650216]={["D"]="<The child pants with his tongue out, exhausted and desperate.>$B$BI need help! Please don't tell my dad, but my friend Erky and I messed up…$B$BI know we weren't supposed to, but… My friend Erky and I snuck out of the faire to explore the surroundings. We were being careful, really… but Erky got stuck in a spider web. The more he tried to escape, the more stuck he got. I had to leave him there, at the Infested Ruins, and run back to the faire to get help.$B$BPlease go and find Erky and save him!",["O"]="Find Erky at the Infested Ruins.",["T"]="Without Adult Supervision"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650216]=nil end
pfDB["quests"]["zhCN"][1650216]={["D"]="<孩子吐着舌头大口喘气，既疲惫又绝望。>$B$B救命啊！求你千万别告诉我爸爸，我和我朋友厄基闯祸了……$B$B我知道我们不该乱跑的，可是……我和厄基偷偷溜出博览会去附近探险。我们真的非常小心了……但厄基还是被一张蜘蛛网粘住了。他越是挣扎，就缠得越紧。我只好把他留在虫患废墟，自己跑回博览会找人帮忙。$B$B求求你，快去找到厄基并救救他吧！",["O"]="在虫患废墟找到厄基。",["T"]="脱离大人看护"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650216]=nil end
pfCoA.imported[1650216]=true; pfCoA.friendText[1650216]=true
pfDB["quests"]["data"][1650217]={["lvl"]=-1,["start"]={["U"]={371914}},["end"]={["U"]={371914}},["obj"]={["I"]={558514}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650217]=nil end
pfDB["quests"]["enUS"][1650217]={["D"]="C-Can you believe what happened to me? I was with my son... enjoying the faire when he went to buy a balloon with the tickets he had won. I lost sight of him for just a second, and then… poof! Next thing I know, I'm at the tavern with this glorious alcohol in hand. How did this happen? M-Maybe another sip will clear things up…$B$B<Murfe drains the last drops of beer from the mug, licks his lips, sets it down, and holds his head.>$B$BYes... I lost it. I need your help to find it. If I don't find it, my wife will kill me. The kid? W-What kid? Oh, right, my son. Wait, no, it's the ring! My wedding ring. I'm almost sure it fell into one of these mugs.$B$BP-Please help me recover my ring. I can allow myself to be a bad father, but not a bad husband.",["O"]="Search the beer mugs for Murfe's wedding ring.",["T"]="I Don't Know How I Ended Up Here"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650217]=nil end
pfDB["quests"]["zhCN"][1650217]={["D"]="你、你敢相信我身上发生了什么吗？我本来正带着儿子……在博览会上玩得好好的，后来他拿着赢来的奖券去买气球。我就一眨眼的功夫没看住他，然后……啪！等我回过神来，人已经在旅店里了，手里还端着这杯绝世美酒。这到底是怎么回事？也、也许再喝一口脑子就清醒了……$B$B<墨菲把酒杯里最后几滴啤酒一饮而尽，舔了舔嘴唇，放下杯子，抱住了头。>$B$B完了……我把它弄丢了。我需要你帮我找回来。要是找不到，我老婆非杀了我不可。孩子？什、什么孩子？哦，对，我儿子。等等，不对，是戒指！我的结婚戒指。我几乎可以肯定，它掉进这些酒杯里的某一个了。$B$B求、求你帮我找回戒指吧。我可以当个糟糕的父亲，但绝不能当个糟糕的丈夫。",["O"]="在啤酒杯中寻找墨菲的结婚戒指。",["T"]="我不知道怎么跑这儿来了"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650217]=nil end
pfCoA.imported[1650217]=true; pfCoA.friendText[1650217]=true
pfDB["quests"]["data"][1650218]={["lvl"]=-1,["start"]={["U"]={371915}},["end"]={["U"]={371915}},["obj"]={["I"]={558515}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650218]=nil end
pfDB["quests"]["enUS"][1650218]={["D"]="The specialty of our menu is none other than exciting crab skewers. They're so popular we can barely meet the demand!$B$BYou look sharp. Would you help me restock my supplies? The island's coasts are full of crabs; bring me their meat, and I'll reward you handsomely. Plus, I'll whip up a nice crab skewer for your troubles!",["O"]="Get 48 pieces of crab meat for Gobish.",["T"]="Crab Skewers"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650218]=nil end
pfDB["quests"]["zhCN"][1650218]={["D"]="我们菜单上的招牌菜，正是令人欲罢不能的蟹肉串。它太受欢迎了，我们简直供不应求！$B$B你看起来挺机灵的，能帮我补充一下食材吗？岛屿的海岸上满是螃蟹；把它们的肉带给我，我会给你丰厚的报酬。另外，作为酬谢，我还会亲手给你做一串美味的蟹肉串！",["O"]="为哥比什收集48块蟹肉。",["T"]="蟹肉串"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650218]=nil end
pfCoA.imported[1650218]=true; pfCoA.friendText[1650218]=true
pfDB["quests"]["data"][1650219]={["lvl"]=-1,["start"]={["U"]={371916}},["end"]={["U"]={371916}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650219]=nil end
pfDB["quests"]["enUS"][1650219]={["D"]="Agile hands, a touch of magic, and teamwork make fire juggling an art.$B$B<Labley spins around and, as he stops, gracefully holds a lit torch.>$B$BWant to be part of the show? Take one of my enchanted torches, find other interested visitors, and practice tossing the torches.$B$BAt the Azzar Faire, the real spectacle isn’t in the tricks, but in how we come together to perform them.",["O"]="Throw Labley’s Magic Torch 5 times to different players at the Azzar Faire.",["T"]="Magic and Fire Juggling"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650219]=nil end
pfDB["quests"]["zhCN"][1650219]={["D"]="灵巧的双手、一抹魔法，再加上默契的配合，共同造就了火焰杂耍这门艺术。$B$B<拉布利旋身一转，停下时优雅地举起一支燃烧的火炬。>$B$B想成为演出的一员吗？拿上一支我的附魔火炬，找其他感兴趣的游客一起练习抛接火炬吧。$B$B在阿扎尔博览会，真正的奇观并不在于戏法本身，而在于我们如何齐心协力地共同演绎它。",["O"]="在阿扎尔博览会向不同的玩家投掷拉布利的魔法火炬5次。",["T"]="魔法与火焰杂耍"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650219]=nil end
pfCoA.imported[1650219]=true; pfCoA.friendText[1650219]=true
pfDB["quests"]["data"][1650220]={["lvl"]=-1,["start"]={["U"]={371917}},["end"]={["U"]={371917}},["obj"]={["I"]={558517}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650220]=nil end
pfDB["quests"]["enUS"][1650220]={["D"]="Ya be different from da other customers. It ain't da drink dat brings ya to me hut, nor a bet from ya group of friends. <The seer extends her hand and takes you by the chin. Her milky eyes glow.> It be destiny. Tell me, do ya wanna know what it has to say?$B$BDere be a thousand ways to tell da future: I can throw da bones for ya; or see it in da foam of a mug of beer. And how could I forget da cards!$B$BLemme divine for ya…$B$BWise choice. Beer it is. But, oh! I got no bottle on hand.$B$BWould ya mind goin' to da tavern and buyin' me a mug of da best beer dey got?",["O"]="Buy a mug of the best beer at the Azzar Faire tavern.",["T"]="A Tipsy Destiny"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650220]=nil end
pfDB["quests"]["zhCN"][1650220]={["D"]="你跟其他客人不一样。领你走进我这间小屋的，既不是酒瘾，也不是你那帮朋友打的赌。<先知伸出手，抬起你的下巴。她那双乳白色的眼睛闪烁着微光。>是命运。告诉我，你想不想听听命运有什么话要说？$B$B窥探未来的法子有成千上万种：我可以为你掷骨占卜，也能从一杯啤酒的泡沫里看出端倪。对了，怎么能忘了塔罗牌呢！$B$B让我来为你占卜吧……$B$B明智的选择。那就用啤酒吧。哎呀！可我手头正好没酒了。$B$B你不介意跑一趟旅店，帮我买一杯他们那儿最好的啤酒吧？",["O"]="在阿扎尔博览会的旅店买一杯最好的啤酒。",["T"]="微醺的命运"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650220]=nil end
pfCoA.imported[1650220]=true; pfCoA.friendText[1650220]=true
pfDB["quests"]["data"][1650221]={["lvl"]=-1,["start"]={["U"]={371917}},["end"]={["U"]={371917}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650221]=nil end
pfDB["quests"]["enUS"][1650221]={["D"]="Let's continue with da tarot then.$B$BDis will be simple. Sit down and wait while I shuffle, but concentrate in da meantime on da question ya want da cards to answer.",["O"]="Listen to the fortune teller's tarot reading.",["T"]="Da Cards Won't Keep Quiet"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650221]=nil end
pfDB["quests"]["zhCN"][1650221]={["D"]="那咱们接着来看塔罗牌吧。$B$B这很简单。你坐下来，等我洗牌，同时在心里集中精神，想着你想让纸牌解答的问题。",["O"]="聆听占卜师的塔罗牌占卜。",["T"]="塔罗牌按捺不住了"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650221]=nil end
pfCoA.imported[1650221]=true; pfCoA.friendText[1650221]=true
pfDB["quests"]["data"][1650222]={["lvl"]=-1,["start"]={["U"]={371917}},["end"]={["U"]={371917}},["obj"]={["I"]={558518,558519,558520}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650222]=nil end
pfDB["quests"]["enUS"][1650222]={["D"]="Only osteomancy remains to be tried, da art of foretellin' da future through bones. It's da most powerful and widely used technique by my people.$B$BGet me three different remains: a troll bone from da civilization dat once inhabited dis island; a cursed vrykul bone filled with resentment; and a contemporary bone. Obtain dem in da Last Burial Ground, da Withered Tree Crypt, and da carnivorous plant forest, respectively.",["O"]="Obtain the 3 bones Mojojuju requested at the Last Burial Ground, the Withered Tree Crypt, and the carnivorous plant forest.",["T"]="Da Secrets da Bones Hide"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650222]=nil end
pfDB["quests"]["zhCN"][1650222]={["D"]="现在只剩下骨占术还没试过了，也就是借骸骨预知未来的法术。这是我族最强大、最常用的技艺。$B$B给我弄来三件不同的遗骨：一根来自曾栖居于此岛的巨魔文明的巨魔骸骨；一根满载怨念的被诅咒的维库人骸骨；还有一根近现代骸骨。分别去最终葬地、枯树地穴和食肉植物森林把它们弄到手吧。",["O"]="在最终葬地、枯树地穴和食肉植物森林获取莫乔朱朱所需的3根骸骨。",["T"]="骸骨暗藏的秘密"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650222]=nil end
pfCoA.imported[1650222]=true; pfCoA.friendText[1650222]=true
pfDB["quests"]["data"][1650223]={["lvl"]=-1,["start"]={["U"]={371918}},["end"]={["U"]={371918}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650223]=nil end
pfDB["quests"]["enUS"][1650223]={["D"]="Dazzled by the faire's bright show, but… do you know what lies below?$B$BThe music plays, the dancers spin, but something dark hides deep within.$B$B<Amadeus's sing-song voice takes on a sober and stern tone. He no longer speaks in rhymes.>$B$BPerhaps it's too soon to tell you. In any case, I'm glad you're here. Most of the faire's visitors are just careless tourists, but you… you're different. I see a spark of curiosity in your eyes.$B$BI'm going to make use of that curiosity. Would you like to know what the faire is hiding? I'll mark three locations on your map that hold the answers to this island's secrets.$B$B<Amadeus clears his throat, and you immediately notice a change in his voice. He starts speaking again, this time singing in rhymes:>$B$BSearch these places, every door, then come to me, and I'll share more.$B$BBut heed my words, and walk with care, for not all here is bright and fair.",["O"]="Explore the troll locations around the island: Tower of the Anointed, Crypt of the Skeptic, Last Burial Ground.",["T"]="Cryptoarcheology"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650223]=nil end
pfDB["quests"]["zhCN"][1650223]={["D"]="博览会的华彩令人目眩神迷，可你……是否知晓深埋其下的秘密？$B$B乐声悠扬，舞者翩跹，却有某种黑暗潜伏在幽深之间。$B$B<阿马德乌斯那吟唱般的嗓音骤然转为冷静而严肃。他不再用韵文说话了。>$B$B或许现在告诉你还为时过早。不管怎样，我很高兴你来了。博览会的大多数访客不过是漫不经心的观光客，但你……你不一样。我在你眼中看到了好奇的火花。$B$B我要善用这份好奇心。想知道这座博览会究竟隐藏着什么吗？我会在你的地图上标出三处地点，那里埋藏着揭开岛屿秘密的答案。$B$B<阿马德乌斯清了清嗓子，你立刻察觉到他语调的变化。他又开始用押韵的吟唱说道：>$B$B踏遍这些遗迹的每一扇门，再回到我身旁，我会向你吐露更多真闻。$B$B但务必谨记我言，步步小心，并非此地的一切都如表象般光明可亲。",["O"]="探索岛上的巨魔遗址：受膏者之塔、怀疑者墓穴、终末墓地。",["T"]="隐秘考古学"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650223]=nil end
pfCoA.imported[1650223]=true; pfCoA.friendText[1650223]=true
pfDB["quests"]["data"][1650224]={["lvl"]=-1,["start"]={["U"]={371918}},["end"]={["U"]={372176}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650224]=nil end
pfDB["quests"]["enUS"][1650224]={["D"]="You've walked the island, chasing each thread, but the trolls' downfall remains unread. Do you want the truth, plain and clear? Then to the Great Temple of the Sleeper you must steer.$B$B<Amadeus's sing-song voice takes on a sober and stern tone. He no longer speaks in rhymes.>$B$BA word of caution before you go: the temple's halls are far from bare. To keep you from stumbling in the dark, I'll tell you this: the answers you seek lie on a tablet.$B$BAh, yes… The trolls swallowed their pride and etched their shame into stone, the great shame of what they unleashed, hoping none would repeat their folly.$B$BReturn to me once you've had time to study it.",["O"]="Explore the troll temple and search for the ancient troll tablet.",["T"]="The Tablet's Whispers"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650224]=nil end
pfDB["quests"]["zhCN"][1650224]={["D"]="你已踏遍海岛，循着每条线索追寻，但巨魔覆灭的往事依旧无人知闻。想要看清毫无遮掩的真相吗？那就前往沉睡者大神殿吧。$B$B<阿马德乌斯那吟唱般的嗓音骤然转为冷静而严肃。他不再用韵文说话了。>$B$B出发前给你一句忠告：神殿的大厅绝非空无一物。为了不让你在黑暗中盲目摸索，我先告诉你：你寻找的答案刻在一块石板上。$B$B啊，没错……巨魔们咽下了傲慢，将他们的耻辱刻入石中——那是他们亲手释放出祸患的奇耻大辱，只愿后世无人重蹈覆辙。$B$B等你仔细研读完石板，就回来找我吧。",["O"]="探索巨魔神殿并寻找古老的巨魔石板。",["T"]="石板的低语"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650224]=nil end
pfCoA.imported[1650224]=true; pfCoA.friendText[1650224]=true
pfDB["quests"]["data"][1650225]={["lvl"]=-1,["start"]={["U"]={372176}},["end"]={["U"]={372176}},["obj"]={["I"]={558537,558538,558539,558540,558541,558542}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650225]=nil end
pfDB["quests"]["enUS"][1650225]={["D"]="Let's dispense with the rhymes.$B$BWhen the trolls vanished, these lands were left to the mercy of the monster they had awakened. It was a vrykul army that finally threw down the creature, and smote his ruin upon the mountainside.$B$BBut Yth'qwa's dark consciousness endured.$B$BI need you to gather soil samples from around the faire. Gizmo must see the danger with his own eyes, the peril he's inviting upon us all. In the grand scheme of things, the goblins are nothing more than a blemish on this island. Long before they set foot here, Yth'qwa's corruption was already rotting the land from within.",["O"]="Collect Yth'qwa samples at the base of the pillars that surround the central tent at the Azzar Faire.",["T"]="Yth'qwa Samples"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650225]=nil end
pfDB["quests"]["zhCN"][1650225]={["D"]="咱们就省去那些韵文吧。$B$B巨魔消亡之后，这片土地便任由他们唤醒的那头怪物肆虐。最终是一支维库人军队击倒了那头怪物，将它的残骸砸碎在山腰之上。$B$B但伊斯夸的黑暗意识依然存留。$B$B我需要你从博览会周围采集一些土壤样本。吉兹莫必须亲眼见到这份危机——见到他正为我们所有人招致的灭顶之灾。从长远来看，地精们在这座岛上不过是一点微不足道的瑕疵。早在他们踏足此地之前，伊斯夸的腐化就已经从内部开始侵蚀这片土地了。",["O"]="在阿扎尔博览会中央帐篷周围的石柱底部收集伊斯夸样本。",["T"]="伊斯夸样本"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650225]=nil end
pfCoA.imported[1650225]=true; pfCoA.friendText[1650225]=true
pfDB["quests"]["data"][1650227]={["lvl"]=-1,["start"]={["U"]={371921}},["end"]={["U"]={371921}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650227]=nil end
pfDB["quests"]["enUS"][1650227]={["D"]="Hey you! Dare to try a game of Bullet Romper? This game is breaking records. Get in the mech and face the enemy boss while challenging yourself in a war full of stimuli and obstacles.$B$BDo you think you have the reflexes and skill to survive the chaos that awaits you? Come on, prove it!",["O"]="Complete a Bullet Romper game.",["T"]="Breaking the Bullet Romper"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650227]=nil end
pfDB["quests"]["zhCN"][1650227]={["D"]="嘿，就是你！敢不敢来玩一局“弹幕狂欢”？这游戏正不断刷新纪录呢！坐进机甲，直面敌方首领，在充满刺激与重重障碍的战火中挑战自我吧。$B$B你觉得自己有足够的反应速度和技巧，在前方等待你的混乱中活下来吗？来吧，证明给我看！",["O"]="完成一场“弹幕狂欢”小游戏。",["T"]="打破弹幕狂欢纪录"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650227]=nil end
pfCoA.imported[1650227]=true; pfCoA.friendText[1650227]=true
pfDB["quests"]["data"][1650228]={["lvl"]=-1,["start"]={["U"]={371922}},["end"]={["U"]={371922}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650228]=nil end
pfDB["quests"]["enUS"][1650228]={["D"]="The... void... whispers to me... Can you hear its echo?$B$B<Despite the bustle of the fair,Snagg’s words cut through the noise with unsettling clarity sinking deep into your core.>$B$BThe dark forces of the cosmos yearn to drown you in their embrace. The challenge I offer rivals the struggle of escaping the shadow you cast.$B$BRun. Run until time itself fades or your legs give out. The void will lay its traps, seeking to break you. If you overcome them, the reward will be yours. But if you fail...$B$BWould you dare to plunge into the void?",["O"]="Complete a Shadow Eye game.",["T"]="Shadow Eye"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650228]=nil end
pfDB["quests"]["zhCN"][1650228]={["D"]="虚……空……正在向我低语……你能听见它的回响吗？$B$B<尽管博览会喧嚣嘈杂，斯纳格的话语却以令人不安的清晰度穿透喧闹，直抵你的灵魂深处。>$B$B宇宙中的黑暗力量渴望将你吞没于它们的怀抱。我向你发起的挑战，堪比挣脱你自己投下的阴影那般艰难。$B$B奔跑吧。一直跑到时间本身褪色，或是你的双腿彻底力竭。虚空会布下重重陷阱，企图击垮你。若你能战胜它们，奖励便归你所有。可若是失败……$B$B你敢纵身跃入虚空吗？",["O"]="完成一局“暗影之眼”游戏。",["T"]="暗影之眼"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650228]=nil end
pfCoA.imported[1650228]=true; pfCoA.friendText[1650228]=true
pfDB["quests"]["data"][1650229]={["lvl"]=-1,["start"]={["U"]={371923}},["end"]={["U"]={371923}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650229]=nil end
pfDB["quests"]["enUS"][1650229]={["D"]="You're not one of those... softies who get dizzy from the smell of gasoline, are you?$B$B<Brumm takes a deep drag from his cigarette.>$B$BHere, you come to tighten the bolts, make those tires scream, and prove you've got the guts to ride one of my beasts. Hell yeah! I want to see you drift through the rainbow curves. Damn! Feel the speed and the lack of friction in every fiber of your being. God! I want you to live this ride like it's the real deal.$B$BCome on, we're not here for nonsense! Get in the car and show the world your driving skills.",["O"]="Complete a Rainbow Race game.",["T"]="Burnt Rubber and Gasoline"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650229]=nil end
pfDB["quests"]["zhCN"][1650229]={["D"]="你该不会是那种……一闻到汽油味就头晕眼花的软脚虾吧？$B$B<布鲁姆狠狠吸了一口香烟。>$B$B来这儿，就是要拧紧螺栓，让轮胎发出尖啸，证明你有胆量驾驭我的猛兽座驾！太爽了！我想看你在彩虹弯道上漂移疾驰。见鬼！让你浑身每一根神经都感受到极致的速度与失控的快感！天呐！我要你把这趟飙车当成生死时速一样去体验！$B$B行了，咱们来这儿可不是为了废话的！上车，向全世界展示你的车技吧。",["O"]="完成一局“彩虹竞速”游戏。",["T"]="焦胎与汽油"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650229]=nil end
pfCoA.imported[1650229]=true; pfCoA.friendText[1650229]=true
pfDB["quests"]["data"][1650230]={["lvl"]=-1,["start"]={["U"]={371936}},["end"]={["U"]={371936}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650230]=nil end
pfDB["quests"]["enUS"][1650230]={["D"]="Betrayal is the exclusive weapon of one's friends... Never trust a duck. This minigame represents my interpretation of justice. Smash those ducks until they're plucked. No duck is innocent.$B$BTo make the challenge all the more exciting, you'll need to avoid shooting the bombs and protect yourself from the frogs and bears if you want to get far.$B$BOh! And if the golden duck appears, stuff it with lead. Your score will thank you for it.$B$BWhat are you waiting for to massacre ducks?$B$B<Takk whispers to you rapidly in a threatening tone.>$B$BFor legal reasons, I must indicate that the ducks are not like real ducks. They're animatronics.",["O"]="Complete a Duck Hunt game.",["T"]="Lead Stuffed Ducks"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650230]=nil end
pfDB["quests"]["zhCN"][1650230]={["D"]="背叛是朋友专属的武器……永远别相信鸭子。这个小游戏代表了我对正义的诠释。把那些鸭子打得毛都不剩。没有一只鸭子是无辜的。$B$B为了让这场挑战更加刺激，想走得更远，你就得避开炸弹，同时提防青蛙和熊的袭击。$B$B哦！要是金鸭子现身了，用铅弹把它的肚子塞满吧。你的分数会感谢你的。$B$B你还等什么，快去大开杀戒、横扫鸭群吧！$B$B<塔克用极具威胁的语气迅速朝你低声说道。>$B$B出于法律原因，我必须声明，这些鸭子并非真正的鸭子。它们是机械玩偶。",["O"]="完成一局“猎鸭游戏”。",["T"]="满腹铅弹的鸭子"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650230]=nil end
pfCoA.imported[1650230]=true; pfCoA.friendText[1650230]=true
pfDB["quests"]["data"][1650231]={["lvl"]=-1,["start"]={["U"]={371937}},["end"]={["U"]={371937}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650231]=nil end
pfDB["quests"]["enUS"][1650231]={["D"]="Luck is just opportunity and hard work meeting. Now imagine adding a touch of magic to the equation. That's how my wonderful challenge was born!$B$BThe land of this island is bursting with magic, and a lady like me has managed to channel it through the tent in front of you, making everything float inside.$B$BI've designed several complex scenarios to traverse; only the most skilled in the art of jumping will be able to overcome them.$B$BIf you're up for the challenge, suit up in the gravity gear and earn rewards if you make it far enough! You may feel a bit compressed inside the suit, but well… There's no comfortable way to master both magic and physics at the same time!",["O"]="Complete a Vertical Ascent game.",["T"]="Vertical Ascent"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650231]=nil end
pfDB["quests"]["zhCN"][1650231]={["D"]="所谓运气，不过是机遇与努力的相遇。现在想象一下，再往这个公式里加一点魔法——我那奇妙的挑战便是这样诞生的！$B$B这座海岛的土地蕴藏着充沛的魔力，而像我这样聪慧的女士，已经设法将魔力引导至你面前的帐篷中，让里面的一切都悬浮了起来。$B$B我设计了数个错综复杂的关卡场景；只有最精通跳跃技艺的高手才能闯过去。$B$B如果你愿意接受挑战，就穿上重力装备，只要走得够远就能赢取奖励！穿在里面可能会觉得有点紧绷，不过嘛……想同时驾驭魔法和物理学，本来就没有什么舒服的办法！",["O"]="完成一场“垂直攀升”小游戏。",["T"]="垂直攀升"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650231]=nil end
pfCoA.imported[1650231]=true; pfCoA.friendText[1650231]=true
pfDB["quests"]["data"][1650232]={["lvl"]=-1,["start"]={["U"]={99730}},["end"]={["U"]={99730}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650232]=nil end
pfDB["quests"]["enUS"][1650232]={["D"]="The wonkas fill visitors' hearts with tenderness and gratitude, but for me, they fill my pockets, and I'm not ashamed to admit it.$B$BFrom the moment I conceived the game Wonka Wonka, I knew it would be a resounding success, and I invite you to see for yourself. Besides having fun, you'll be helping to preserve the wonkas because, without my business, those critters would probably have disappeared entirely by now.$B$BThe game is simple and addictive: hop on a wonka mount, explore the tent, and rescue the lost wonkas before time runs out. But watch out for traps! One wrong step could ruin everything.$B$BPlay, show your commitment, and save as many wonkas as you can. Whoever rescues the most, wins!",["O"]="Complete a Wonka Wonka! game.",["T"]="Wonka Wonka!"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650232]=nil end
pfDB["quests"]["zhCN"][1650232]={["D"]="旺卡让游客们心中充满温情与感激，但对我来说，它们让我赚得盆满钵满——我可不羞于承认这一点。$B$B从构思“旺卡！旺卡！”这款游戏的那一刻起，我就知道它一定会大获成功，现在我诚邀你亲自体验一番。除了玩得尽兴之外，你还能为保护旺卡出一份力，因为要是没有我这门生意，这些小家伙恐怕早就彻底绝迹了。$B$B游戏规则简单又令人上瘾：骑上一只旺卡坐骑，探索帐篷，在时间耗尽前解救迷路的旺卡。不过小心陷阱！走错一步就可能前功尽弃。$B$B来玩吧，展现你的热忱，尽可能多救些旺卡。谁救得最多，谁就是赢家！",["O"]="完成一局“旺卡！旺卡！”游戏。",["T"]="旺卡！旺卡！"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650232]=nil end
pfCoA.imported[1650232]=true; pfCoA.friendText[1650232]=true
pfDB["quests"]["data"][1650234]={["lvl"]=-1,["start"]={["U"]={371903}},["end"]={["U"]={371925}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650234]=nil end
pfDB["quests"]["enUS"][1650234]={["D"]="$N, $N, $N...$B$BI can see in your eyes that you love tempting fate! That adrenaline, that uncertainty... yes, yes, I can feel it!$B$BI've reserved a special corner of the faire to satisfy the cravings of the most daring players. Do you dare to try your luck? Our luck, of course. All you have to do is buy an Azzar Faire Surprise Box at Nix Winncket's raffle. And the best part... the first one is on us! That's right, we'll refund the cost of your purchase!$B$BAnd attention! In these boxes, you can get almost anything, including exclusive rewards! Talk to Nix Winncket if you want to discover all the secrets and wonders of the surprise boxes.",["O"]="Buy a Azzar Faire Lucky Box from Nix Winncket at the Raffle Stand.",["T"]="The Raffle Stand"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650234]=nil end
pfDB["quests"]["zhCN"][1650234]={["D"]="$N，$N，$N……$B$B我从你的眼神里看得出，你最爱向命运叫板！那种肾上腺素飙升的感觉，那种未知的刺激……没错，没错，我能感受得到！$B$B我在博览会里专门留出了一个角落，用来满足最大胆的玩家们的渴望。你敢不敢来试试手气？当然，也是试试我们的手气。你只需要在尼克斯·温克特的抽奖摊位买一个阿扎尔博览会惊喜盒就行。最棒的是……第一个算我们请客！没错，我们会把你花的钱退还给你！$B$B注意听好！在这些盒子里，你几乎什么都能开出来，甚至包括专属奖励！想了解惊喜盒的所有秘密与奇妙之处，就去找尼克斯·温克特聊聊吧。",["O"]="在抽奖摊位向尼克斯·温克特购买一个阿扎尔博览会幸运盒。",["T"]="抽奖摊位"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650234]=nil end
pfCoA.imported[1650234]=true; pfCoA.friendText[1650234]=true
pfDB["quests"]["data"][1650236]={["lvl"]=-1,["start"]={["U"]={372175}},["end"]={["U"]={372175}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650236]=nil end
pfDB["quests"]["enUS"][1650236]={["D"]="Oh... hello! I don't know if you've noticed, but… have you seen those poor nut-tighteners up there on the roller coaster? They spend all day tightening bolts and screws non-stop, just to keep the tracks from falling apart! They work from dawn till dusk, and… and… it's so dangerous! I can't help but worry about them.$B$BI've been preparing some refreshing water bottles for them, you know, something to help them keep going… But, ah, unfortunately, I have a terrible fear of heights. Could you please…? I mean, if it's not too much trouble… could you take these bottles to them? Give them to the workers on the tracks. I'm sure they'd appreciate it, and more importantly, it would let them know that someone cares about them.$B$BWhat do you say? Could you help me with this?",["O"]="Distribute 10 \"Selma's Refreshing Water\" bottles to the nut-tighteners on the roller coaster.",["T"]="A Toast to the Thirsty!"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650236]=nil end
pfDB["quests"]["zhCN"][1650236]={["D"]="哦……你好！不知道你注意到没有，可……你看见过山车上面那些可怜的拧螺母工人了吗？他们一整天都在不停地拧紧螺栓和螺丝，只为了不让轨道散架！他们从早忙到晚，而且……而且……那太危险了！我实在忍不住替他们担心。$B$B我一直在为他们准备一些提神清水，你知道的，好让他们撑得住……可、唉，偏偏我恐高得厉害。能不能请你……我是说，如果不太麻烦的话……能不能帮我把这些水瓶送给他们？交给轨道上的工人们就行。我相信他们一定会很感激，更重要的是，这能让他们知道有人在关心他们。$B$B你觉得怎么样？能帮我这个忙吗？",["O"]="向过山车上的拧螺母工人分发10瓶“塞尔玛的提神清水”。",["T"]="敬口渴之人！"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650236]=nil end
pfCoA.imported[1650236]=true; pfCoA.friendText[1650236]=true
pfDB["quests"]["data"][1650237]={["lvl"]=-1,["start"]={["U"]={372176}},["end"]={["U"]={372176}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650237]=nil end
pfDB["quests"]["enUS"][1650237]={["D"]="Gizmo has refused to listen to reason. Worse yet, he's called me superstitious.$B$BThere's not much you or I can do to change his mind. But that doesn't mean we should sit idly by.$B$BTo the north lies a place few dare to venture, a withered forest and a crypt hidden among the roots of an ancient tree. Stairs descend deep into the earth.$B$BIn that place, the shadows take on an almost physical form. If Yth'qwa tries to manifest, it will be in that crypt.$B$BCould you, perhaps, go take a look?",["O"]="Defeat Yth'qwa's Misfit Abomination in the Withered Tree Crypt.",["T"]="The Sleeper's Misfit"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650237]=nil end
pfDB["quests"]["zhCN"][1650237]={["D"]="吉兹莫根本听不进劝。更糟糕的是，他还说我是在搞迷信。$B$B你我都很难改变他的想法，但这并不意味着我们应该坐视不管。$B$B北边有一处鲜有人敢涉足的地方——一片枯萎的森林，以及藏在古树根须间的地穴，石阶一路向下延伸至大地深处。$B$B在那里，暗影几乎凝结成了实质。如果伊斯夸试图降临现世，那就一定会发生在那座地穴之中。$B$B你能不能替我去查看一下？",["O"]="在枯树地穴击败伊斯夸的畸形憎恶。",["T"]="沉睡者的畸形造物"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650237]=nil end
pfCoA.imported[1650237]=true; pfCoA.friendText[1650237]=true
pfDB["quests"]["data"][1650238]={["lvl"]=10,["start"]={["U"]={372180}},["end"]={["U"]={372180}},["obj"]={["I"]={5565,14341,17032,27857}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650238]=nil end
pfDB["quests"]["enUS"][1650238]={["D"]="Hey, you! Yes, you! Come here for a sec, will ya?$B$B<Bridda clasps her hands at her chest and flashes a cunning grin.>$B$BWould you like to enjoy all the perks a carnival worker can offer you? Yeah, I could help with that. A favor for a favor, you know how it goes. You're with the Alliance, right?$B$BThe goblins love to brag about how Azzar's the freest port around, but those taxes tell a different story. Lucky for us, there's always smuggling.$B$B<Bridda hands you a scroll with a list of names and goods.>$B$BThat's all you need. You'll find them in Stormwind, in the Trade District. Once you've bought everything, come find me at the Azzar Faire.",["O"]="Get the listed goods in Stormwind’s Trade District and bring them to Bridda at the Azzar Faire.",["T"]="Clandestine Contacts"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650238]=nil end
pfDB["quests"]["zhCN"][1650238]={["D"]="嘿，你！对，就是你！过来一下，行吗？$B$B<布里达将双手合在胸前，露出一抹狡黠的笑容。>$B$B想不想享受博览会工作人员能提供的各种好处？没错，我能帮你搞定。你帮我个忙，我也帮你个忙，规矩你懂的。你是联盟的，对吧？$B$B地精们总爱吹嘘阿扎尔是附近最自由的港口，可那些苛捐杂税完全是另一回事。好在咱们总能走私。$B$B<布里达递给你一卷写满人名与货物清单的卷轴。>$B$B你要找的东西全在上面了。你能在暴风城的贸易区找到他们。等把所有东西都买齐了，就来阿扎尔博览会找我。",["O"]="在暴风城的贸易区买齐清单上的货物，并将其带给阿扎尔博览会的布里达。",["T"]="秘密接头"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650238]=nil end
pfCoA.imported[1650238]=true; pfCoA.friendText[1650238]=true
pfDB["quests"]["data"][1650239]={["lvl"]=10,["start"]={["U"]={372180}},["end"]={["U"]={372180}},["obj"]={["I"]={5565,14341,17032,27854}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650239]=nil end
pfDB["quests"]["enUS"][1650239]={["D"]="Hey, you! Yes, you! Come here for a sec, will ya?$B$B<Bridda clasps her hands at her chest and flashes a cunning grin.>$B$BWould you like to enjoy all the perks a carnival worker can offer you? Yeah, I could help with that. A favor for a favor, you know how it goes. You're with the Horde, right?$B$BThe goblins love to brag about how Azzar's the freest port around, but those taxes tell a different story. Lucky for us, there's always smuggling.$B$B<Bridda hands you a scroll with a list of names and goods.>$B$BThat's all you need. You'll find them in Orgrimmar, in the Valley of Strength. Once you've bought everything, come find me at the Azzar Faire.",["O"]="Get the listed goods in Orgrimmar's Valley of Strength and bring them to Bridda at the Azzar Faire.",["T"]="Clandestine Contacts"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650239]=nil end
pfDB["quests"]["zhCN"][1650239]={["D"]="嘿，你！对，就是你！过来一下，行吗？$B$B<布里达将双手合在胸前，露出一抹狡黠的笑容。>$B$B想不想享受博览会工作人员能提供的各种好处？没错，我能帮你搞定。你帮我个忙，我也帮你个忙，规矩你懂的。你是部落的，对吧？$B$B地精们总爱吹嘘阿扎尔是附近最自由的港口，可那些苛捐杂税完全是另一回事。好在咱们总能走私。$B$B<布里达递给你一卷写满人名与货物清单的卷轴。>$B$B你要找的东西全在上面了。你能在奥格瑞玛的力量谷找到他们。等把所有东西都买齐了，就来阿扎尔博览会找我。",["O"]="在奥格瑞玛的力量谷买齐清单上的货物，并将其带给阿扎尔博览会的布里达。",["T"]="秘密接头"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650239]=nil end
pfCoA.imported[1650239]=true; pfCoA.friendText[1650239]=true
pfDB["quests"]["data"][1650250]={["lvl"]=-1,["start"]={["U"]={371904}},["end"]={["U"]={371904}},["obj"]={["I"]={558503}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650250]=nil end
pfDB["quests"]["enUS"][1650250]={["D"]="Look, I be a bit outta it. Again. Da mushrooms from da troll temple put ya in orbit. Da ting is, my stash be out and I be needin' your help to get more.$B$BWould ya do me a favor? Go into da temple and grab a dozen mushrooms. It won't be too complicated; it'll take ya just a few minutes at most. Deal?",["O"]="Get 12 Sleeper's Mushrooms for Kamamaw Mojamba.",["T"]="The Troll Mushrooms"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650250]=nil end
pfDB["quests"]["zhCN"][1650250]={["D"]="听着，我这会儿有点飘了。又来了。巨魔神殿里的蘑菇能让你飘上天。问题是，我的存货见底了，我需要你帮我弄点新的回来。$B$B能帮我个忙吗？进神殿里采一打蘑菇。这活不复杂，顶多花你几分钟。成交吗？",["O"]="为卡玛莫·莫赞巴收集12朵沉睡者蘑菇。",["T"]="巨魔蘑菇"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650250]=nil end
pfCoA.imported[1650250]=true; pfCoA.friendText[1650250]=true
pfDB["quests"]["data"][1650251]={["lvl"]=-1,["start"]={["U"]={371905}},["end"]={["U"]={371905}},["obj"]={["I"]={558525,558535}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650251]=nil end
pfDB["quests"]["enUS"][1650251]={["D"]="Those damn Finner Wonka's hawkstrider chicks still drive me crazy. Their bulging, squeaky, boiled egg eyes represent everything. Do me a favor and grab a sledgehammer to crack their eggshells like nuts. My rifle will also do it.$B$B<A malicious smile spreads across Nohana's face.>$B$BOnce you are done, bring me their corpses.$B$BThe island needs control, and we will ensure it at gunpoint.",["O"]="Shoot 7 wild wonkas and take their remains to Nohana Erol.",["T"]="Hunting Wonkas"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650251]=nil end
pfDB["quests"]["zhCN"][1650251]={["D"]="芬纳·旺卡那些该死的陆行鸟雏鸟还是快把我逼疯了。它们那双鼓溜溜、吱吱叫、像水煮蛋一样的眼睛说明了一切。帮我个忙，抄起大锤，把它们的蛋壳当坚果一样砸个粉碎。用我的步枪也一样管用。$B$B<诺哈娜脸上浮现出一抹阴险的笑容。>$B$B干完之后，把它们的尸体带给我。$B$B这座岛需要管控，而我们将用枪口来确保这一点。",["O"]="射杀7只野生旺卡，并将它们的遗骸带给诺哈娜·埃罗尔。",["T"]="猎杀旺卡"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650251]=nil end
pfCoA.imported[1650251]=true; pfCoA.friendText[1650251]=true
pfDB["quests"]["data"][1650252]={["lvl"]=-1,["start"]={["U"]={371906}},["end"]={["U"]={371906}},["obj"]={["I"]={558533}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650252]=nil end
pfDB["quests"]["enUS"][1650252]={["D"]="Nohana Erol endangers my little ones. Take for granted that the wonkas under my care will be safe, but those who have left the nest… I fear for them.$B$BHelp me again, before it's too late. Find the wild wonkas and offer them a tender and sweet banana, but only those that have fallen from the tree.$B$BHunger and gluttony will guide them back to my protective embrace.$B$BAnd if you don’t mind, bring me several bananas to feed the rest of the little ones around here.",["O"]="Feed 7 wild wonkas and take 5 tender and sweet bananas to Finner Wonka.",["T"]="Saving Wonkas"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650252]=nil end
pfDB["quests"]["zhCN"][1650252]={["D"]="诺哈娜·埃罗尔正在威胁我的小宝贝们。在我照料下的旺卡自然安然无恙，可那些已经离巢的小家伙……我真替它们担心。$B$B再帮我一次吧，趁现在还来得及。找到那些野生旺卡，喂它们吃一根鲜嫩香甜的香蕉——不过只能捡从树上落下来的那种。$B$B饥饿与贪吃会指引它们回到我温暖的怀抱。$B$B另外，如果你不介意的话，顺便带几根香蕉给我，好喂饱这附近其余的小家伙们。",["O"]="喂食7只野生旺卡，并将5根鲜嫩香甜的香蕉带给芬纳·旺卡。",["T"]="拯救旺卡"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650252]=nil end
pfCoA.imported[1650252]=true; pfCoA.friendText[1650252]=true
pfDB["quests"]["data"][1650253]={["lvl"]=-1,["start"]={["U"]={371907}},["end"]={["U"]={371907}},["obj"]={["I"]={558504}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650253]=nil end
pfDB["quests"]["enUS"][1650253]={["D"]="Could ya help me out a bit again with this whole trash collecting thing, pretty please? Think of it as not only helpin' me but also somehow savin' da world.$B$BIf ya collect 12 recyclable scraps, I'll be more than happy.",["O"]="Collect 12 recyclable scraps.",["T"]="Recyclin' at da Fair"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650253]=nil end
pfDB["quests"]["zhCN"][1650253]={["D"]="拜托啦，能不能再帮我收拾一下这些垃圾？你就当这不仅是在帮我，也算是在拯救世界嘛。$B$B要是你能收集12份可回收废料，我就再高兴不过了。",["O"]="收集12份可回收废料。",["T"]="博览会垃圾回收"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650253]=nil end
pfCoA.imported[1650253]=true; pfCoA.friendText[1650253]=true
pfDB["quests"]["data"][1650254]={["lvl"]=-1,["start"]={["U"]={371907}},["end"]={["U"]={371907}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650254]=nil end
pfDB["quests"]["enUS"][1650254]={["D"]="Ey, mon! Dem cockroaches and dung flies be breedin' faster than a raptor on da hunt, almost quicker than ya can squash 'em, ya know? How 'bout givin' me a hand again, eh? Smash up a few cockroaches for me, and while ya at it, use da poison from da barrels to fumigate dem dung flies buzzin' 'round da waste.$B$BYou'll find da barrels o' poison on da way to da dump.",["O"]="Squash 12 cockroaches and use the poison from the Fumigation Barrels to fumigate the dung flies at the Fairground Dump.",["T"]="Containin' da Pests"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650254]=nil end
pfDB["quests"]["zhCN"][1650254]={["D"]="嘿，伙计！那些蟑螂和粪蝇繁殖得比捕猎的迅猛龙还快，几乎比你踩扁它们的速度还快，懂吗？再来搭把手怎么样，嗯？帮我拍死几只蟑螂，顺便用木桶里的毒药，把垃圾堆周围嗡嗡乱飞的粪蝇都给熏死。$B$B去垃圾场的路上就能找到装着毒药的木桶。",["O"]="踩扁12只蟑螂，并使用熏蒸木桶中的毒药熏杀博览会垃圾场的粪蝇。",["T"]="遏制害虫"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650254]=nil end
pfCoA.imported[1650254]=true; pfCoA.friendText[1650254]=true
pfDB["quests"]["data"][1650255]={["lvl"]=-1,["start"]={["U"]={371908}},["end"]={["U"]={371908}},["obj"]={["I"]={558508}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650255]=nil end
pfDB["quests"]["enUS"][1650255]={["D"]="Psst, friend. Free to do a quick and easy job again? Give me a hand. You know how this goes: you find those drunks, steal their bottles, and then smash them on the ground. If you bring me… 12 glass fragments, I'll be more than happy. In return, I'll reward you handsomely. Deal?",["O"]="Get glass bottles from the Drunken Reveler, break the bottles, and get 12 glass shards.",["T"]="Good Use for Glass"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650255]=nil end
pfDB["quests"]["zhCN"][1650255]={["D"]="嘘，朋友。有空再干一桩又快又轻松的活吗？帮我个忙。流程你都熟了：找到那些醉鬼，偷走他们的酒瓶，然后砸在地上摔碎。只要给我带回……12块玻璃碎片，我就心满意足了。作为回报，我会给你丰厚的报酬。成交吗？",["O"]="从醉酒的狂欢者手中弄到玻璃瓶，将其砸碎并获得12块玻璃碎片。",["T"]="玻璃妙用"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650255]=nil end
pfCoA.imported[1650255]=true; pfCoA.friendText[1650255]=true
pfDB["quests"]["data"][1650256]={["lvl"]=-1,["end"]={["U"]={371909}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650256]=nil end
pfDB["quests"]["enUS"][1650256]={["D"]="Hey, $N, we're still not done fixing the island's balance! The eastern side is still a mess, the plants are withering, and the animals are going bonkers from all that corruption.$B$BCan you help me replant the area and put those poor, corrupted creatures out of their misery? Let's patch up this land and show Wixie that we're still in the fight.",["O"]="Get rid of 7 corrupted animals and replant 5 healthy seeds in the Cursed Vrykul Ruins.",["T"]="Balance on the Island"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650256]=nil end
pfDB["quests"]["zhCN"][1650256]={["D"]="嘿，$N，我们还没完全恢复海岛的平衡呢！东侧依然一团糟，植物在枯萎，动物们也被腐化折磨得发了疯。$B$B你能帮我重新栽种植物，并给那些可怜的腐化生物一个痛快吗？让我们一起修复这片土地，向维克西证明我们仍在坚持抗争。",["O"]="在被诅咒的维库人废墟中消灭7只腐化动物并重新种下5颗健康种子。",["T"]="海岛的平衡"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650256]=nil end
pfCoA.imported[1650256]=true; pfCoA.friendText[1650256]=true
pfDB["quests"]["data"][1650257]={["lvl"]=-1,["start"]={["U"]={371911}},["end"]={["U"]={371910}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650257]=nil end
pfDB["quests"]["enUS"][1650257]={["D"]="Oh hey, it's you again! So great to see you! Isn't the weather just perfect today?$B$B<Xoxis gives you a cheeky grin, clearly relieved you've shown up.>$B$BSo, get this… They dropped off the wrong barrel again! You know how it goes, logistics isn't exactly some people's strong suit. The barrel should've gone to the Azzar Fair Tavern, but just like last time, I can't leave my stand unattended for even a second.$B$BWould you mind helping me out again and taking the barrel to Zanket over at the Azzar Faire Tavern? You know they'll hook you up, and if they don't… well, you know I've got my ways of persuading them!$B$BThanks, you're a lifesaver!",["O"]="Transport the barrel of alcohol from the beach bar to the tavern.",["T"]="Restocking the Alcohol"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650257]=nil end
pfDB["quests"]["zhCN"][1650257]={["D"]="哟，又是你呀！真高兴见到你！今天的天气简直完美，对吧？$B$B<佐克西斯朝你俏皮地咧嘴一笑，见到你出现显然松了一口气。>$B$B你敢信吗……他们又把酒桶送错地方了！你也知道，物流这事儿对某些人来说实在不是强项。这桶酒本来应该送到阿扎尔博览会旅店的，可跟上次一样，我这摊子一刻也离不得人。$B$B你介不介意再帮我一次，把这桶酒送到阿扎尔博览会旅店交给赞凯特？你知道他们一定会好好谢你的，要是他们不识趣……哼，你知道我有的是办法说服他们！$B$B谢谢啦，你真是我的救星！",["O"]="将酒桶从海滩酒吧运送到旅店。",["T"]="补充酒水"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650257]=nil end
pfCoA.imported[1650257]=true; pfCoA.friendText[1650257]=true
pfDB["quests"]["data"][1650258]={["lvl"]=-1,["start"]={["U"]={371912}},["end"]={["U"]={371912}},["obj"]={["I"]={558509}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650258]=nil end
pfDB["quests"]["enUS"][1650258]={["D"]="We got security problem again: somehow, Carnivaruz returned.$B$BYou killed it before. You can kill it again. Kill Carnivaruz and bring me its head. You get good reward for that.",["O"]="Kill Carnivaruz and bring its head to Nats, the security chief of the Faire.",["T"]="Eliminate Carnivaruz"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650258]=nil end
pfDB["quests"]["zhCN"][1650258]={["D"]="又出安保问题了：不知道怎么回事，卡尼瓦鲁兹又回来了。$B$B你以前杀过它，肯定还能再杀一次。杀死卡尼瓦鲁兹，把它的头颅带给我。干成了给你丰厚报酬。",["O"]="杀死卡尼瓦鲁兹，并将它的头颅带给博览会安保主管纳茨。",["T"]="消灭卡尼瓦鲁兹"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650258]=nil end
pfCoA.imported[1650258]=true; pfCoA.friendText[1650258]=true
pfDB["quests"]["data"][1650259]={["lvl"]=-1,["start"]={["U"]={371912}},["end"]={["U"]={371912}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650259]=nil end
pfDB["quests"]["enUS"][1650259]={["D"]="Mosslings are threat. More and more keep appearing. We need to kill them now!$B$BNast is strong but needs to stay at fair to deal with trouble. Can you go and finish off mosslings? You get good reward for that!",["O"]="Kill 10 Moss Elementals in the swamp.",["T"]="Clean Up the Moss"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650259]=nil end
pfDB["quests"]["zhCN"][1650259]={["D"]="苔藓元素是个威胁，它们不断冒出来，越来越多。我们必须立刻消灭它们！$B$B纳茨很强壮，但得留在博览会处理麻烦。你能去把那些苔藓元素解决掉吗？干成了给你丰厚报酬！",["O"]="在沼泽中杀死10个苔藓元素。",["T"]="清理苔藓"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650259]=nil end
pfCoA.imported[1650259]=true; pfCoA.friendText[1650259]=true
pfDB["quests"]["data"][1650260]={["lvl"]=-1,["start"]={["U"]={371913}},["end"]={["U"]={371913}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650260]=nil end
pfDB["quests"]["enUS"][1650260]={["D"]="<The child pants, exhausted and desperate.>$B$BPlease don't tell my dad! I need your help again! Erky and I messed up… we wanted to explore the surroundings. This time we were extra cautious, I swear! But Erky got stuck in a spider web again. He's so dumb! The more he tried to escape, the more stuck he got. I had to leave him at the Infested Ruins and run back to the faire to ask for help. Luckily, I ran into you again!$B$BPlease go and find Erky and save him!",["O"]="Find Erky at the Infested Ruins.",["T"]="Without Adult Supervision"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650260]=nil end
pfDB["quests"]["zhCN"][1650260]={["D"]="<孩子气喘吁吁，既疲惫又绝望。>$B$B求你千万别告诉我爸爸！我又需要你帮忙了！我和厄基又闯祸了……我们只是想去附近探探险。我发誓，这次我们特别小心！但厄基又被蜘蛛网粘住了。他真是个笨蛋！他越是想挣脱，就缠得越紧。我只好把他留在虫患废墟，跑回博览会求救。真幸运，我又撞见你了！$B$B求求你，快去找到厄基并救救他吧！",["O"]="在虫患废墟找到厄基。",["T"]="脱离大人看护"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650260]=nil end
pfCoA.imported[1650260]=true; pfCoA.friendText[1650260]=true
pfDB["quests"]["data"][1650261]={["lvl"]=-1,["start"]={["U"]={371914}},["end"]={["U"]={371914}},["obj"]={["I"]={558514}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650261]=nil end
pfDB["quests"]["enUS"][1650261]={["D"]="<Murfe drains the last drops of liquor from the glass, licks his lips, sets it down, and holds his head.>$B$BYes... I lost it again. I need your help to find it this time too. If I don't find it, my wife will kill me. The kid? W-What kid? Oh, right, my son. Wait, no, it's the ring! My wedding ring. I'm almost sure it fell into one of these glasses.$B$BP-Please help me recover my ring. One can be a bad father but not a bad husband.",["O"]="Search the beer mugs for Murfe's wedding ring.",["T"]="I Don't Know How I Ended Up Here"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650261]=nil end
pfDB["quests"]["zhCN"][1650261]={["D"]="<墨菲把杯子里最后几滴酒一饮而尽，舔了舔嘴唇，放下酒杯，抱住了头。>$B$B完了……我又把它弄丢了。这次我也需要你帮我找回来。要是找不到，我老婆非杀了我不可。孩子？什、什么孩子？哦，对，我儿子。等等，不对，是戒指！我的结婚戒指。我几乎可以肯定，它掉进这些酒杯里的某一个了。$B$B求、求你帮我找回戒指吧。人可以当个糟糕的父亲，但绝不能当个糟糕的丈夫。",["O"]="在啤酒杯中寻找墨菲的结婚戒指。",["T"]="我不知道怎么跑这儿来了"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650261]=nil end
pfCoA.imported[1650261]=true; pfCoA.friendText[1650261]=true
pfDB["quests"]["data"][1650262]={["lvl"]=-1,["start"]={["U"]={371915}},["end"]={["U"]={371915}},["obj"]={["I"]={558515}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650262]=nil end
pfDB["quests"]["enUS"][1650262]={["D"]="The specialty of our menu is none other than exciting crab skewers. They're so popular we can barely meet the demand!$B$BWould you help me restock my supplies again? The island's coasts are full of crabs; bring me their meat, and I'll reward you handsomely. Plus, I'll whip up a nice crab skewer for your troubles!",["O"]="Get 48 pieces of crab meat for Gobish.",["T"]="Crab Skewers"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650262]=nil end
pfDB["quests"]["zhCN"][1650262]={["D"]="我们菜单上的招牌菜，正是令人欲罢不能的蟹肉串。它太受欢迎了，我们简直供不应求！$B$B能再帮我补充一下食材吗？岛屿的海岸上满是螃蟹；把它们的肉带给我，我会给你丰厚的报酬。另外，作为酬谢，我还会亲手给你做一串美味的蟹肉串！",["O"]="为哥比什收集48块蟹肉。",["T"]="蟹肉串"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650262]=nil end
pfCoA.imported[1650262]=true; pfCoA.friendText[1650262]=true
pfDB["quests"]["data"][1650263]={["lvl"]=-1,["start"]={["U"]={371916}},["end"]={["U"]={371916}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650263]=nil end
pfDB["quests"]["enUS"][1650263]={["D"]="Agile hands, a touch of magic, and teamwork make fire juggling an art.$B$B<Labley spins around and, as he stops, gracefully holds a lit torch.>$B$BYou know what I want to see. Take one of my enchanted torches, find other interested visitors, and practice tossing the torches.$B$BAt the Azzar Faire, the real spectacle isn’t in the tricks, but in how we come together to perform them.",["O"]="Throw Labley’s magic torch 5 times to different players at the Azzar Faire.",["T"]="Magic and Fire Juggling"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650263]=nil end
pfDB["quests"]["zhCN"][1650263]={["D"]="灵巧的双手、一抹魔法，再加上默契的配合，共同造就了火焰杂耍这门艺术。$B$B<拉布利旋身一转，停下时优雅地举起一支燃烧的火炬。>$B$B你知道我想看什么。拿上一支我的附魔火炬，找其他感兴趣的游客一起练习抛接火炬吧。$B$B在阿扎尔博览会，真正的奇观并不在于戏法本身，而在于我们如何齐心协力地共同演绎它。",["O"]="在阿扎尔博览会向不同的玩家投掷拉布利的魔法火炬5次。",["T"]="魔法与火焰杂耍"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650263]=nil end
pfCoA.imported[1650263]=true; pfCoA.friendText[1650263]=true
pfDB["quests"]["data"][1650264]={["lvl"]=-1,["start"]={["U"]={372176}},["end"]={["U"]={372176}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650264]=nil end
pfDB["quests"]["enUS"][1650264]={["D"]="Do you remember the crypt beneath the tree where I sent you, the one where you faced the shadow and emerged victorious? I fear the abomination has returned. Such is the nature of evil; in time, all that is foul resurfaces. Yth'qwa is toying with us, make no mistake. Like a cat plays with a mouse.$B$BLet's bare our teeth. We may not be able to shut down the carnival, but we can cut down every twisted creature it throws at us.",["O"]="Defeat Yth'qwa's Misfit Abomination in the Withered Tree Crypt.",["T"]="The Sleeper's Misfit"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650264]=nil end
pfDB["quests"]["zhCN"][1650264]={["D"]="还记得我派你去过的那座树下地穴吗？就是你直面暗影并凯旋归来的地方。恐怕那头畸形憎恶又回来了。邪恶本性如此；假以时日，一切污秽终会卷土重来。毫无疑问，伊斯夸正在戏弄我们，就像猫捉弄老鼠一样。$B$B让我们亮出獠牙吧。或许我们无法关停这场嘉年华，但只要它放出扭曲的怪物，我们就能来一只斩一只。",["O"]="在枯树地穴击败伊斯夸的畸形憎恶。",["T"]="沉睡者的畸形造物"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650264]=nil end
pfCoA.imported[1650264]=true; pfCoA.friendText[1650264]=true
pfDB["quests"]["data"][1650266]={["lvl"]=-1,["start"]={["U"]={371921}},["end"]={["U"]={371921}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650266]=nil end
pfDB["quests"]["enUS"][1650266]={["D"]="Hey you! Dare to try another game of Bullet Romper? This game is breaking records. Get in the mech and face the enemy boss while challenging yourself in a war full of stimuli and obstacles.$B$BDo you think you have the reflexes and skill to survive the chaos that awaits you? Come on, prove it!",["O"]="Complete a Bullet Romper game.",["T"]="Breaking the Bullet Romper"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650266]=nil end
pfDB["quests"]["zhCN"][1650266]={["D"]="嘿，就是你！敢不敢再来玩一局“弹幕狂欢”？这游戏正不断刷新纪录呢！坐进机甲，直面敌方首领，在充满刺激与重重障碍的战火中挑战自我吧。$B$B你觉得自己有足够的反应速度和技巧，在前方等待你的混乱中活下来吗？来吧，证明给我看！",["O"]="完成一场“弹幕狂欢”小游戏。",["T"]="打破弹幕狂欢纪录"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650266]=nil end
pfCoA.imported[1650266]=true; pfCoA.friendText[1650266]=true
pfDB["quests"]["data"][1650267]={["lvl"]=-1,["start"]={["U"]={371922}},["end"]={["U"]={371922}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650267]=nil end
pfDB["quests"]["enUS"][1650267]={["D"]="The... void... whispers to me once more... Do you remember its echo?$B$B<Despite the bustle of the fair, Snagg's words resonate with you,a chilling familiarity as if awakening buried memories in your mind.>$B$BYou've already felt the void's claws. You know what it can offer... and what it can take away.$B$BRun. Flee again. Let your experience be your guide, and your will, your shield. The void will seek to break you once more. If you master it, the reward will be yours. But if you fail...$B$BWill you face the abyss again? Or will you let the void triumph without a fight?",["O"]="Complete a Shadow Eye game.",["T"]="Shadow Eye"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650267]=nil end
pfDB["quests"]["zhCN"][1650267]={["D"]="虚……空……再次向我低语……你还记得它的回响吗？$B$B<尽管博览会喧嚣嘈杂，斯纳格的话语却在你心中激起共鸣，一种令人不寒而栗的熟悉感仿佛唤醒了你脑海深处尘封的记忆。>$B$B你已经领教过虚空的利爪。你知道它能赐予什么……也知道它能夺走什么。$B$B奔跑吧。再次逃亡吧。让你的经验化作指引，让你的意志化作护盾。虚空将再一次企图击垮你。若你能驾驭它，奖励便归你所有。可若是失败……$B$B你愿意再度直面深渊吗？还是说，你要不战而降，任由虚空得胜？",["O"]="完成一局“暗影之眼”游戏。",["T"]="暗影之眼"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650267]=nil end
pfCoA.imported[1650267]=true; pfCoA.friendText[1650267]=true
pfDB["quests"]["data"][1650268]={["lvl"]=-1,["start"]={["U"]={371923}},["end"]={["U"]={371923}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650268]=nil end
pfDB["quests"]["enUS"][1650268]={["D"]="I see you're ready for more action.$B$B<Brumm takes a deep drag from his cigarette.>$B$BHere, you come to tighten the bolts, make those tires scream, and prove you've got the guts to ride one of my beasts.$B$BCome on, we're not here for nonsense! Get in the car and show the world your driving skills.",["O"]="Complete a Rainbow Race game.",["T"]="Burnt Rubber and Gasoline"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650268]=nil end
pfDB["quests"]["zhCN"][1650268]={["D"]="我看你已经准备好再来一场刺激的了。$B$B<布鲁姆狠狠吸了一口香烟。>$B$B来这儿，就是要拧紧螺栓，让轮胎发出尖啸，证明你有胆量驾驭我的猛兽座驾。$B$B行了，咱们来这儿可不是为了废话的！上车，向全世界展示你的车技吧。",["O"]="完成一局“彩虹竞速”游戏。",["T"]="焦胎与汽油"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650268]=nil end
pfCoA.imported[1650268]=true; pfCoA.friendText[1650268]=true
pfDB["quests"]["data"][1650269]={["lvl"]=-1,["start"]={["U"]={371936}},["end"]={["U"]={371936}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650269]=nil end
pfDB["quests"]["enUS"][1650269]={["D"]="Looks like you enjoyed the taste of revenge, huh? But remember: never trust a duck. No duck is innocent.$B$BSmash those ducks until they're plucked, avoid shooting the bombs, and protect yourself from the frogs and bears if you want to get far. Oh! And if the golden duck appears, stuff it with lead. Your score will thank you for it.$B$BWhat are you waiting for to massacre ducks?$B$B<Takk whispers to you rapidly in a threatening tone.>$B$BFor legal reasons, I must indicate that the ducks are not like real ducks. They're animatronics.",["O"]="Complete a Duck Hunt game.",["T"]="Lead Stuffed Ducks"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650269]=nil end
pfDB["quests"]["zhCN"][1650269]={["D"]="看来你很享受复仇的滋味，嗯？但记住：永远别相信鸭子。没有一只鸭子是无辜的。$B$B把那些鸭子打得毛都不剩，别打中炸弹，想走得更远还得提防青蛙和熊的袭击。哦！要是金鸭子现身了，用铅弹把它的肚子塞满吧。你的分数会感谢你的。$B$B你还等什么，快去大开杀戒、横扫鸭群吧！$B$B<塔克用极具威胁的语气迅速朝你低声说道。>$B$B出于法律原因，我必须声明，这些鸭子并非真正的鸭子。它们是机械玩偶。",["O"]="完成一局“猎鸭游戏”。",["T"]="满腹铅弹的鸭子"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650269]=nil end
pfCoA.imported[1650269]=true; pfCoA.friendText[1650269]=true
pfDB["quests"]["data"][1650270]={["lvl"]=-1,["start"]={["U"]={371937}},["end"]={["U"]={371937}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650270]=nil end
pfDB["quests"]["enUS"][1650270]={["D"]="I see you're back for another challenge. I love it!$B$BYou know I've designed several complex scenarios to traverse; only the most skilled in the art of jumping will be able to overcome them.$B$BNow put on the suit to keep gravity in check. You'll earn some rewards if you get far enough. You may feel a bit compressed inside the suit, but well… There's no comfortable way to master both magic and physics at the same time!",["O"]="Complete a Vertical Ascent game.",["T"]="Vertical Ascent"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650270]=nil end
pfDB["quests"]["zhCN"][1650270]={["D"]="看来你又回来接受新挑战了，我喜欢！$B$B你知道，我设计了数个错综复杂的关卡场景；只有最精通跳跃技艺的高手才能闯过去。$B$B现在穿上重力装备来稳住重力吧。只要走得够远，你就能赢得奖励。穿在里面可能会觉得有点紧绷，不过嘛……想同时驾驭魔法和物理学，本来就没有什么舒服的办法！",["O"]="完成一场“垂直攀升”小游戏。",["T"]="垂直攀升"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650270]=nil end
pfCoA.imported[1650270]=true; pfCoA.friendText[1650270]=true
pfDB["quests"]["data"][1650273]={["lvl"]=-1,["start"]={["U"]={99730}},["end"]={["U"]={99730}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650273]=nil end
pfDB["quests"]["enUS"][1650273]={["D"]="I knew you'd be back to try my game, Wonka Wonka! You probably remembered that every token you spend on this mini-game helps this endangered species continue to survive in Azeroth, right? <Laughs.>$B$BLet me quickly remind you of the goal, though you already know how it works: hop on a wonka mount, explore the tent, and rescue the lost wonkas before time runs out. But watch out for traps!$B$BPlay, show your commitment, and save as many wonkas as you can. Whoever rescues the most, wins!",["O"]="Complete a Wonka Wonka! game.",["T"]="Wonka Wonka!"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650273]=nil end
pfDB["quests"]["zhCN"][1650273]={["D"]="我就知道你会回来再玩我的“旺卡！旺卡！”游戏！你肯定记得，你在这个小游戏里花掉的每一枚代币，都在帮助这个濒危物种继续在艾泽拉斯繁衍生息，对吧？<大笑。>$B$B虽然你已经熟门熟路了，我还是快速提醒你一下目标：骑上一只旺卡坐骑，探索帐篷，在时间耗尽前解救迷路的旺卡。不过小心陷阱！$B$B来玩吧，展现你的热忱，尽可能多救些旺卡。谁救得最多，谁就是赢家！",["O"]="完成一局“旺卡！旺卡！”游戏。",["T"]="旺卡！旺卡！"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650273]=nil end
pfCoA.imported[1650273]=true; pfCoA.friendText[1650273]=true
pfDB["quests"]["data"][1650274]={["lvl"]=-1,["start"]={["U"]={372175}},["end"]={["U"]={372175}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650274]=nil end
pfDB["quests"]["enUS"][1650274]={["D"]="Oh... hey there, you're back! So, I've been keeping an eye on those nut-tighteners from down here, and… I don't want to be a nag, but the roller coaster crew still looks totally wiped out and parched. They're working so hard, and, let's be real, their job's pretty much a one-way ticket to Dangerville! Yikes...$B$BSo, I was thinking—if it's not too much trouble, maybe you could, you know, swing by and drop off some more refreshing water bottles? I just don't want them thinking they're on their own out there… because they're not. We've got their backs, right?$B$BSo… if you've got a sec, could you... maybe help them out again? Pretty please?",["O"]="Distribute 10 \"Selma's Refreshing Water\" bottles to the nut-tighteners on the roller coaster.",["T"]="A Toast to the Thirsty!"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650274]=nil end
pfDB["quests"]["zhCN"][1650274]={["D"]="哦……嘿，你回来啦！我一直在下面留意着那些拧螺母工人，嗯……我不想显得太唠叨，但过山车的工作人员看起来还是累坏了，渴得不行。他们干得那么卖力，说实话，那份活简直就是直奔鬼门关的单程票！哎呀……$B$B所以我在想——要是不太麻烦的话，你能不能顺路再给他们送几瓶清凉饮用水过去？我只是不想让他们觉得自己孤立无援……因为他们不是一个人。我们都在背后支持着他们，对吧？$B$B所以……要是你有空的话，能不能……再帮他们一次？拜托啦？",["O"]="将10瓶“塞尔玛的清凉饮用水”分发给过山车上的拧螺母工人。",["T"]="为口渴者干杯！"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650274]=nil end
pfCoA.imported[1650274]=true; pfCoA.friendText[1650274]=true
pfDB["quests"]["data"][1650275]={["lvl"]=-1,["start"]={["U"]={372180}},["end"]={["U"]={372180}},["obj"]={["I"]={5565,14341,17032,27857}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650275]=nil end
pfDB["quests"]["enUS"][1650275]={["D"]="Hey, you! How about taking another little trip to your faction's capital?$B$BSmuggling never goes out of style, and I'm going to need a ton of materials before my masterpiece is finished.$B$B<Bridda hands you a scroll with a list of names and goods.>$B$BThat's all you need. You'll find them in Stormwind, in the Trade District. Once you've bought everything, come find me at the Azzar Faire.",["O"]="Get the listed goods in Stormwind’s Trade District and bring them to Bridda at the Azzar Faire.",["T"]="Clandestine Contacts"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650275]=nil end
pfDB["quests"]["zhCN"][1650275]={["D"]="嘿，说的就是你！要不要再去一趟你们阵营的主城？$B$B走私永远不会过时，而且在我的杰作完工之前，还需要一大堆材料呢。$B$B<布里达递给你一卷写着名字和货物清单的卷轴。>$B$B要买的东西全在上面了。你可以在暴风城的贸易区找到他们。等所有东西都买齐了，就回阿扎尔博览会来找我。",["O"]="在暴风城贸易区收集清单上的货物，然后交给阿扎尔博览会的布里达。",["T"]="秘密线人"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650275]=nil end
pfCoA.imported[1650275]=true; pfCoA.friendText[1650275]=true
pfDB["quests"]["data"][1650276]={["lvl"]=-1,["start"]={["U"]={372180}},["end"]={["U"]={372180}},["obj"]={["I"]={5565,14341,17032,27854}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][1650276]=nil end
pfDB["quests"]["enUS"][1650276]={["D"]="Hey, you! How about taking another little trip to your faction's capital?$B$BSmuggling never goes out of style, and I'm going to need a ton of materials before my masterpiece is finished.$B$B<Bridda hands you a scroll with a list of names and goods.>$B$BThat's all you need. You'll find them in Orgrimmar, in the Valley of Strength. Once you've bought everything, come find me at the Azzar Faire.",["O"]="Get the listed goods in Orgrimmar's Valley of Strength and bring them to Bridda at the Azzar Faire.",["T"]="Clandestine Contacts"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][1650276]=nil end
pfDB["quests"]["zhCN"][1650276]={["D"]="嘿，说的就是你！要不要再去一趟你们阵营的主城？$B$B走私永远不会过时，而且在我的杰作完工之前，还需要一大堆材料呢。$B$B<布里达递给你一卷写着名字和货物清单的卷轴。>$B$B要买的东西全在上面了。你可以在奥格瑞玛的力量谷找到他们。等所有东西都买齐了，就回阿扎尔博览会来找我。",["O"]="在奥格瑞玛力量谷收集清单上的货物，然后交给阿扎尔博览会的布里达。",["T"]="秘密线人"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1650276]=nil end
pfCoA.imported[1650276]=true; pfCoA.friendText[1650276]=true
pfDB["quests"]["data"][4039500]={["lvl"]=1,["start"]={["U"]={9102011}},["end"]={["U"]={9102012}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039500]=nil end
pfDB["quests"]["enUS"][4039500]={["D"]="Easy there, easy. You came out of the stone shaking, they all do. Welcome to Revendreth, fledgling. Whatever you were before, the sinstone has read it, and this is what you are now.$B$BCudgelface keeps the hamlet's books, such as they are. Go and let him have a look at you before somebody important does.$B$BOh, and that mirror by the stone? It shows Sinfall, where Prince Renathal holds court. Fledglings who already know their road step through it and choose their banner at once. Most stay for the walk.",["O"]="Walk with Rendle through Pridefall Hamlet to Cudgelface.",["T"]="Awakened in Pridefall"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039500]=nil end
pfDB["quests"]["zhCN"][4039500]={["D"]="别急，慢慢来。你从石碑里出来时浑身发抖，大家刚来时都这样。欢迎来到雷文德斯，新生者。无论你生前是什么人，罪碑都已经读透了你，而这就是你现在的模样。$B$B村里的账簿归棍脸管——姑且算账簿吧。趁大人物还没盯上你，先过去让他瞧瞧。$B$B对了，石碑旁边那面镜子？里面映出的是堕罪堡，雷纳索尔王子就在那里召集部众。早已认清前路的新生者会直接跨过去，立刻选定自己的旗帜。不过大多数人还是会留下来走走看。",["O"]="与伦德尔一同穿过傲堕村，去见棍脸。",["T"]="苏醒于傲堕"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039500]=nil end
pfCoA.imported[4039500]=true; pfCoA.friendText[4039500]=true
pfDB["quests"]["data"][4039501]={["lvl"]=1,["start"]={["U"]={9102012}},["end"]={["U"]={9102013}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039501]=nil end
pfDB["quests"]["enUS"][4039501]={["D"]="Every soul that comes to Revendreth is written into a sinstone. Pride, cruelty, whatever weighed you down. Atone and the letters fade. Refuse, and, well, you will meet those ones.$B$BLook at the hamlet's sinstone and listen to one of the defiant souls. Then the Lord Chamberlain will want you.",["O"]="Examine the Pridefall Sinstone and hear out a Defiant Soul, then report to the Lord Chamberlain.",["T"]="The Sinstone"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039501]=nil end
pfDB["quests"]["zhCN"][4039501]={["D"]="每一个来到雷文德斯的灵魂，生平都会被刻上罪碑。傲慢、残忍，凡是拖累过你的罪孽都在上面。赎清罪孽，铭文便会褪去；若拒不悔改……呵，你很快就会见到那种人。$B$B去看看村里的罪碑，听听某个顽抗的灵魂怎么说。之后宫务大臣就会找你了。",["O"]="查看傲堕罪碑并倾听一名顽抗的灵魂的诉说，然后向宫务大臣报到。",["T"]="罪碑"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039501]=nil end
pfCoA.imported[4039501]=true; pfCoA.friendText[4039501]=true
pfDB["quests"]["data"][4039502]={["lvl"]=1,["start"]={["U"]={9102013}},["end"]={["U"]={9102016}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039502]=nil end
pfDB["quests"]["enUS"][4039502]={["D"]="The Master gathers new blood at Darkhaven, and you will be presented there. Rendle will drive us, and I will see that you arrive presentable.$B$BThe carriage waits behind me. Do try not to get anything on the upholstery.",["O"]="Ride the carriage to Darkhaven with the Lord Chamberlain.",["T"]="Invitation of the Master"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039502]=nil end
pfDB["quests"]["zhCN"][4039502]={["D"]="主人正在暗湾镇召集新血，你将在那里接受引见。伦德尔会替我们驾车，而我会确保你到场时体面得体。$B$B马车就在我身后候着。千万别把车厢里的织物弄脏了。",["O"]="与宫务大臣一同乘坐马车前往暗湾镇。",["T"]="主人的邀请"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039502]=nil end
pfCoA.imported[4039502]=true; pfCoA.friendText[4039502]=true
pfDB["quests"]["data"][4039503]={["lvl"]=1,["start"]={["U"]={9102016}},["end"]={["U"]={9102016}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039503]=nil end
pfDB["quests"]["enUS"][4039503]={["D"]="Devourers. They used to stay out in the wilds, but there is so little anima left that they come right up to the road to feed.$B$BFind Cudgelface and the Lord Chamberlain. North of here, I think. Please hurry.",["O"]="Find Cudgelface and the Lord Chamberlain north of the road, then return to Rendle.",["T"]="Bottom Feeders"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039503]=nil end
pfDB["quests"]["zhCN"][4039503]={["D"]="是吞噬者。它们过去只待在荒野里，但如今心能所剩无几，连大路边都敢上来觅食了。$B$B快去找棍脸和宫务大臣。应该就在这儿北边。求你快点。",["O"]="在道路北侧找到棍脸和宫务大臣，然后返回伦德尔处。",["T"]="底层噬者"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039503]=nil end
pfCoA.imported[4039503]=true; pfCoA.friendText[4039503]=true
pfDB["quests"]["data"][4039504]={["lvl"]=2,["start"]={["U"]={9102016}},["end"]={["U"]={9102019}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039504]=nil end
pfDB["quests"]["enUS"][4039504]={["D"]="There is a noble in a cage by the road. Nadjia the Mistblade. They say she duelled a lord and won, which is apparently a crime when the lord is important enough.$B$BLet her out. She can help you thin the devourers, and a sword is a sword.",["O"]="Release Nadjia the Mistblade, then slay 8 Devourer Mites and 2 Unbidden Worldeaters.",["T"]="The Greatest Duelist"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039504]=nil end
pfDB["quests"]["zhCN"][4039504]={["D"]="路边的笼子里关着一位贵族——“娜德佳，迷雾之刃”。听说她和一位领主决斗并赢了——只要那位领主地位够高，赢了他显然也成了罪过。$B$B把她放出来吧。她能帮你清理那些吞噬者，多一把剑总归是好事。",["O"]="释放“娜德佳，迷雾之刃”，然后消灭8只吞噬者螨虫和2只不请自来的噬界者。",["T"]="最伟大的决斗家"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039504]=nil end
pfCoA.imported[4039504]=true; pfCoA.friendText[4039504]=true
pfDB["quests"]["data"][4039505]={["lvl"]=2,["start"]={["U"]={9102019}},["end"]={["U"]={9102020}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039505]=nil end
pfDB["quests"]["enUS"][4039505]={["D"]="The Chamberlain has gone back to the coach and is pretending none of this happened. Go and tell him the road is clear. Do not mention me; he would only sulk.",["O"]="Walk with Nadjia the Mistblade to the Lord Chamberlain on the road to Darkhaven.",["T"]="On The Road Again"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039505]=nil end
pfDB["quests"]["zhCN"][4039505]={["D"]="宫务大臣已经回到马车旁了，还装作刚才什么都没发生过。去告诉他道路已经畅通。别提我，免得他又要生闷气。",["O"]="与“娜德佳，迷雾之刃”同行，前往通往暗湾镇的路上会合宫务大臣。",["T"]="重返旅途"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039505]=nil end
pfCoA.imported[4039505]=true; pfCoA.friendText[4039505]=true
pfDB["quests"]["data"][4039506]={["lvl"]=2,["start"]={["U"]={9102020}},["end"]={["U"]={9102020}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039506]=nil end
pfDB["quests"]["enUS"][4039506]={["D"]="Rebels, the Master calls them. Look at them. Souls that went too long without their share of anima and forgot how to be anything but hungry.$B$BThey will tear the coach apart for a single canister. Put them down.",["O"]="Slay 6 Famished Stragglers along the road.",["T"]="Rebels on the Road"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039506]=nil end
pfDB["quests"]["zhCN"][4039506]={["D"]="主人称他们为叛乱者。瞧瞧他们这副模样——太久没分到应得的心能，已经忘了一切，只剩下无尽的饥渴。$B$B为了一罐心能，他们能把整辆马车拆成碎片。解决掉他们。",["O"]="沿路消灭6名饥肠辘辘的落单者。",["T"]="路上的叛乱者"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039506]=nil end
pfCoA.imported[4039506]=true; pfCoA.friendText[4039506]=true
pfDB["quests"]["data"][4039507]={["lvl"]=2,["start"]={["U"]={9102020}},["end"]={["U"]={9102020}},["obj"]={["I"]={8700100}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039507]=nil end
pfDB["quests"]["enUS"][4039507]={["D"]="The coach was carrying the hamlet's tithe to Darkhaven. The crash scattered the canisters along the road.$B$BGather them up. Every drop. The Master counts them, and so do I.",["O"]="Collect 5 Anima Canisters spilled along the road.",["T"]="Anima Attrition"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039507]=nil end
pfDB["quests"]["zhCN"][4039507]={["D"]="这辆马车原本要将村子的什一税运往暗湾镇，结果翻车把心能罐撒得满路都是。$B$B把它们都捡回来，一滴不落。主人会清点数目，我也一样。",["O"]="收集散落在道路沿线的5个心能罐。",["T"]="心能损耗"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039507]=nil end
pfCoA.imported[4039507]=true; pfCoA.friendText[4039507]=true
pfDB["quests"]["data"][4039508]={["lvl"]=2,["start"]={["U"]={9102020}},["end"]={["U"]={9102022}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039508]=nil end
pfDB["quests"]["enUS"][4039508]={["D"]="The coach is fit to roll again. Take it to Darkhaven and wait for me by the anima stores. And fledgling, keep your eyes open. What you see there will teach you more than I care to.",["O"]="Speak with the Darkhaven Coachman, ride the carriage to Darkhaven and meet the Lord Chamberlain.",["T"]="To Darkhaven"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039508]=nil end
pfDB["quests"]["zhCN"][4039508]={["D"]="马车已经能重新上路了。乘车去暗湾镇，在心能仓库旁等我。还有，新生者，睁大眼睛看清楚。你在那里见到的一切，会比我愿意多嘴告诉你的更有教益。",["O"]="与暗湾镇马车夫交谈，乘坐马车前往暗湾镇并与宫务大臣会合。",["T"]="前往暗湾镇"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039508]=nil end
pfCoA.imported[4039508]=true; pfCoA.friendText[4039508]=true
pfDB["quests"]["data"][4039509]={["lvl"]=2,["start"]={["U"]={9102022}},["end"]={["U"]={9102023}},["obj"]={["I"]={8700101}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039509]=nil end
pfDB["quests"]["enUS"][4039509]={["D"]="Mistress Mihaela keeps the town's Stoneborn. Without anima they sleep where they stand, and Darkhaven sleeps unguarded with them.$B$BThere is a cage of anima by her stores. Take it, and wake as many of them as you can. Six should satisfy the Master's ledger.",["O"]="Take the Anima Cage and wake 6 Dormant Stoneborn in Darkhaven, then see Mistress Mihaela.",["T"]="The Stoneborn"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039509]=nil end
pfDB["quests"]["zhCN"][4039509]={["D"]="镇上的石裔魔归米哈埃拉夫人照管。没有心能，它们就会在原地沉眠，暗湾镇也随之失去防卫。$B$B她的仓库旁放着一个心能牢笼。拿上它，尽量多唤醒几个。六个就足以让主人的账目交代过去了。",["O"]="拿起心能牢笼，唤醒暗湾镇的6名休眠的石裔魔，然后去见米哈埃拉夫人。",["T"]="石裔魔"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039509]=nil end
pfCoA.imported[4039509]=true; pfCoA.friendText[4039509]=true
pfDB["quests"]["data"][4039510]={["lvl"]=3,["start"]={["U"]={9102023}},["end"]={["U"]={9102022}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039510]=nil end
pfDB["quests"]["enUS"][4039510]={["D"]="The cage you emptied has drawn feeders to my stores. They can smell anima through stone. They gather in the Feeders' Thicket below our walls: drive off four of the moths and two of the gorgers before they drink what little is left.$B$BThen take my plea to the Lord Chamberlain. Tell him Darkhaven needs anima, not promises. Tell him... no. Just tell him we need it.",["O"]="Slay 4 Anima-Starved Moths and 2 Bloated Gorgers in the Feeders' Thicket, then carry Mistress Mihaela's plea to the Lord Chamberlain.",["T"]="A Plea to the Harvesters"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039510]=nil end
pfDB["quests"]["zhCN"][4039510]={["D"]="你用空了那个牢笼，结果把觅食者引到了我的仓库附近。它们隔着石头都能闻到心能的气味。它们聚集在城墙下的噬灵林地里：趁它们喝干仅剩的那点存货之前，赶走四只渴求心能的飞蛾和两只膨胀的饕餮者。$B$B然后把我的请愿带给宫务大臣。告诉他暗湾镇需要的是心能，不是空口承诺。告诉他……算了，只管告诉他我们需要心能。",["O"]="在噬灵林地消灭4只渴求心能的飞蛾和2只膨胀的饕餮者，然后将米哈埃拉夫人的请愿带给宫务大臣。",["T"]="向收割者请愿"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039510]=nil end
pfCoA.imported[4039510]=true; pfCoA.friendText[4039510]=true
pfDB["quests"]["data"][4039511]={["lvl"]=3,["start"]={["U"]={9102025}},["end"]={["U"]={9102027}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039511]=nil end
pfDB["quests"]["enUS"][4039511]={["D"]="The Master will see you now. Do not keep him waiting; nobody keeps him waiting twice.$B$BMyskia will carry you to the Court of the Harvesters. Hold on, and do not look down. Fledglings never like what they see.",["O"]="Speak with Myskia to fly to the Court of the Harvesters, then report to the Lord Chamberlain.",["T"]="The Master Awaits"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039511]=nil end
pfDB["quests"]["zhCN"][4039511]={["D"]="主人现在要见你。别让他久等，从来没有人敢让他等上第二次。$B$B密丝吉亚会载你飞往收割者庭院。抓紧了，别往下看——新生者从来不会喜欢下面那副景象。",["O"]="与密丝吉亚交谈，飞往收割者庭院，然后向宫务大臣报到。",["T"]="主人在等候"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039511]=nil end
pfCoA.imported[4039511]=true; pfCoA.friendText[4039511]=true
pfDB["quests"]["data"][4039512]={["lvl"]=3,["start"]={["U"]={9102028}},["end"]={["U"]={9102028}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039512]=nil end
pfDB["quests"]["enUS"][4039512]={["D"]="So this is the newest of my children. Come, let us see what the stone has made of you.$B$BMy Harvesters keep this realm turning: the Tithelord gathers, the Fearstalker hunts, the Stonewright builds and the Countess... entertains. Speak with each. Learn how Revendreth serves me. Then return.",["O"]="Speak with the Tithelord, the Fearstalker, the Stonewright and the Countess, then return to Sire Denathrius.",["T"]="The Authority of Revendreth"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039512]=nil end
pfDB["quests"]["zhCN"][4039512]={["D"]="原来这就是我最新的孩子。过来，让我看看罪碑把你塑造成了什么模样。$B$B我的各位收割者维系着这片国度的运转：什一税领主负责征集，恐惧潜猎者负责狩猎，塑石师负责建造，而女伯爵……负责款待。去和他们一一交谈，了解雷文德斯是如何侍奉我的，然后再回来见我。",["O"]="分别与什一税领主、恐惧潜猎者、塑石师和女伯爵交谈，然后返回德纳修斯大帝处。",["T"]="雷文德斯的权威"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039512]=nil end
pfCoA.imported[4039512]=true; pfCoA.friendText[4039512]=true
pfDB["quests"]["data"][4039513]={["lvl"]=3,["start"]={["U"]={9102027}},["end"]={["U"]={9102033}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039513]=nil end
pfDB["quests"]["enUS"][4039513]={["D"]="There is a noble called the Accuser who asks impertinent questions about the tithe. Her followers, the Avowed, hold the western end of Penance Bridge.$B$BClear them out. I do not get my hands dirty, which is why I have you. When it is done, Echelon's gargoyle will carry you over the chasm; Echelon waits on the far side.",["O"]="Slay 8 Avowed Zealots and 6 Carved Lookouts at Penance Bridge, then let Echelon's gargoyle carry you to Echelon.",["T"]="I Don't Get My Hands Dirty"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039513]=nil end
pfDB["quests"]["zhCN"][4039513]={["D"]="有位名叫指控官的贵族，总是对什一税提出些放肆的质疑。她的追随者宣罪者正盘踞在忏悔之桥西端。$B$B把他们清理干净。我从不亲自动手沾脏手指，这也是我留着你的原因。事成之后，艾谢朗的石像鬼会载你飞越裂谷，艾谢朗就在对岸等你。",["O"]="在忏悔之桥消灭8名宣罪者狂热者和6名雕石哨兵，然后让艾谢朗的石像鬼载你去见艾谢朗。",["T"]="绝不脏手"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039513]=nil end
pfCoA.imported[4039513]=true; pfCoA.friendText[4039513]=true
pfDB["quests"]["data"][4039514]={["lvl"]=3,["start"]={["U"]={9102033}},["end"]={["U"]={9102035}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039514]=nil end
pfDB["quests"]["enUS"][4039514]={["D"]="The Chamberlain wants the Accuser's sinstone read before he moves against her. It stands just there.$B$BLook at it closely, fledgling. Some of the letters look... fresher than the rest.",["O"]="Investigate the Accuser's Sinstone, then report to the Lord Chamberlain.",["T"]="The Accuser's Sinstone"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039514]=nil end
pfDB["quests"]["zhCN"][4039514]={["D"]="宫务大臣在对指控官动手之前，想要先查清她的罪碑。碑就立在那边。$B$B仔细看看，新生者。上面有几个字看起来……比其余的刻得更新。",["O"]="调查指控官的罪碑，然后向宫务大臣汇报。",["T"]="指控官的罪碑"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039514]=nil end
pfCoA.imported[4039514]=true; pfCoA.friendText[4039514]=true
pfDB["quests"]["data"][4039515]={["lvl"]=3,["start"]={["U"]={9102035}},["end"]={["U"]={9102036}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039515]=nil end
pfDB["quests"]["enUS"][4039515]={["D"]="Inquisitor Stelia hid her records in the Avowed crypts east of here. Search them. Echelon will meet you there; he flies faster than you walk.",["O"]="Search 3 Sealed Avowed Crypts east of Penance Bridge, then meet Echelon.",["T"]="Inquisitor Stelia's Sinstone"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039515]=nil end
pfDB["quests"]["zhCN"][4039515]={["D"]="审判官斯泰莉亚把她的记录藏在了这儿东边的宣罪者墓穴里。去搜查一番。艾谢朗会在那里与你会合，他飞得可比你走得快。",["O"]="搜查忏悔之桥东侧的3座封闭的宣罪者墓穴，然后与艾谢朗会合。",["T"]="审判官斯泰莉亚的罪碑"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039515]=nil end
pfCoA.imported[4039515]=true; pfCoA.friendText[4039515]=true
pfDB["quests"]["data"][4039516]={["lvl"]=3,["start"]={["U"]={9102036}},["end"]={["U"]={9102036}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039516]=nil end
pfDB["quests"]["enUS"][4039516]={["D"]="Temel cries the sins of the condemned in the streets. He hates Stelia more than any of them. Talk to him.",["O"]="Speak with Temel, the Sin Herald, then return to Echelon.",["T"]="Temel, the Sin Herald"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039516]=nil end
pfDB["quests"]["zhCN"][4039516]={["D"]="特梅尔常在街上高声宣读受刑者的罪状。在所有人当中，他最恨斯泰莉亚。去和他谈谈。",["O"]="与罪孽传令官特梅尔交谈，然后返回艾谢朗处。",["T"]="特梅尔，罪孽传令官"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039516]=nil end
pfCoA.imported[4039516]=true; pfCoA.friendText[4039516]=true
pfDB["quests"]["data"][4039517]={["lvl"]=4,["start"]={["U"]={9102036}},["end"]={["U"]={9102036}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039517]=nil end
pfDB["quests"]["enUS"][4039517]={["D"]="Stelia waits to the west, guarding her sinstone. She will not give it up. Take it from her.",["O"]="Slay Inquisitor Stelia.",["T"]="Herald Their Demise"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039517]=nil end
pfDB["quests"]["zhCN"][4039517]={["D"]="斯泰莉亚就在西边守着她的罪碑。她是不会乖乖交出来的。去从她手里夺过来。",["O"]="消灭审判官斯泰莉亚。",["T"]="宣告覆灭"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039517]=nil end
pfCoA.imported[4039517]=true; pfCoA.friendText[4039517]=true
pfDB["quests"]["data"][4039518]={["lvl"]=4,["start"]={["U"]={9102036}},["end"]={["U"]={9102038}},["obj"]={["I"]={8700102}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039518]=nil end
pfDB["quests"]["enUS"][4039518]={["D"]="Inquisitor Vilhelm broke his sinstone and scattered the pieces rather than hand it over. That alone tells you something.$B$BFind the fragments north of the bridge. I will meet you there.",["O"]="Collect 3 Hidden Sinstone Fragments, then meet Echelon to the north.",["T"]="Inquisitor Vilhelm's Sinstone"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039518]=nil end
pfDB["quests"]["zhCN"][4039518]={["D"]="审判官维尔海姆宁可砸碎自己的罪碑、把碎片四处散落，也不肯把它交出来。光是这一点就足以说明问题了。$B$B去桥北面把那些碎片找回来，我在那里与你会合。",["O"]="收集3块隐藏的罪碑碎片，然后向北与艾谢朗会合。",["T"]="审判官维尔海姆的罪碑"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039518]=nil end
pfCoA.imported[4039518]=true; pfCoA.friendText[4039518]=true
pfDB["quests"]["data"][4039519]={["lvl"]=4,["start"]={["U"]={9102038}},["end"]={["U"]={9102039}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039519]=nil end
pfDB["quests"]["enUS"][4039519]={["D"]="Vilhelm knows who wrote those letters. He will never say. End him before he warns the Chamberlain we are asking questions.$B$BThen take the Inquisitors' stones to the Chamberlain at the ritual circle. Watch his face when he takes them.",["O"]="Slay Inquisitor Vilhelm, then bring the Inquisitors' sinstones to the Lord Chamberlain.",["T"]="Ending the Inquisitor"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039519]=nil end
pfDB["quests"]["zhCN"][4039519]={["D"]="维尔海姆知道是谁刻下那些字的，但他绝不会吐口。趁他还没向宫务大臣通风报信说我们在打听底细，先解决掉他。$B$B然后把审判官们的罪碑带到仪式法阵交给宫务大臣。他接过去的时候，仔细看看他的脸色。",["O"]="消灭审判官维尔海姆，然后将审判官们的罪碑交给宫务大臣。",["T"]="终结审判官"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039519]=nil end
pfCoA.imported[4039519]=true; pfCoA.friendText[4039519]=true
pfDB["quests"]["data"][4039521]={["lvl"]=4,["start"]={["U"]={9102039}},["end"]={["U"]={9102039}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039521]=nil end
pfDB["quests"]["enUS"][4039521]={["D"]="I will bind the stones and bear witness against her before the Master. The Avowed will try to stop it. They always try.$B$BStand at the circle while I work, and kill whoever comes.",["O"]="Witness the Lord Chamberlain's ritual and slay 4 Avowed Ritualists.",["T"]="The Accuser's Secret"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039521]=nil end
pfDB["quests"]["zhCN"][4039521]={["D"]="我要束缚这些罪碑，并在主人面前作证控告她。宣罪者肯定会来阻挠，他们总是如此。$B$B我施法时你守在法阵旁，来一个杀一个。",["O"]="见证宫务大臣的仪式，并消灭4名宣罪者祭师。",["T"]="指控官的秘密"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039521]=nil end
pfCoA.imported[4039521]=true; pfCoA.friendText[4039521]=true
pfDB["quests"]["data"][4039522]={["lvl"]=4,["start"]={["U"]={9102039}},["end"]={["U"]={9102040}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039522]=nil end
pfDB["quests"]["enUS"][4039522]={["D"]="The Accuser has been taken. The prison coach will carry you and her to the Master. Deliver her, and do not listen to anything she says on the way.",["O"]="Fly with the caged Accuser and deliver her to Sire Denathrius.",["T"]="The Accuser's Fate"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039522]=nil end
pfDB["quests"]["zhCN"][4039522]={["D"]="指控官已经落网。囚车会载着你和她去见主人。把她交上去，一路上她说什么都别听。",["O"]="押送关在笼中的指控官飞行，将她移交给德纳修斯大帝。",["T"]="指控官的命运"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039522]=nil end
pfCoA.imported[4039522]=true; pfCoA.friendText[4039522]=true
pfDB["quests"]["data"][4039523]={["lvl"]=4,["start"]={["U"]={9102040}},["end"]={["U"]={9102040}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039523]=nil end
pfDB["quests"]["enUS"][4039523]={["D"]="Before she goes to the Hunt, she may speak. Go on. Let her say her piece to you, fledgling. Then come back and tell me what she said. I collect last words.",["O"]="Hear the Accuser's last words, then return to Sire Denathrius.",["T"]="A Lesson in Humility"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039523]=nil end
pfDB["quests"]["zhCN"][4039523]={["D"]="在她被送去狩猎之前，倒不妨听她说几句。去吧，新生者，让她把想说的话都对你说完，然后回来转告我。我一向喜欢收集遗言。",["O"]="听取指控官的临终遗言，然后返回德纳修斯大帝处。",["T"]="谦卑的一课"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039523]=nil end
pfCoA.imported[4039523]=true; pfCoA.friendText[4039523]=true
pfDB["quests"]["data"][4039524]={["lvl"]=5,["start"]={["U"]={9102040}},["end"]={["U"]={9102042}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039524]=nil end
pfDB["quests"]["enUS"][4039524]={["D"]="The Fearstalker keeps her lodge in the Grove of Terror, south of here. My dredbat handler will fly you there. She will teach you how Revendreth punishes those who will not atone. Go.",["O"]="Speak with the Dredbat Handler and fly to the Fearstalker in the Grove of Terror.",["T"]="The Grove of Terror"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039524]=nil end
pfDB["quests"]["zhCN"][4039524]={["D"]="恐惧潜猎者的营地就在南边的恐怖林地。我的泥蝠驯养师会载你飞过去。她会教你雷文德斯是如何惩戒那些拒不赎罪之徒的。去吧。",["O"]="与泥蝠驯养师交谈，飞往恐怖林地去见恐惧潜猎者。",["T"]="恐怖林地"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039524]=nil end
pfCoA.imported[4039524]=true; pfCoA.friendText[4039524]=true
pfDB["quests"]["data"][4039525]={["lvl"]=5,["start"]={["U"]={9102042}},["end"]={["U"]={9102045}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039525]=nil end
pfDB["quests"]["enUS"][4039525]={["D"]="Every hunt needs prey. Houndmaster Loksey ran my hounds until he let one starve. Now he will run from them.$B$BSinreader Nicola has his sins. Hear them, then drive the binding stake beside him. Flockmaster Sergio will want to know he is ready.",["O"]="Consult Sinreader Nicola and drive the Binding Stake beside Houndmaster Loksey, then report to Flockmaster Sergio.",["T"]="Dread Priming"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039525]=nil end
pfDB["quests"]["zhCN"][4039525]={["D"]="每场狩猎都需要猎物。驯犬者洛克希曾替我管束猎犬，直到他活活饿死了一只。现在轮到他在猎犬追逐下奔逃了。$B$B读罪者尼古拉记着他的罪状。去听听那些罪行，然后在他身旁钉下束缚木桩。蝠群大师塞尔吉奥要知道他已经准备就绪。",["O"]="向读罪者尼古拉问询，在驯犬者洛克希身旁钉下束缚木桩，然后向蝠群大师塞尔吉奥汇报。",["T"]="恐惧预热"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039525]=nil end
pfCoA.imported[4039525]=true; pfCoA.friendText[4039525]=true
pfDB["quests"]["data"][4039526]={["lvl"]=5,["start"]={["U"]={9102045}},["end"]={["U"]={9102045}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039526]=nil end
pfDB["quests"]["enUS"][4039526]={["D"]="The hunt rides behind an alpha. Duskterror roosts east of here and answers to whoever can beat her. Bring her down, and drive the binding stake so Loksey's scent marks the trail.",["O"]="Subdue Duskterror and drive the Binding Stake.",["T"]="Alpha Bat"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039526]=nil end
pfDB["quests"]["zhCN"][4039526]={["D"]="狩猎总得跟着头领走。暮色恐魔栖息在东边，谁能打服她，她就听命于谁。把她打下来，再钉下束缚木桩，好让洛克希的气味标记出猎踪。",["O"]="制服暮色恐魔并钉下束缚木桩。",["T"]="头领蝙蝠"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039526]=nil end
pfCoA.imported[4039526]=true; pfCoA.friendText[4039526]=true
pfDB["quests"]["data"][4039527]={["lvl"]=5,["start"]={["U"]={9102045}},["end"]={["U"]={9102048}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039527]=nil end
pfDB["quests"]["enUS"][4039527]={["D"]="Take Loksey up to Wanecrypt Hill where the Fearstalker waits. He will walk. He knows what happens if he does not.",["O"]="Escort Houndmaster Loksey to Wanecrypt Hill.",["T"]="King of the Hill"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039527]=nil end
pfDB["quests"]["zhCN"][4039527]={["D"]="把洛克希带到凋墓山上去，恐惧潜猎者正在那里等候。他会乖乖走的——他清楚不走的下场。",["O"]="押送驯犬者洛克希前往凋墓山。",["T"]="山丘之王"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039527]=nil end
pfCoA.imported[4039527]=true; pfCoA.friendText[4039527]=true
pfDB["quests"]["data"][4039528]={["lvl"]=5,["start"]={["U"]={9102048}},["end"]={["U"]={9102048}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039528]=nil end
pfDB["quests"]["enUS"][4039528]={["D"]="Ring the hunting bell. Every gargon in the Banewood will hear it, and every penitent will know that tonight is their night.",["O"]="Ring the Hunting Bell on Wanecrypt Hill.",["T"]="Let the Hunt Begin"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039528]=nil end
pfDB["quests"]["zhCN"][4039528]={["D"]="敲响狩猎之钟。灾林里的每一只加尔贡都会听见钟声，而每一个赎罪者也会明白，今夜轮到他们了。",["O"]="敲响凋墓山上的狩猎之钟。",["T"]="狩猎开始"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039528]=nil end
pfCoA.imported[4039528]=true; pfCoA.friendText[4039528]=true
pfDB["quests"]["data"][4039529]={["lvl"]=5,["start"]={["U"]={9102048}},["end"]={["U"]={9102052}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039529]=nil end
pfDB["quests"]["enUS"][4039529]={["D"]="Three penitents fled into the Banewood. Run them down. Crimelord Tiana, Yoshai the Merciless, and Truulax, a gargon who bit the wrong hand.$B$BWhen it is done, the Honored Hopebreaker will take your report.",["O"]="Hunt down Crimelord Tiana, Yoshai the Merciless and Truulax, then report to the Honored Hopebreaker.",["T"]="The Penitent Hunt"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039529]=nil end
pfDB["quests"]["zhCN"][4039529]={["D"]="三个赎罪者逃进了灾林，把他们统统追杀殆尽：罪魁蒂安娜、无情的约沙伊，还有图鲁拉克斯——一只咬错人的加尔贡。$B$B事成之后，向尊贵的碎望者汇报即可。",["O"]="猎杀罪魁蒂安娜、无情的约沙伊和图鲁拉克斯，然后向尊贵的碎望者汇报。",["T"]="赎罪者狩猎"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039529]=nil end
pfCoA.imported[4039529]=true; pfCoA.friendText[4039529]=true
pfDB["quests"]["data"][4039530]={["lvl"]=5,["start"]={["U"]={9102052}},["end"]={["U"]={9102052}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039530]=nil end
pfDB["quests"]["enUS"][4039530]={["D"]="Devourers are swarming the western Banewood, drinking what the hunt leaves behind. Clear them before they drain the grove dry.",["O"]="Slay 5 Ravenous Thirstlurkers and 6 Invasive Mites in the western Banewood.",["T"]="Devour This"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039530]=nil end
pfDB["quests"]["zhCN"][4039530]={["D"]="吞噬者正在灾林西部成群结队地游荡，贪婪地吸食狩猎留下的残余。趁它们把整片林地吸干之前，把它们清理干净。",["O"]="在灾林西部消灭5只贪婪的渴血潜伏者和6只入侵螨虫。",["T"]="尝尝这个"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039530]=nil end
pfCoA.imported[4039530]=true; pfCoA.friendText[4039530]=true
pfDB["quests"]["data"][4039531]={["lvl"]=6,["start"]={["U"]={9102052}},["end"]={["U"]={9102053}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039531]=nil end
pfDB["quests"]["enUS"][4039531]={["D"]="She was seen north of the Banewood, near an old mirror. Find her. Bring back her head, or do not come back.",["O"]="Find the Accuser north of the Banewood.",["T"]="The Accuser"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039531]=nil end
pfDB["quests"]["zhCN"][4039531]={["D"]="有人在灾祸林北部一面古老的魔镜附近见过她。找到她。提着她的头回来，否则就别回来了。",["O"]="在灾祸林北部找到指控官。",["T"]="指控官"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039531]=nil end
pfCoA.imported[4039531]=true; pfCoA.friendText[4039531]=true
pfDB["quests"]["data"][4039532]={["lvl"]=6,["start"]={["U"]={9102053}},["end"]={["U"]={9102053}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039532]=nil end
pfDB["quests"]["enUS"][4039532]={["D"]="This mirror shows what was, not what we are told. Look into it. You will see the tithe leave Castle Nathria, and you will see where it goes.$B$BThe Master's Crimson Assassins are already closing in. When you have seen, help me hold them off.",["O"]="Look into the Mirror of Truth and slay 6 Crimson Assassins.",["T"]="A Reflection of Truth"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039532]=nil end
pfDB["quests"]["zhCN"][4039532]={["D"]="这面镜子映照的是曾经发生过的真相，而不是别人灌输给我们的说辞。朝里面看吧。你会看到什一税离开纳斯利亚堡，也会看到它究竟流向了何方。$B$B主人的猩红刺客已经逼近了。等你看完之后，帮我挡住他们。",["O"]="凝视真理之镜，并击杀6名猩红刺客。",["T"]="真理的倒影"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039532]=nil end
pfCoA.imported[4039532]=true; pfCoA.friendText[4039532]=true
pfDB["quests"]["data"][4039533]={["lvl"]=6,["start"]={["U"]={9102053}},["end"]={["U"]={9102054}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039533]=nil end
pfDB["quests"]["enUS"][4039533]={["D"]="There are others who know. They hide in Dredhollow, south-west of the Banewood. Walk with me, and keep your eyes open. The Master's hunters watch these roads.",["O"]="Walk with the Accuser to Dredhollow.",["T"]="Dredhollow"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039533]=nil end
pfDB["quests"]["zhCN"][4039533]={["D"]="还有其他人也知道真相。他们藏身在灾祸林西南方的泥洼村。跟我走，把眼睛放亮些。主人的猎手正盯着这些道路。",["O"]="随指控官一同前往泥洼村。",["T"]="泥洼村"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039533]=nil end
pfCoA.imported[4039533]=true; pfCoA.friendText[4039533]=true
pfDB["quests"]["data"][4039534]={["lvl"]=6,["start"]={["U"]={9102054}},["end"]={["U"]={9102055}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039534]=nil end
pfDB["quests"]["enUS"][4039534]={["D"]="Three Hopebreakers lead the Fearstalker's patrols around Dredhollow. Marku, Vilstav and Mursa. While they live, nobody here sleeps.$B$BBreak them. I will be at the southern camp.",["O"]="Slay Hopebreakers Marku, Vilstav and Mursa, then meet the Accuser at the southern camp.",["T"]="Breaking the Hopebreakers"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039534]=nil end
pfDB["quests"]["zhCN"][4039534]={["D"]="三名碎望者正率领着恐惧潜猎者的巡逻队在泥洼村周围活动——马库、维尔斯塔夫和穆尔萨。只要他们还活着，这里就没人能睡个安稳觉。$B$B击溃他们。我在南部营地等你。",["O"]="击杀碎望者马库、维尔斯塔夫和穆尔萨，然后前往南部营地与指控官会合。",["T"]="击溃碎望者"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039534]=nil end
pfCoA.imported[4039534]=true; pfCoA.friendText[4039534]=true
pfDB["quests"]["data"][4039535]={["lvl"]=6,["start"]={["U"]={9102055}},["end"]={["U"]={9102055}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039535]=nil end
pfDB["quests"]["enUS"][4039535]={["D"]="The Fearstalker's tithe stores sit unguarded now. Rig the containers so they cannot be carted off to Castle Nathria. What the Master cannot take, our people can drink.",["O"]="Rig 6 Unguarded Anima Containers near Dredhollow.",["T"]="They Won't Know What Hit Them"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039535]=nil end
pfDB["quests"]["zhCN"][4039535]={["D"]="恐惧潜猎者的什一税储藏点眼下无人看守。对那些容器做些手脚，别让它们被运往纳斯利亚堡。主人带不走的东西，正好留给我们自己人享用。",["O"]="在泥洼村附近对6个无人看守的心能容器做手脚。",["T"]="打他们个措手不及"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039535]=nil end
pfCoA.imported[4039535]=true; pfCoA.friendText[4039535]=true
pfDB["quests"]["data"][4039536]={["lvl"]=6,["start"]={["U"]={9102059}},["end"]={["U"]={9102059}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039536]=nil end
pfDB["quests"]["enUS"][4039536]={["D"]="I am General Draven. The Stoneborn swore to protect Revendreth, not the Master's purse. Some of mine still waver, and the Avowed keep wardens on them day and night.$B$BCut down the wardens, then speak with Watchmaster Boromod and Tactician Sakaa. Tell them what you saw in the mirror, then come back to me here.",["O"]="Slay 4 Avowed Wardens near Dredhollow, recruit Watchmaster Boromod and Tactician Sakaa, then return to General Draven at the southern camp.",["T"]="Rebel Reinforcements"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039536]=nil end
pfDB["quests"]["zhCN"][4039536]={["D"]="我是德莱文将军。石裔魔发誓守护的是雷文德斯，而不是主人的私囊。我手下还有些人犹豫不决，而宣罪者派了典狱官日夜看管着他们。$B$B解决掉那些典狱官，然后去和守望大师波罗莫德以及战术家萨卡谈谈。把你在镜中看到的一切告诉他们，之后回到这里找我。",["O"]="在泥洼村附近击杀4名宣罪者典狱官，招募守望大师波罗莫德和战术家萨卡，然后回到南部营地向德莱文将军复命。",["T"]="反抗军援兵"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039536]=nil end
pfCoA.imported[4039536]=true; pfCoA.friendText[4039536]=true
pfDB["quests"]["data"][4039537]={["lvl"]=7,["start"]={["U"]={9102055}},["end"]={["U"]={9102054}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039537]=nil end
pfDB["quests"]["enUS"][4039537]={["D"]="The Fearstalker is coming for me herself. Good. I have let her think I am alone.$B$BWhen she arrives, we end her. Together.",["O"]="Slay the Fearstalker when she comes for the Accuser, then return to Dredhollow.",["T"]="The Fearstalker"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039537]=nil end
pfDB["quests"]["zhCN"][4039537]={["D"]="恐惧潜猎者亲自冲我来了。很好。我故意让她以为我孤身一人。$B$B等她一到，我们就联手了结她。",["O"]="在恐惧潜猎者前来追杀指控官时将其击杀，然后返回泥洼村。",["T"]="恐惧潜猎者"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039537]=nil end
pfCoA.imported[4039537]=true; pfCoA.friendText[4039537]=true
pfDB["quests"]["data"][4039538]={["lvl"]=7,["start"]={["U"]={9102054}},["end"]={["U"]={9102060}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039538]=nil end
pfDB["quests"]["enUS"][4039538]={["D"]="Renathal, the Master's own son, turned against him and vanished. Only Theotar, the Mad Duke, would know where. The Master exiled him to the Desiccation.$B$BStonehead, a dredger west of here, can get you past the Master's wardens. He forges things.",["O"]="Find Stonehead west of Dredhollow.",["T"]="Where is Prince Renathal?"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039538]=nil end
pfDB["quests"]["zhCN"][4039538]={["D"]="雷纳索尔——主人的亲生之子——在反叛之后销声匿迹了。只有癫狂公爵西奥塔才可能知道他的下落。主人将他流放到了枯竭之地。$B$B这西边有个叫石头脑袋的泥仆，能帮你绕过主人的守卫。他擅长伪造东西。",["O"]="在泥洼村西方找到石头脑袋。",["T"]="雷纳索尔王子身在何处？"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039538]=nil end
pfCoA.imported[4039538]=true; pfCoA.friendText[4039538]=true
pfDB["quests"]["data"][4039539]={["lvl"]=7,["start"]={["U"]={9102060}},["end"]={["U"]={9102060}},["obj"]={["I"]={8700103,8700104}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039539]=nil end
pfDB["quests"]["enUS"][4039539]={["D"]="I need proper parchment and a proper calligraphy set. The Forbidden Scribes south of here have both, and they are very possessive about them.",["O"]="Collect 4 Blank Parchment and a Venthyr Calligraphy Set from the Forbidden Scribes.",["T"]="Sign Your Own Death Warrant"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039539]=nil end
pfDB["quests"]["zhCN"][4039539]={["D"]="我需要像样的羊皮纸和一套正经的书法工具。南边的禁忌抄写员两样都有，而且把它们护得死紧。",["O"]="从禁忌抄写员那里收集4张空白羊皮纸和一套温西尔书法工具。",["T"]="签下你自己的死刑令"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039539]=nil end
pfCoA.imported[4039539]=true; pfCoA.friendText[4039539]=true
pfDB["quests"]["data"][4039540]={["lvl"]=7,["start"]={["U"]={9102061}},["end"]={["U"]={9102062}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039540]=nil end
pfDB["quests"]["enUS"][4039540]={["D"]="Oh! A visitor. The duke does so love visitors, when he remembers he has them. Follow me, follow me! Mind the ledge!",["O"]="Follow Lost Sybille along the ledge to Theotar.",["T"]="Chasing Madness"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039540]=nil end
pfDB["quests"]["zhCN"][4039540]={["D"]="哦！有访客来了。公爵可喜欢访客了——只要他还记得自己有访客。跟我来，跟我来！小心脚下的岩架！",["O"]="沿着岩架跟随迷失的希比尔前往西奥塔处。",["T"]="追寻癫狂"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039540]=nil end
pfCoA.imported[4039540]=true; pfCoA.friendText[4039540]=true
pfDB["quests"]["data"][4039541]={["lvl"]=7,["start"]={["U"]={9102062}},["end"]={["U"]={9102062}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039541]=nil end
pfDB["quests"]["enUS"][4039541]={["D"]="This morning a marquis came to my lovely ruins, called me mad, and kicked over my tea. Marquis Pummeler. Out west, in what is left of my estate.$B$BI would deal with him myself, but I have an appointment with a wall.",["O"]="Slay Marquis Pummeler in Theotar's old estate.",["T"]="My Terrible Morning"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039541]=nil end
pfDB["quests"]["zhCN"][4039541]={["D"]="今天早上，一位侯爵闯进了我可爱的废墟，骂我疯了，还踢翻了我的茶。他叫侯爵痛击者，就在西边我那座庄园残存的废墟里。$B$B我本来想亲自教训他的，可惜我约了一堵墙见面。",["O"]="在西奥塔的旧庄园里击杀侯爵痛击者。",["T"]="我糟糕透顶的早晨"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039541]=nil end
pfCoA.imported[4039541]=true; pfCoA.friendText[4039541]=true
pfDB["quests"]["data"][4039542]={["lvl"]=7,["start"]={["U"]={9102061}},["end"]={["U"]={9102061}},["obj"]={["I"]={8700105,8700106}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039542]=nil end
pfDB["quests"]["enUS"][4039542]={["D"]="The duke's estate burned when the Master sent him here. He would never ask, so I will: planks for his roof and cloth for his dignity. The Scorched Bandits took the good cloth. Take it back.",["O"]="Collect 6 Scorched Planks and 6 Regal Cloth Scraps from the burned estate.",["T"]="Theotar's Mission"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039542]=nil end
pfDB["quests"]["zhCN"][4039542]={["D"]="主人把公爵发配到这里时，他的庄园被付之一炬。他自己绝不会开口求助，所以就由我来吧：找些木板给他修屋顶，找些布料替他保住体面。好布都被焦灼的强盗抢走了。把它们夺回来。",["O"]="在焚毁的庄园中收集6块焦黑的木板和6块华贵布片。",["T"]="西奥塔的使命"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039542]=nil end
pfCoA.imported[4039542]=true; pfCoA.friendText[4039542]=true
pfDB["quests"]["data"][4039543]={["lvl"]=8,["start"]={["U"]={9102062}},["end"]={["U"]={9102062}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039543]=nil end
pfDB["quests"]["enUS"][4039543]={["D"]="The Desiccation is where the Master throws souls he has drained. They burn in the light until only ash and hunger remain. Sire Ladinas leads them now, poor fool.$B$BPut them to rest. Somebody should.",["O"]="Slay 10 Blistering Ash Ghouls and Sire Ladinas in the Desiccation.",["T"]="Unbearable Light"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039543]=nil end
pfDB["quests"]["zhCN"][4039543]={["D"]="枯竭之地是主人丢弃被榨干灵魂的地方。他们在圣光中灼烧，直到只剩下灰烬与饥渴。如今统领他们的是拉迪纳斯勋爵，真是个可怜的蠢货。$B$B让他们安息吧。总得有人来做这件事。",["O"]="在枯竭之地击杀10只炽热的灰烬食尸鬼和拉迪纳斯勋爵。",["T"]="难以忍受的圣光"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039543]=nil end
pfCoA.imported[4039543]=true; pfCoA.friendText[4039543]=true
pfDB["quests"]["data"][4039544]={["lvl"]=8,["start"]={["U"]={9102062}},["end"]={["U"]={9102063}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039544]=nil end
pfDB["quests"]["enUS"][4039544]={["D"]="Sybille wandered west after Tubbins. She will follow anything that moves. Find her, and Tubbins will be wherever the teapot is.",["O"]="Find Lost Sybille in the western Desiccation, then speak with Tubbins.",["T"]="Lost in the Desiccation"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039544]=nil end
pfDB["quests"]["zhCN"][4039544]={["D"]="希比尔跟着塔宾斯一路往西晃悠去了。只要是会动的东西，她都会跟着走。找到她，而茶壶在哪里，塔宾斯就在哪里。",["O"]="在枯竭之地西部找到迷失的希比尔，然后与塔宾斯交谈。",["T"]="迷失在枯竭之地"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039544]=nil end
pfCoA.imported[4039544]=true; pfCoA.friendText[4039544]=true
pfDB["quests"]["data"][4039545]={["lvl"]=8,["start"]={["U"]={9102063}},["end"]={["U"]={9102063}},["obj"]={["I"]={8700107,8700108,8700109,8700110}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039545]=nil end
pfDB["quests"]["enUS"][4039545]={["D"]="The duke will not talk business without tea, and Tubbins is out of everything. Fragrant fronds, grave gravel, spicy scorchshrooms and one luminous lightroot. All around here. Tubbins would go, but Tubbins is guarding the pot.",["O"]="Collect 3 Forcefully Fragrant Fronds, 4 Grave Gravel, 2 Spicy Scorchshrooms and a Luminous Lightroot.",["T"]="Tubbins's Tea"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039545]=nil end
pfDB["quests"]["zhCN"][4039545]={["D"]="没茶喝的话公爵是不会谈正事的，可塔宾斯什么材料都用光了。浓郁芳香的蕨叶、墓地砂砾、辛辣焦菇，还有一根发光光根。这附近全都有。塔宾斯本来想自己去采的，可塔宾斯得看着茶壶。",["O"]="收集3份浓郁芳香的蕨叶、4份墓地砂砾、2个辛辣焦菇和1根发光光根。",["T"]="塔宾斯的茶"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039545]=nil end
pfCoA.imported[4039545]=true; pfCoA.friendText[4039545]=true
pfDB["quests"]["data"][4039546]={["lvl"]=8,["start"]={["U"]={9102064}},["end"]={["U"]={9102066}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039546]=nil end
pfDB["quests"]["enUS"][4039546]={["D"]="Tea, warrant, roof. Very well, I am convinced. Renathal had a sanctuary north of here, a place called Sinfall. I will take you. Walk with me, and if anything leaps out, do be a dear.",["O"]="Escort Theotar north to his sanctuary.",["T"]="An Uneventful Stroll"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039546]=nil end
pfDB["quests"]["zhCN"][4039546]={["D"]="茶有了，通行令有了，屋顶也有着落了。好吧，你说服我了。雷纳索尔在这北边有一处避难所，名叫堕罪堡。我带你去。陪我走一趟吧，要是半路有什么东西跳出来，就劳烦亲爱的你出手了。",["O"]="护送西奥塔向北前往他的避难所。",["T"]="平静的散步"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039546]=nil end
pfCoA.imported[4039546]=true; pfCoA.friendText[4039546]=true
pfDB["quests"]["data"][4039547]={["lvl"]=8,["start"]={["U"]={9102066}},["end"]={["U"]={9102068}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039547]=nil end
pfDB["quests"]["enUS"][4039547]={["D"]="The lift is broken, but the attendant's bats still carry guests up. Go up first. Breakfist keeps the gate. Tell him the duke sends his regards and his apologies, in that order.",["O"]="Fly up to Sinfall with the lift attendant's bat and speak with Breakfist.",["T"]="Into the Light"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039547]=nil end
pfDB["quests"]["zhCN"][4039547]={["D"]="升降梯坏了，不过侍从的蝙蝠依然能载客人上去。你先上去吧。碎拳守着大门。告诉他公爵向他致以问候与歉意——记得按这个顺序说。",["O"]="搭乘升降梯侍从的蝙蝠飞往堕罪堡，并与碎拳交谈。",["T"]="步入圣光"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039547]=nil end
pfCoA.imported[4039547]=true; pfCoA.friendText[4039547]=true
pfDB["quests"]["data"][4039548]={["lvl"]=8,["start"]={["U"]={9102068}},["end"]={["U"]={9102069}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039548]=nil end
pfDB["quests"]["enUS"][4039548]={["D"]="Stone monitors, set here to watch for Renathal's return. Grand Monitor Rorok leads them. Break them, and turn the scorching mirror away from the hall so we can live in it.",["O"]="Slay 8 Lurking Monitors and Grand Monitor Rorok, and redirect the Scorching Mirror, then meet Theotar.",["T"]="Securing Sinfall"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039548]=nil end
pfDB["quests"]["zhCN"][4039548]={["D"]="那些石头监视者被安插在这里，专门盯着雷纳索尔有没有回来。大监视者罗罗克就是它们的头目。砸碎它们，再把灼热之镜转向别处，好让我们能在这座大厅里安身。",["O"]="击杀8名潜伏的监视者和大监视者罗罗克，偏转灼热之镜，然后与西奥塔会合。",["T"]="收复堕罪堡"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039548]=nil end
pfCoA.imported[4039548]=true; pfCoA.friendText[4039548]=true
pfDB["quests"]["data"][4039549]={["lvl"]=8,["start"]={["U"]={9102069}},["end"]={["U"]={9102070}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039549]=nil end
pfDB["quests"]["enUS"][4039549]={["D"]="Vorpalia kept Renathal's mirrors. If anyone saw what happened to him, she did. She is in the eastern hall, talking to her reflection. Do not interrupt them.",["O"]="Speak with Vorpalia in Sinfall.",["T"]="In the Ruin of Rebellion"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039549]=nil end
pfDB["quests"]["zhCN"][4039549]={["D"]="雷纳索尔的魔镜一直由沃帕莉亚保管。如果有人目睹了他的遭遇，那一定是她。她就在东侧大厅里，正对着自己的倒影说话。别打断她们。",["O"]="在堕罪堡与沃帕莉亚交谈。",["T"]="叛乱的废墟之中"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039549]=nil end
pfCoA.imported[4039549]=true; pfCoA.friendText[4039549]=true
pfDB["quests"]["data"][4039550]={["lvl"]=9,["start"]={["U"]={9102070}},["end"]={["U"]={9102070}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039550]=nil end
pfDB["quests"]["enUS"][4039550]={["D"]="Before they took him, Renathal poured his will into four containers so the mirrors would remember. Open them. Each will show you a piece of that night.",["O"]="Open 4 Containers of Dark Will in Sinfall.",["T"]="Prince Renathal"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039550]=nil end
pfDB["quests"]["zhCN"][4039550]={["D"]="在他们带走他之前，雷纳索尔把自己的意志灌注进了四个容器里，好让魔镜铭记一切。打开它们。每一个都会向你展现那一夜的片段。",["O"]="在堕罪堡打开4个黑暗意志容器。",["T"]="雷纳索尔王子"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039550]=nil end
pfCoA.imported[4039550]=true; pfCoA.friendText[4039550]=true
pfDB["quests"]["data"][4039551]={["lvl"]=9,["start"]={["U"]={9102070}},["end"]={["U"]={9102072}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039551]=nil end
pfDB["quests"]["enUS"][4039551]={["D"]="The tall mirror by the attendant still answers to me. Step through it and you will stand in the Halls of Atonement. Find the prince. Tell him Sinfall has not forgotten him.",["O"]="Step through Vorpalia's mirror and find Prince Renathal in the Halls of Atonement.",["T"]="Cages For All Occasions"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039551]=nil end
pfDB["quests"]["zhCN"][4039551]={["D"]="侍从身旁那面高大的魔镜依然听命于我。跨进去，你就会置身于赎罪大厅之中。找到王子，告诉他堕罪堡没有忘记他。",["O"]="穿过沃帕莉亚的魔镜，在赎罪大厅找到雷纳索尔王子。",["T"]="形形色色的囚笼"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039551]=nil end
pfCoA.imported[4039551]=true; pfCoA.friendText[4039551]=true
pfDB["quests"]["data"][4039552]={["lvl"]=9,["start"]={["U"]={9102072}},["end"]={["U"]={9102072}},["obj"]={["I"]={8700111}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039552]=nil end
pfDB["quests"]["enUS"][4039552]={["D"]="The Chamberlain's wardens carry the key between them, so that none can betray him alone. Take it from them.",["O"]="Take Renathal's Cage Key from the Chamberlain's Wardens.",["T"]="A Royal Key"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039552]=nil end
pfDB["quests"]["zhCN"][4039552]={["D"]="宫务大臣的守卫们轮流保管着钥匙，免得有人独自背叛他。从他们手里把钥匙夺过来。",["O"]="从宫务大臣的守卫身上夺取雷纳索尔的囚笼钥匙。",["T"]="王室钥匙"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039552]=nil end
pfCoA.imported[4039552]=true; pfCoA.friendText[4039552]=true
pfDB["quests"]["data"][4039553]={["lvl"]=9,["start"]={["U"]={9102072}},["end"]={["U"]={9102072}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039553]=nil end
pfDB["quests"]["enUS"][4039553]={["D"]="The Chamberlain forged the Accuser's sins, and he forged mine. The seal on this cage draws on a sinstone he keeps at the far end of the halls.$B$BCut through his collectors, end him, and break the seal.",["O"]="Slay 6 Depraved Collectors and the Lord Chamberlain, and break the Sinstone Seal.",["T"]="The Halls of Atonement"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039553]=nil end
pfDB["quests"]["zhCN"][4039553]={["D"]="宫务大臣伪造了指控官的罪行，也伪造了我的罪行。这座囚笼上的封印汲取着他藏在大厅尽头的一块罪碑的力量。$B$B杀穿他的收集者，了结他，然后打破封印。",["O"]="击杀6名堕落的收集者和宫务大臣，并打破罪碑封印。",["T"]="赎罪大厅"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039553]=nil end
pfCoA.imported[4039553]=true; pfCoA.friendText[4039553]=true
pfDB["quests"]["data"][4039554]={["lvl"]=9,["start"]={["U"]={9102072}},["end"]={["U"]={9102010}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039554]=nil end
pfDB["quests"]["enUS"][4039554]={["D"]="Sinfall will be our refuge. Step back through the Mirror Shard and light the vigil candles in the great hall. Every exile who sees them burn will know the prince has returned. I will be right behind you.",["O"]="Return to Sinfall through the Mirror Shard and light 3 Sinfall Vigil Candles, then speak with Prince Renathal.",["T"]="Refuge of Revendreth"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039554]=nil end
pfDB["quests"]["zhCN"][4039554]={["D"]="堕罪堡将成为我们的避难所。穿过魔镜碎片回去，点亮大厅里的守夜蜡烛。每一个看到烛火燃起的流亡者都会知道，王子归来了。我紧随你之后就到。",["O"]="通过魔镜碎片返回堕罪堡，点燃3支堕罪堡守夜蜡烛，然后与雷纳索尔王子交谈。",["T"]="雷文德斯的避难所"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039554]=nil end
pfCoA.imported[4039554]=true; pfCoA.friendText[4039554]=true
pfDB["quests"]["data"][4039555]={["lvl"]=9,["start"]={["U"]={9102010}},["end"]={["U"]={9102010}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039555]=nil end
pfDB["quests"]["enUS"][4039555]={["D"]="Sinfall's mirrors once let us see into every corner of Revendreth. Realign them, and we will see what my father is hiding.",["O"]="Align 6 Sinfall Mirrors.",["T"]="Blinded By The Light"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039555]=nil end
pfDB["quests"]["zhCN"][4039555]={["D"]="堕罪堡的魔镜曾让我们得以洞察雷文德斯的每一个角落。重新校准它们，我们就能看清我父亲究竟在隐瞒什么。",["O"]="校准6面堕罪堡魔镜。",["T"]="圣光蔽目"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039555]=nil end
pfCoA.imported[4039555]=true; pfCoA.friendText[4039555]=true
pfDB["quests"]["data"][4039556]={["lvl"]=10,["start"]={["U"]={9102010}},["end"]={["U"]={9102010}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039556]=nil end
pfDB["quests"]["enUS"][4039556]={["D"]="Go through the mirror to the Menagerie. My projection will meet you there. Fight past the Beastwardens and find my father's tithe ledger. If it says what I fear, we will know there is nothing left here to save.",["O"]="Travel to the Menagerie of the Master, meet the Projection of Prince Renathal, slay 6 Menagerie Beastwardens and read the Master's Tithe Ledger, then return to Prince Renathal.",["T"]="The Master of Lies"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039556]=nil end
pfDB["quests"]["zhCN"][4039556]={["D"]="穿过魔镜前往兽栏。我的投影会在那里与你会合。杀出兽栏看守者的阻拦，找到我父亲的什一税账簿。如果上面记的真如我所担心的那样，我们就该明白，这里已经没有什么值得挽救的了。",["O"]="前往主人的兽栏，与雷纳索尔王子的投影会合，击杀6名兽栏看守者并查阅主人的什一税账簿，然后返回向雷纳索尔王子复命。",["T"]="谎言之主"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039556]=nil end
pfCoA.imported[4039556]=true; pfCoA.friendText[4039556]=true
pfDB["quests"]["data"][4039557]={["lvl"]=10,["start"]={["U"]={9102010}},["end"]={["U"]={9102010}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039557]=nil end
pfDB["quests"]["enUS"][4039557]={["D"]="We cannot take Castle Nathria. Not now. Every soul who stays here will be drained for my father's bargain. So we leave.$B$BStand with me while I tell Sinfall. Then hear the envoys I hid from my father, one for the Horde and one for the Alliance. The veil to Azeroth has torn, and the living came looking for allies against the Lich King. They are offering us a home.",["O"]="Hear Renathal's address, then hear the Horde Emissary and the Alliance Emissary in Sinfall.",["T"]="The End of the Beginning"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039557]=nil end
pfDB["quests"]["zhCN"][4039557]={["D"]="我们攻不下纳斯利亚堡。至少现在不行。留在这里的每一个灵魂，最终都会为了我父亲的那笔交易而被榨干。所以我们必须离开。$B$B留在我身边，听我向堕罪堡宣告这个决定。之后去见见我瞒着父亲藏起来的两位使节——一位代表部落，一位代表联盟。通往艾泽拉斯的帷幕已经撕裂，生者前来寻找对抗巫妖王的盟友。他们愿意为我们提供一个家园。",["O"]="聆听雷纳索尔的演讲，然后在堕罪堡分别听取部落大使和联盟大使的陈词。",["T"]="序幕的终章"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039557]=nil end
pfCoA.imported[4039557]=true; pfCoA.friendText[4039557]=true
pfDB["quests"]["data"][4039558]={["lvl"]=10,["start"]={["U"]={9102068}},["end"]={["U"]={9102068}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039558]=nil end
pfDB["quests"]["enUS"][4039558]={["D"]="They came up the lift road the moment the prince started talking. Nathrian raiders, and a castellan to lead them. The Master does not let his exiles leave quietly.$B$BGet to the gate and hold it. Cut them down, and put their castellan in the dirt.",["O"]="Slay 6 Nathrian Raiders and Castellan Gorvane outside the Sinfall gate.",["T"]="The Looming Dark"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039558]=nil end
pfDB["quests"]["zhCN"][4039558]={["D"]="王子刚一开口，他们就顺着升降梯大路杀上来了。是纳斯利亚掠袭者，还有一名城主领队。主人绝不会放任他的流亡者安然离开。$B$B赶去大门守住防线。把他们全砍倒，把那名城主打趴在地。",["O"]="在堕罪堡大门外击杀6名纳斯利亚掠袭者和城主戈尔万。",["T"]="逼近的黑暗"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039558]=nil end
pfCoA.imported[4039558]=true; pfCoA.friendText[4039558]=true
pfDB["quests"]["data"][4039559]={["lvl"]=10,["start"]={["U"]={9102069}},["end"]={["U"]={9102010}}}; if pfDB["quests"]["data-tbc"] then pfDB["quests"]["data-tbc"][4039559]=nil end
pfDB["quests"]["enUS"][4039559]={["D"]="The others are packing, fledgling. Well, the Accuser is packing; I am supervising. Every exile must choose a banner before we cross: the Horde or the Alliance.$B$BGo to Renathal when you are ready. Choose with your heart. And if your heart says the side with better tea, all the better.",["O"]="Speak with Prince Renathal and choose your banner.",["T"]="Choosing Your Banner"}; if pfDB["quests"]["enUS-tbc"] then pfDB["quests"]["enUS-tbc"][4039559]=nil end
pfDB["quests"]["zhCN"][4039559]={["D"]="其他人都在收拾行装了，小家伙。好吧，是指控官在收拾，而我在一旁监工。每位流亡者在启程前都必须选择一面旗帜：部落，或是联盟。$B$B准备好了就去找雷纳索尔吧。顺从你的本心去选。要是你的本心恰好指向茶更好喝的那一边，那就再好不过了。",["O"]="与雷纳索尔王子交谈并选择你的旗帜。",["T"]="选择你的旗帜"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][4039559]=nil end
pfCoA.imported[4039559]=true; pfCoA.friendText[4039559]=true
