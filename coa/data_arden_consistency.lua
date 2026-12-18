-- CoA/ArdenWoW quest text consistency patch (148 quests + 8 [KC] unit label cleanups)
-- Aligns quest T/O/D with authoritative pfDB units/objects/items zhCN names displayed in objective tracker.
pfCoA = pfCoA or {}
pfCoA.imported = pfCoA.imported or {}
pfCoA.friendText = pfCoA.friendText or {}

-- Strip raw [KC] developer prefix from 8 kill-credit unit labels
pfDB["units"]["zhCN"][164507]="贝尔德雷德的药水"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164507]=nil end
pfDB["units"]["zhCN"][164513]="埃尔德梅恩洞穴"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164513]=nil end
pfDB["units"]["zhCN"][164515]="斯凯德恩村"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164515]=nil end
pfDB["units"]["zhCN"][164516]="加尔达恩村"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164516]=nil end
pfDB["units"]["zhCN"][164521]="阿拉瑟尔的营地"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164521]=nil end
pfDB["units"]["zhCN"][164526]="摧毁瞭望塔"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164526]=nil end
pfDB["units"]["zhCN"][164533]="贝奥恩主教"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164533]=nil end
pfDB["units"]["zhCN"][164534]="卡泽米尔族长"; if pfDB["units"]["zhCN-tbc"] then pfDB["units"]["zhCN-tbc"][164534]=nil end

-- 148 aligned CoA quests (Callboard 18xxx, class books, Arden/CoA questlines)
pfDB["quests"]["zhCN"][17000]={["D"]="该死的迪菲亚盗贼来了，把马科伦家的补给洗劫一空！我们对他们做了什么？当然，除了在他们决定背叛我们之前喂饱了他们。我不能容忍！$B$B你可以在离这里不远的东面找到他们的营地，就在加洛德登陆点。让他们见鬼去吧，然后把马科伦家的补给带回来，我会给你适当的报酬。",["O"]="将马科伦家的补给交还给马科伦老爹。",["T"]="被偷的补给品"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][17000]=nil end
pfCoA.imported[17000]=true; pfCoA.friendText[17000]=true
pfDB["quests"]["zhCN"][17001]={["D"]="将4份嵌宝蛛丝交还给萨瑞恩·博丁。",["O"]="将4份嵌宝蛛丝交还给萨瑞恩·博丁。",["T"]="奢侈的订单"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][17001]=nil end
pfCoA.imported[17001]=true; pfCoA.friendText[17001]=true
pfDB["quests"]["zhCN"][17002]={["D"]="你好，旅人。我的主人命我寻找一位合适的帮手，去完成我们这些仆人无法完成的任务。$B$B你看起来是个能干的$R。你能前往石碑湖，从流浪巫师那里为主人找回10颗耗尽法力宝石吗？主人对愿意效劳之人向来慷慨大方。",["O"]="找回10颗耗尽法力宝石并返回阿祖拉之塔。",["T"]="主人的命令"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][17002]=nil end
pfCoA.imported[17002]=true; pfCoA.friendText[17002]=true
pfDB["quests"]["zhCN"][17004]={["D"]="鱼人的侵扰已经够糟了，现在边境上还有豺狼人在四处作乱，真是祸不单行！$B$B为了王国与艾尔文的人民，在他们酿成大患之前解决这个威胁。从豺狼人步兵那里给我带回6把豺狼人剑，再从他们的溃兵那里带回10把豺狼人斧。$B$B你可以在石碑湖的北面和西北面找到他们的营地。只要你办妥这件事，暴风城军队一定会给你丰厚的奖赏。",["O"]="取回6把豺狼人剑和10把豺狼人斧，回到艾尔文森林东桥的卫兵托马斯处。",["T"]="解除豺狼人的武装"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][17004]=nil end
pfCoA.imported[17004]=true; pfCoA.friendText[17004]=true
pfDB["quests"]["zhCN"][17006]={["D"]="英雄，我有麻烦了。我们的斥候报告说，一箱运往湖畔镇的补给箱被迪菲亚强盗截获了。我需要你去把补给箱夺回来，顺便给这帮迪菲亚强盗一点颜色看看。$B$B我认为他们还没来得及把东西转移到藏身处。有一小队迪菲亚强盗似乎正在这儿东面看守补给箱。$B$B我很遗憾抽不出人手，但如果你能消灭8名迪菲亚强盗并带着补给箱回到我这里，我会确保你得到应有的报酬。",["O"]="消灭8名迪菲亚强盗，将补给箱交还给山巅之塔的卫兵雅各布。",["T"]="国王的正义"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][17006]=nil end
pfCoA.imported[17006]=true; pfCoA.friendText[17006]=true
pfDB["quests"]["zhCN"][17007]={["D"]="等一下，英雄，听我说。我本不想再麻烦你，但我现在实在抽不出人手。你能否帮忙把这个补给箱送到湖畔镇？$B$B我想所罗门镇长一定会非常感激你为他的人民所做的一切，他也一定会给你丰厚的回报。",["O"]="将补给箱交给湖畔镇的所罗门镇长。",["T"]="送往湖畔镇"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][17007]=nil end
pfCoA.imported[17007]=true; pfCoA.friendText[17007]=true
pfDB["quests"]["zhCN"][18017]={["D"]="费伍德森林曾是一片生机勃勃的林地，如今却被恶魔的腐化所玷污。死木部族在这种邪恶的影响下肆意破坏，令森林的堕落愈演愈烈。死木萨满祭司、死木复仇者和警惕的死木守卫正是这场混乱的幕后推手。英雄，我们需要你的刀剑与决心来遏制这股黑暗势力，为费伍德森林重燃希望。",["O"]="在费伍德森林消灭6名死木萨满祭司、6名死木复仇者和4名死木守卫。",["T"]="清剿魔爪熊怪"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][18017]=nil end
pfCoA.imported[18017]=true; pfCoA.friendText[18017]=true
pfDB["quests"]["zhCN"][18018]={["D"]="费伍德郁郁葱葱的森林正受到威胁。铁木践踏者曾经是林地的守护者，现在却在践踏这片林地的生机，而剧毒之水则毒害着该地区的命脉。英雄，大地在呼救。勇敢地面对这些威胁，守护费伍德的自然风光吧。",["O"]="击杀6只铁木践踏者和6只剧毒之水。",["T"]="木材与枯萎"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][18018]=nil end
pfCoA.imported[18018]=true; pfCoA.friendText[18018]=true
pfDB["quests"]["zhCN"][18030]={["D"]="这片区域的本土生物发生了可怕的变异，化作了狰狞可怖的怪物。狂怒的瘟疫犬怀着永不满足的饥渴在大地上徘徊；腐肉吞噬者四处游荡，散播腐朽；而巨型瘟疫蝙蝠则遮蔽天空，从空中带来恐惧。这些害兽令原本就肆虐的瘟疫雪上加霜，构成了迫在眉睫的威胁。英雄，消灭这些生物、遏制瘟疫蔓延的重任就落在你肩上了。",["O"]="消灭4只狂怒的瘟疫犬、6只腐肉吞噬者和6只巨型瘟疫蝙蝠。",["T"]="瘟疫掠食害兽"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][18030]=nil end
pfCoA.imported[18030]=true; pfCoA.friendText[18030]=true
pfDB["quests"]["zhCN"][18034]={["D"]="血色十字军曾是备受尊敬的圣骑士与牧师，如今却迷失了方向，怀揣着威胁其宣称要保护之地的狂热理念。在他们的队伍中，血色典狱官、血色巫术师与血色宣教士掌握着举足轻重的权力与影响力，不断推动着他们狂热的事业。英雄，对抗这些关键人物、遏制血色十字军力量的重任落在你肩上。深入他们的领地，直面他们的力量与魔法，保护那些受其威胁的无辜者。",["O"]="消灭6名血色典狱官、6名血色巫术师和6名血色宣教士。",["T"]="清扫血色：魔法与力量"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][18034]=nil end
pfCoA.imported[18034]=true; pfCoA.friendText[18034]=true
pfDB["quests"]["zhCN"][18036]={["D"]="血色十字军的力量不仅在于他们的人数，更在于他们精锐的实力。血色禁卫队是他们事业的强大守护者；血色助理牧师是充满狂热的精神导师；还有血色大法师，狂热的奥术大师。这些人物正是他们教团的中流砥柱。英雄，为了在这片动荡的土地上重塑和平，必须直面这些精锐，消除他们的威胁。深入他们领地的核心，打破他们统治的枷锁。",["O"]="击败6名血色禁卫队、6名血色助理牧师和6名血色大法师。",["T"]="击溃血色精锐"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][18036]=nil end
pfCoA.imported[18036]=true; pfCoA.friendText[18036]=true
pfDB["quests"]["zhCN"][18044]={["D"]="奎尔林斯小屋位于东瘟疫之地的北部，曾经是精灵文明的灯塔。这里的居民主要是护林者、游侠和巡路者，他们原本和谐地生活着，守护着精灵领地的边界。然而最近，一种诡异的敌意在他们心中滋生，他们对外来者的攻击威胁着我们在瘟疫之地建立的脆弱和平。英雄，前往奎尔林斯小屋，平息这些精灵的暴行，好让我们查明他们性情大变的根源。",["O"]="前往奎尔林斯小屋，击杀8名护林者、8名游侠和4名巡路者。",["T"]="奎尔林斯的动荡"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][18044]=nil end
pfCoA.imported[18044]=true; pfCoA.friendText[18044]=true
pfDB["quests"]["zhCN"][18045]={["D"]="东瘟疫之地遍布着无数威胁，其中最令人不安的便是从各地墓穴和陵墓中爬出的邪恶生物。地穴恶魔、地穴巡逻者和地穴恐魔据信是由那些不幸沦为天灾军团牺牲品的冒险者与村民残骸所化。这些怪物如今在这片土地上徘徊，散播恐惧与黑暗。英雄，是时候直面这些亡灵威胁，终结它们的恐怖统治了。",["O"]="穿越东瘟疫之地，击杀6只地穴恶魔、6只地穴巡逻者和4只地穴恐魔。",["T"]="消灭墓穴爬行者"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][18045]=nil end
pfCoA.imported[18045]=true; pfCoA.friendText[18045]=true
pfDB["quests"]["zhCN"][18046]={["D"]="瘟疫之地曾经郁郁葱葱，如今却沦为了噩梦与哀伤的焦土。在这片被诅咒的土地上游荡着无数可憎的怪物，其中包括黑暗巫术造就的缝合憎恶、贪婪凶残的吃人的食尸鬼，以及挥舞扭曲魔法的受诅咒之魂——诅咒法师。它们对生者无休止的饥渴正威胁着我们苦心建立的少数避难所。英雄，我们必须确保这些避风港的安全。深入瘟疫之地腹地，终结这些受诅咒生物的饥渴吧。",["O"]="在东瘟疫之地搜寻并击杀6只缝合憎恶、6只吃人的食尸鬼和4名诅咒法师。",["T"]="被诅咒者的饥渴"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][18046]=nil end
pfCoA.imported[18046]=true; pfCoA.friendText[18046]=true
pfDB["quests"]["zhCN"][18054]={["D"]="西瘟疫之地已成为那些在战争中逝去的不安灵魂的滋生地。亡鬼幻象、哀嚎的死者与饥饿的鬼魂在这片土地上徘徊，他们凄厉的哀嚎诉说着生前的苦难与死后承受的折磨。英雄，这些灵魂理应获得安宁，但只要仍被瘟疫之地的黑暗魔法束缚，他们就会继续散播痛苦与绝望。请出发终结这些受折磨的灵魂，给予他们久违的解脱。",["O"]="在西瘟疫之地击杀6只哀嚎的死者、6只饥饿的鬼魂和6只亡鬼幻象。",["T"]="绝望的回响"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][18054]=nil end
pfCoA.imported[18054]=true; pfCoA.friendText[18054]=true
pfDB["quests"]["zhCN"][18055]={["D"]="西瘟疫之地被巫妖王的邪恶力量所污染，沦为了噩梦般亡灵的巢穴，它们在每一个角落徘徊。腐烂的死尸、坏死的僵尸和恐惧骸骨都是曾经生活在这片土地上的士兵与居民化成的亡灵。这些可怜的灵魂如今变成了怪物，在无尽的折磨中游荡，对任何路过的生灵都构成了迫在眉睫的威胁。英雄，你的职责很明确：深入这片受诅咒之地的腹地，消灭这些生物。这是恢复和平、保障踏足此地者安全的唯一途径。",["O"]="在西瘟疫之地击杀6只腐烂的死尸、6只坏死的僵尸和6只恐惧骸骨。",["T"]="不死的威胁"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][18055]=nil end
pfCoA.imported[18055]=true; pfCoA.friendText[18055]=true
pfDB["quests"]["zhCN"][18056]={["D"]="哭泣洞穴曾经是一处静谧秀丽的沉思之地，如今却散发着绝望与腐朽的气息。这一切都源于这里滋生的软泥怪和淤泥怪，它们正是西瘟疫之地残留瘟疫的产物。其中，吞噬淤泥怪、腐烂的巨兽和可憎的软泥怪最为强大，它们所到之处腐化蔓延，危及我们苦心维系的脆弱平衡。英雄，你的任务是深入洞穴，清除这些令人作呕的怪物。净化这座洞穴，让自然的治愈之力重新焕发生机。",["O"]="在西瘟疫之地的哭泣洞穴击杀6只吞噬淤泥怪、6只腐烂的巨兽和6只可憎的软泥怪。",["T"]="黏液上身，整装待战"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][18056]=nil end
pfCoA.imported[18056]=true; pfCoA.friendText[18056]=true
pfDB["quests"]["zhCN"][18089]={["D"]="英雄，在艾萨拉蔚蓝海域深处，强大的亚考罗克的信徒们正在集结。这些被称为亚考兰的信徒曾一度沉寂，但近期奥术地脉的扰动重新唤醒了他们对这位远古海巨人的忠诚。他们日益壮大的势力对艾萨拉的力量平衡构成了严重威胁。我们需要你的力量与技艺去直面并平息这些狂热信徒，阻止他们彻底执行主人的意志。",["O"]="在艾萨拉的水下区域击杀6只亚考兰响钳龙虾人、6只亚考兰泥浆鱼人和6名亚考兰智者。",["T"]="亚考罗克的信徒"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][18089]=nil end
pfCoA.imported[18089]=true; pfCoA.friendText[18089]=true
pfDB["quests"]["zhCN"][18090]={["D"]="英雄，艾萨拉的森林正回荡着邪恶的低语。背信弃义的雷加斯萨特数量与气焰与日俱增。这些以黑暗仪式和效忠燃烧军团闻名的恶魔爪牙，其现身或许预示着更大的灾祸。我们绝不能任其势力蔓延。请你驱散这些暗影，还艾萨拉丛林以安宁。",["O"]="在艾萨拉的森林区域击杀6名雷加斯萨特、6名雷加斯唤魔者和6名雷加斯潜行者。",["T"]="雷加斯之影"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][18090]=nil end
pfCoA.imported[18090]=true; pfCoA.friendText[18090]=true
pfDB["quests"]["zhCN"][18091]={["D"]="英雄，艾萨拉迎来了新的威胁。血精灵勘测员与血精灵搜寻者正试图从这片土地汲取奥术能量并盗取古代遗物。他们对艾萨拉珍宝的染指不仅破坏了平衡，更可能唤醒沉睡的危险。我们绝不能坐视他们掠夺这片土地的魔法精华。请出击阻止他们的行动，守护艾萨拉的奥术圣域。",["O"]="在艾萨拉击杀6名血精灵勘测员和6名血精灵搜寻者。",["T"]="精灵的入侵"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][18091]=nil end
pfCoA.imported[18091]=true; pfCoA.friendText[18091]=true
pfDB["quests"]["zhCN"][18104]={["D"]="英雄，希利苏斯变幻莫测的沙海之下，潜藏着佐拉虫巢异种虫的庞大网络。佐拉掠夺者、佐拉巨蜂与佐拉雌蝎正成群涌出，它们激进的扩张威胁着整个地区。其虫群意志的真实意图尚不明朗，但带来的危机已然显现。深入它们的领地，直面这些异种虫，阻止它们席卷荒漠的步伐。",["O"]="在希利苏斯击杀4只佐拉掠夺者、8只佐拉巨蜂和6只佐拉雌蝎。",["T"]="瓦解虫巢"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][18104]=nil end
pfCoA.imported[18104]=true; pfCoA.friendText[18104]=true
pfDB["quests"]["zhCN"][18106]={["D"]="英雄，希利苏斯虽被多数人视为荒芜之地，实则孕育着适应严酷环境的生命。但如今石行蜘蛛、掘泥摧毁者和石鞭巨钳蝎等生物变得愈发凶暴，它们破坏生态平衡，猎食弱小生灵。此事不容坐视。请深入这片焦灼荒漠，遏制这些沙漠掠食者的威胁。",["O"]="在希利苏斯的干旱平原击杀5只石行蜘蛛、5只掘泥摧毁者和5只石鞭巨钳蝎。",["T"]="沙漠掠食者"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][18106]=nil end
pfCoA.imported[18106]=true; pfCoA.friendText[18106]=true
pfDB["quests"]["zhCN"][18109]={["D"]="英雄，雷戈虫巢的异种虫变得越来越咄咄逼人，它们的扩张威胁着希利苏斯的平衡。其中，雷戈喷火者、雷戈主宰和雷戈制奴者尤其麻烦，它们领导并协调着巢穴的行动。我们必须打击这些关键目标，阻止异种虫的扩张，维护沙漠脆弱的平衡。",["O"]="在希利苏斯击杀6只雷戈喷火者、6只雷戈主宰和4只雷戈制奴者。",["T"]="平息王者虫巢"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][18109]=nil end
pfCoA.imported[18109]=true; pfCoA.friendText[18109]=true
pfDB["quests"]["zhCN"][18111]={["D"]="在希利苏斯的深处，一股不可名状的邪恶侵蚀了这片土地的守护者。曾经的自然守护者如今沦为了被折磨的哨兵和被折磨的德鲁伊，在痛苦中游荡。英雄，虽然这是个令人心碎的任务，但我们必须让他们从这扭曲的存在中解脱。让他们安息吧，或许这片土地才能重获平静。",["O"]="击杀6名被折磨的哨兵和6名被折磨的德鲁伊。",["T"]="从苦痛中解脱"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][18111]=nil end
pfCoA.imported[18111]=true; pfCoA.friendText[18111]=true
pfDB["quests"]["zhCN"][24461]={["D"]="我们不能让奎尔德拉就这样只是一堆耻辱的碎片。带上这把剑的残片和你发现的剑柄，到冰冠堡垒的萨隆矿坑去。$B$B巫妖王强迫许多奴隶在那里采掘熔炼萨隆邪铁矿石。我们要用萨隆邪铁重铸奎尔德拉。$B$B你必须取得注能的萨隆邪铁锭和熔炉之主的巨锤，然后用它们在熔炉之主的铁砧上锻造出重铸的奎尔德拉。",["O"]="取得5块注能的萨隆邪铁锭和熔炉之主的巨锤，用它们锻造出重铸的奎尔德拉。",["T"]="利剑的重铸"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][24461]=nil end
pfCoA.imported[24461]=true; pfCoA.friendText[24461]=true
pfDB["quests"]["zhCN"][24498]={["D"]="他们俘虏我们的士兵，强迫他们在那片矿场中劳作！英雄，消灭那些看管俘虏的敌人，救出我们的战士。当我们与天灾领主泰兰努斯作战时，我们还需要这些战士的力量。",["O"]="解救15名联盟奴隶，消灭熔炉之主加弗斯特。",["T"]="通向堡垒之路"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][24498]=nil end
pfCoA.imported[24498]=true; pfCoA.friendText[24498]=true
pfDB["quests"]["zhCN"][24507]={["D"]="他们俘虏我们的士兵，强迫他们在那片矿场中劳作！英雄，消灭那些看管俘虏的敌人，救出我们的战士。当我们与天灾领主泰兰努斯作战时，我们还需要这些战士的力量。",["O"]="解救15名部落奴隶，消灭熔炉之主加弗斯特。",["T"]="通向堡垒之路"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][24507]=nil end
pfCoA.imported[24507]=true; pfCoA.friendText[24507]=true
pfDB["quests"]["zhCN"][24557]={["D"]="我在达拉然下水道的一个线人发现一名银色盟约密探正在咒语和乌鸦旅店收集情报。银色盟约通常不会出现在那些下水道里。他们在那里一定有着某种不可告人的计划。$B$B到达拉然下水道去，找到那名银色盟约密探，把他处理掉，然后在他身上寻找一切有用的情报。也许我们能从他身上知道那部龙眠宝典的所在位置。我们绝不能让银色盟约的人把它带回到冰冠冰川去。",["O"]="取得银色盟约军令。",["T"]="银色盟约的计谋"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][24557]=nil end
pfCoA.imported[24557]=true; pfCoA.friendText[24557]=true
pfDB["quests"]["zhCN"][24581]={["D"]="瘟疫使者诺斯是一个懦夫和叛徒！他所犯下的罪行仅次于巫妖王！$B$B赶快到纳克萨玛斯去。他就在瘟疫区，躲在他的亡灵爪牙后面。$B$B一定要消灭他！这是六人议会做出的决定！",["O"]="消灭瘟疫使者诺斯。$B$B这一任务可以在任何难度和规模的团队副本中完成。",["T"]="消灭瘟疫使者诺斯！"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][24581]=nil end
pfCoA.imported[24581]=true; pfCoA.friendText[24581]=true
pfDB["quests"]["zhCN"][25229]={["D"]="我们的工程师正在为进攻诺莫瑞根而日夜不停地装配我们的战争机械，但我们现在极端缺乏驾驶员！$B$B我们的工程师开发出一种名叫激励仪的设备。它能够吸引侏儒们的注意力，并让他们有勇气响应我们的征兵号令。$B$B用它鼓舞起几名侏儒平民的勇气，然后带领他们去见铁炉堡南边，钢架补给站的崔德·火钻队长。$B$B一定要小心。这个设备还有些不太成熟。",["O"]="使用激励仪，在侏儒区征募侏儒平民，并率领他们返回钢架补给站，去见崔德·火钻队长。",["T"]="好侏儒寥寥"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][25229]=nil end
pfCoA.imported[25229]=true; pfCoA.friendText[25229]=true
pfDB["quests"]["zhCN"][26993]={["D"]="看看这片土地都成什么样了！该死的迪菲亚兄弟会，他们和地精一起制造了这些机械怪物，还把它们放到田里来！我们农民可不想这样。如果这些傀儡还在，我怎么养活我的家人和可怜的老布兰契？$B$B你能帮忙除掉附近的生锈的麦田傀儡吗？就在这附近，还有西边，我的南瓜田那边。请帮帮我们！暴风城已经放弃我们了。",["O"]="击杀10个生锈的麦田傀儡，然后返回詹森农场的农夫法布隆那里。",["T"]="清理荒野"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][26993]=nil end
pfCoA.imported[26993]=true; pfCoA.friendText[26993]=true
pfDB["quests"]["zhCN"][26995]={["D"]="很高兴看到有人来这儿帮忙。这些麦田傀儡吓跑了我们的居民，如果我们不尽快解决这个问题，恐怕西部荒野会被迪菲亚兄弟会占领。总之，去干掉一些麦田傀儡吧！这个农场里就有一些，或者去西边的莫尔森农场也能找到。",["O"]="击杀10个麦田傀儡，然后返回萨丁农场的农夫萨丁那里。",["T"]="清理荒野"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][26995]=nil end
pfCoA.imported[26995]=true; pfCoA.friendText[26995]=true
pfDB["quests"]["zhCN"][26996]={["D"]="你之前干掉的那些傀儡并不是唯一在破坏我们土地的家伙！我的一个农夫说他在黄金海岸采石场附近的阿历克斯顿农场那边看到了更多看守傀儡。如果你不介意再去消灭一批看守傀儡，我们将不胜感激。",["O"]="击杀10个看守傀儡，然后返回萨丁农场的农夫萨丁那里。",["T"]="清理荒野"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][26996]=nil end
pfCoA.imported[26996]=true; pfCoA.friendText[26996]=true
pfDB["quests"]["zhCN"][26997]={["D"]="我们的大部分农场都已经收复了，但还有一个农场需要夺回来。从这里往南，穿过哨兵岭，你会找到“死亡之田”，那里游荡着最强大的收割傀儡，它们把土地都烧焦了。我试着带几个工人过去，但那些收割傀儡把我们赶走了！我希望你能胜任这个任务，$N，这些收割傀儡可不是闹着玩的！",["O"]="击杀10个收割傀儡，然后返回萨丁农场的农夫萨丁那里。",["T"]="清理荒野"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][26997]=nil end
pfCoA.imported[26997]=true; pfCoA.friendText[26997]=true
pfDB["quests"]["zhCN"][49977]={["D"]="一项崇高的使命在等待着你，$n。这份守护者的誓约铭刻在我所见过的最精良的钢铁之上，几乎散发着荣誉与职责的光芒。文字述说着守护、牺牲，以及在绝境中屹立不倒。鲜有人拥有承担如此重担的勇气。你拥有那样的勇气吗？",["O"]="阅读守护者的誓约，然后去北郡山谷寻找古斯。",["T"]="守护者的誓约"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][49977]=nil end
pfCoA.imported[49977]=true; pfCoA.friendText[49977]=true
pfDB["quests"]["zhCN"][49978]={["D"]="圣光本身似乎也祝福了这份文书，$n。当我握着它时，我感到一股暖意流过胸膛，一种神圣的使命感充满了我的心田。这份圣殿骑士的誓言要求对圣光的意志绝对奉献，以及在面对黑暗时坚定不移的信仰。这样的奉献绝非儿戏。",["O"]="阅读圣殿骑士的誓言，然后去北郡山谷寻找威廉修士。",["T"]="圣殿骑士的誓言"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][49978]=nil end
pfCoA.imported[49978]=true; pfCoA.friendText[49978]=true
pfDB["quests"]["zhCN"][49981]={["D"]="真是奇怪，$n。我敢发誓，刚才这份时光手稿还不在这里，可现在它就在这儿。文字在我眼前闪烁着、变幻着，仿佛同时存在于多个时刻。这种时间魔法超出了我的理解，但也许你有能力领悟其中的奥秘。",["O"]="阅读时光手稿，前往北郡山谷寻找索莉多米。",["T"]="时光手稿"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][49981]=nil end
pfCoA.imported[49981]=true; pfCoA.friendText[49981]=true
pfDB["quests"]["zhCN"][49982]={["D"]="老实跟你说吧，$n——这本通灵术日志让我浑身发冷，字面意义上的发冷。每次我靠近它，周围的温度都会下降，而且我总能听到一些隐约而听不真切的低语。它的封面似乎是……用骨头做的。这里面记载着大多数人都视为禁忌的死亡魔法知识。你确定要走上这条黑暗之路吗？",["O"]="阅读通灵术日志，前往北郡山谷寻找无赖哈尔伯特。",["T"]="通灵术日志"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][49982]=nil end
pfCoA.imported[49982]=true; pfCoA.friendText[49982]=true
pfDB["quests"]["zhCN"][49984]={["D"]="欢迎回来，$n！在你走之前，有个卫兵把这本禁忌论著留了下来，让我转交给你。我还没来得及自己看一眼呢。$B$B看在圣光的份上……我几乎没法直视这东西。上面的符号似乎在扭动、变幻，我总能听到……低语声。一些我听不懂、却让我充满恐惧的声音在说着什么。$B$B这么疯狂的东西，只可能来自疯子帕塔尔，也只有真正的疯子……或者真正的勇士……才敢去研究它。$B$B去找疯子帕塔尔谈谈吧，他能给你更多的答案。",["O"]="阅读禁忌论著，前往北郡山谷寻找疯子帕塔尔。",["T"]="禁忌论著"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][49984]=nil end
pfCoA.imported[49984]=true; pfCoA.friendText[49984]=true
pfDB["quests"]["zhCN"][49986]={["D"]="多么美丽的景象啊，$n。这本太阳经文散发着黎明般温暖的光芒，阅读它让我心中充满了希望和新的活力。金色的文字讲述了如何利用太阳能量进行治疗，以及如何引导太阳赋予生命的力量。如此光辉的魔法，只会为世界带来祝福与新生。",["O"]="阅读太阳经文，前往北郡山谷寻找随军牧师奈索妮。",["T"]="太阳经文"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][49986]=nil end
pfCoA.imported[49986]=true; pfCoA.friendText[49986]=true
pfDB["quests"]["zhCN"][49988]={["D"]="古老的能量在这块符文铭刻石板上流淌，$n。刻在其表面的符文散发着内在的光芒，我能感受到每一个符号都承载着千年的重量。这是我们种族所知的最古老的魔法形式——将力量永久束缚于实体形态的艺术。当这个世界还年轻时，这些知识就已经古老了。",["O"]="阅读符文铭刻，前往北郡山谷寻找旺达·贝勒津。",["T"]="符文铭刻"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][49988]=nil end
pfCoA.imported[49988]=true; pfCoA.friendText[49988]=true
pfDB["quests"]["zhCN"][51001]={["D"]="这份守护者的誓约回荡着山石般的力量，$n。你在面对那些座狼时展现了勇气——现在，这些文字诉说着要像山峰一样屹立不倒，在任何风暴面前都岿然不动。你有成为一座不可撼动的守护者的坚韧吗？",["O"]="在寒脊山谷找到守护者的誓约，然后去找战锤卡尔宗。",["T"]="守护者的誓约"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][51001]=nil end
pfCoA.imported[51001]=true; pfCoA.friendText[51001]=true
pfDB["quests"]["zhCN"][51002]={["D"]="以我的胡子起誓！圣光从这份圣殿骑士的誓言中闪耀而出，如同熔炉之火般明亮，$n。你荣耀地解决了那些座狼——高山矮人向来深知，真正的信仰如同我们熔炉中的永恒之火——稳定、强大，且永不熄灭。",["O"]="在寒脊山谷找到圣殿骑士的誓言，然后去找希杜伊斯·傲志。",["T"]="圣殿骑士的誓言"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][51002]=nil end
pfCoA.imported[51002]=true; pfCoA.friendText[51002]=true
pfDB["quests"]["zhCN"][51005]={["D"]="这本通灵术日志周围的石头都变得寒冷刺骨，$n。这些山脉蕴藏着许多古老的秘密，其中一些与不安分的亡者有关。看到你如何对付那些座狼后，我才敢把它交给你——处理如此危险的知识时务必小心谨慎。",["O"]="在寒脊山谷找到通灵术日志，然后去找萨维娜·格鲁姆。",["T"]="通灵术日志"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][51005]=nil end
pfCoA.imported[51005]=true; pfCoA.friendText[51005]=true
pfDB["quests"]["zhCN"][51006]={["D"]="烫得像熔炉之火！这本烈焰法典散发着足以温暖这些寒冷山间大厅的热量，$n。你在与那些座狼战斗时展现了灵魂中的火焰——火焰魔法在此地备受尊崇。我们矮人深知永不熄灭的火焰的价值。",["O"]="在寒脊山谷找到烈焰法典，然后去找黛比·旋焰。",["T"]="烈焰法典"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][51006]=nil end
pfCoA.imported[51006]=true; pfCoA.friendText[51006]=true
pfDB["quests"]["zhCN"][51007]={["D"]="你好，$n。克利波·末日哨最近路过这里，让我把这本禁忌论著交给你。$B$B以山丘之王的名义……这本禁忌论著上的符号，在我没有直视它们的时候，似乎在移动和扭动，$n。当这东西靠近时，山中的回响总会带来奇怪的低语。$B$B处理它时要万分谨慎。",["O"]="在寒脊山谷找到禁忌论著，然后去找克利波·末日哨。",["T"]="禁忌论著"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][51007]=nil end
pfCoA.imported[51007]=true; pfCoA.friendText[51007]=true
pfDB["quests"]["zhCN"][51011]={["D"]="这块上古石板脉动着原始而野性的能量，$n。你像一名真正的战士那样与那些座狼搏斗——野蛮人的道路虽然严酷，但却诚实。没有花哨的技巧，只有纯粹的力量和决心。山脉孕育的是战士，而不是舞者。",["O"]="在寒脊山谷找到上古石板，然后去找格雷林·铁须。",["T"]="上古石板"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][51011]=nil end
pfCoA.imported[51011]=true; pfCoA.friendText[51011]=true
pfDB["quests"]["zhCN"][51013]={["D"]="原始的元素力量在这本原始法典周围旋转翻腾，$n！看到你如何对付那些座狼后，我才敢把它交给你——其中蕴含的魔法如同山中的风暴一样狂野不羁，而且加倍危险。只有勇于拥抱混沌之力的人，才敢于研究如此原始的力量。",["O"]="在寒脊山谷找到原始法典，然后去找卡索·锤拳。",["T"]="原始法典"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][51013]=nil end
pfCoA.imported[51013]=true; pfCoA.friendText[51013]=true
pfDB["quests"]["zhCN"][53201]={["D"]="年轻人，有人让我把这个交给你。这是一张空灵的群星图，图上闪烁着真实的星光，脉动着来自遥远星系的宇宙力量。唤星者之道将为你开启宇宙的奥秘。这张群星图来自丧钟镇中驾驭星辰之力的兰德拉拉尼斯。我建议你在继续履行这里的职责之前，毫不犹豫地阅读它。",["O"]="阅读群星图，然后在丧钟镇寻找兰德拉拉尼斯。",["T"]="群星图"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][53201]=nil end
pfCoA.imported[53201]=true; pfCoA.friendText[53201]=true
pfDB["quests"]["zhCN"][100071]={["D"]="哦，嗯……你是那种勇敢的人吗？就是那种直面危险、怪物以及……诸如此类的人？$B$B只是最近这里一切都变了。酒馆变得冷清，道路上行人稀少，就连平日里吵吵嚷嚷的过客也不再露面。我一直告诉自己只是生意淡季，但……我觉得并不是这样。$B$B我听到一则传闻，仅仅是传闻而已，那些迪菲亚强盗和迪菲亚流浪巫师在镇子东边某处建起了营地。人们说他们拦截过往旅客，劫掠物资，甚至做出更过分的事。我并不确定实情，但……要是有人去那边教训他们一顿，让他们有所顾忌，或许局势就能缓和下来？$B$B那样人们就会重新回到这里。",["O"]="在闪金镇以东的强盗堡垒消灭6名迪菲亚强盗和4名迪菲亚流浪巫师。",["T"]="迪菲亚破坏行动"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][100071]=nil end
pfCoA.imported[100071]=true; pfCoA.friendText[100071]=true
pfDB["quests"]["zhCN"][100466]={["D"]="英雄，欢迎来到联盟的首都暴风城。我猜你是来休息和补给的。在这里你会找到许多有助于冒险的设施与帮手，从个人银行和拍卖行，到铁匠、法术训练师，当然还有其他英雄。尽情探索暴风城，然后找飞行管理员杜加尔·朗德瑞克飞往西部荒野，继续冒险。西部荒野正在酝酿危机，需要你的帮助。",["O"]="探索暴风城，然后找飞行管理员杜加尔·朗德瑞克飞往西部荒野，继续冒险。",["T"]="飞升之路：西部荒野"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][100466]=nil end
pfCoA.imported[100466]=true; pfCoA.friendText[100466]=true
pfDB["quests"]["zhCN"][175013]={["D"]="向陷入信仰危机的圣风见习者发起决斗，让他们记起圣风的尊卑秩序。",["O"]="向陷入信仰危机的圣风见习者发起决斗，让他们记起圣风的尊卑秩序。",["T"]="信仰危机"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175013]=nil end
pfCoA.imported[175013]=true; pfCoA.friendText[175013]=true
pfDB["quests"]["zhCN"][175015]={["D"]="击败污坑穴居人。",["O"]="击败污坑穴居人。",["T"]="肃清污坑"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175015]=nil end
pfCoA.imported[175015]=true; pfCoA.friendText[175015]=true
pfDB["quests"]["zhCN"][175016]={["D"]="摧毁污坑中的穴居人神像。",["O"]="摧毁污坑中的穴居人神像。",["T"]="净化污坑"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175016]=nil end
pfCoA.imported[175016]=true; pfCoA.friendText[175016]=true
pfDB["quests"]["zhCN"][175026]={["D"]="在矿洞里的豺狼人身上试验贝尔德雷德的药水。你需要先削弱它们。",["O"]="在矿洞里的豺狼人身上试验贝尔德雷德的药水。你需要先削弱它们。",["T"]="驯服内心豺狼"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175026]=nil end
pfCoA.imported[175026]=true; pfCoA.friendText[175026]=true
pfDB["quests"]["zhCN"][175036]={["D"]="检查兰德克身旁的尸体，伪装成艾尔迪尔混入埃尔德梅恩洞穴。",["O"]="检查兰德克身旁的尸体，伪装成艾尔迪尔混入埃尔德梅恩洞穴。",["T"]="埃尔德梅恩洞穴"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175036]=nil end
pfCoA.imported[175036]=true; pfCoA.friendText[175036]=true
pfDB["quests"]["zhCN"][175047]={["D"]="消灭锯齿洞穴艾尔迪尔。",["O"]="消灭锯齿洞穴艾尔迪尔。",["T"]="清剿渡口"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175047]=nil end
pfCoA.imported[175047]=true; pfCoA.friendText[175047]=true
pfDB["quests"]["zhCN"][175057]={["D"]="在卡拉多尔桥击杀飞升者阿尔塔’津。",["O"]="在卡拉多尔桥击杀飞升者阿尔塔’津。",["T"]="闭眼时的野兽"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175057]=nil end
pfCoA.imported[175057]=true; pfCoA.friendText[175057]=true
pfDB["quests"]["zhCN"][175061]={["D"]="找到斯凯德恩村，清除当地的斯凯德恩艾尔迪尔，并将他们首领的头颅交给德雷温爵士。",["O"]="找到斯凯德恩村，清除当地的斯凯德恩艾尔迪尔，并将他们首领的头颅交给德雷温爵士。",["T"]="斯凯德恩村"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175061]=nil end
pfCoA.imported[175061]=true; pfCoA.friendText[175061]=true
pfDB["quests"]["zhCN"][175063]={["D"]="找到加尔达恩村，清除当地的加尔达恩艾尔迪尔，并将他们首领的头颅交给德雷温爵士。",["O"]="找到加尔达恩村，清除当地的加尔达恩艾尔迪尔，并将他们首领的头颅交给德雷温爵士。",["T"]="加尔达恩村"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175063]=nil end
pfCoA.imported[175063]=true; pfCoA.friendText[175063]=true
pfDB["quests"]["zhCN"][175070]={["D"]="消灭影井狗头人，消除影井一带的威胁。",["O"]="消灭影井狗头人，消除影井一带的威胁。",["T"]="以狗头人之血为代价"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175070]=nil end
pfCoA.imported[175070]=true; pfCoA.friendText[175070]=true
pfDB["quests"]["zhCN"][175078]={["D"]="前往塔脚下堤岸旁的阿拉瑟尔的营地。",["O"]="前往塔脚下堤岸旁的阿拉瑟尔的营地。",["T"]="阿拉瑟尔的营地"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175078]=nil end
pfCoA.imported[175078]=true; pfCoA.friendText[175078]=true
pfDB["quests"]["zhCN"][175085]={["D"]="向安德拉斯特要塞新到的安德拉斯特新兵发起决斗。",["O"]="向安德拉斯特要塞新到的安德拉斯特新兵发起决斗。",["T"]="残酷的一课"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175085]=nil end
pfCoA.imported[175085]=true; pfCoA.friendText[175085]=true
pfDB["quests"]["zhCN"][175101]={["D"]="击杀厄尔达娅之厅内的家族邪教徒。",["O"]="击杀厄尔达娅之厅内的家族邪教徒。",["T"]="使馆内的教派"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175101]=nil end
pfCoA.imported[175101]=true; pfCoA.friendText[175101]=true
pfDB["quests"]["zhCN"][175106]={["D"]="清剿圣所以北、卡拉多尔桥下的卡拉多尔·艾尔迪尔营地。",["O"]="清剿圣所以北、卡拉多尔桥下的卡拉多尔·艾尔迪尔营地。",["T"]="桥下之敌"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175106]=nil end
pfCoA.imported[175106]=true; pfCoA.friendText[175106]=true
pfDB["quests"]["zhCN"][175112]={["D"]="击败布莱卡格高地的布莱卡格·艾尔迪尔。",["O"]="击败布莱卡格高地的布莱卡格·艾尔迪尔。",["T"]="布莱卡格高地的艾尔迪尔"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175112]=nil end
pfCoA.imported[175112]=true; pfCoA.friendText[175112]=true
pfDB["quests"]["zhCN"][175113]={["D"]="使用劳瑞林的炸药包，在布莱卡格高地摧毁瞭望塔。",["O"]="使用劳瑞林的炸药包，在布莱卡格高地摧毁瞭望塔。",["T"]="布莱卡格高地瞭望塔"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175113]=nil end
pfCoA.imported[175113]=true; pfCoA.friendText[175113]=true
pfDB["quests"]["zhCN"][175128]={["D"]="深入褪色海岸的鱼人村落，救出裂岩囚犯，然后向坦德尔复命。",["O"]="深入褪色海岸的鱼人村落，救出裂岩囚犯，然后向坦德尔复命。",["T"]="最后的俘虏"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175128]=nil end
pfCoA.imported[175128]=true; pfCoA.friendText[175128]=true
pfDB["quests"]["zhCN"][175154]={["D"]="与安祖尔丁，豹洛阿交谈以前往雪豹神殿。击败病态软泥，找到洛阿的祭坛。",["O"]="与安祖尔丁，豹洛阿交谈以前往雪豹神殿。击败病态软泥，找到洛阿的祭坛。",["T"]="废墟中的神殿"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175154]=nil end
pfCoA.imported[175154]=true; pfCoA.friendText[175154]=true
pfDB["quests"]["zhCN"][175162]={["D"]="登上智能坦克，把它送到麦坦泰纳前哨的机械师诺丁·螺丝刀那里。",["O"]="登上智能坦克，把它送到麦坦泰纳前哨的机械师诺丁·螺丝刀那里。",["T"]="“智能”蒸汽坦克？"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175162]=nil end
pfCoA.imported[175162]=true; pfCoA.friendText[175162]=true
pfDB["quests"]["zhCN"][175167]={["D"]="与贝奥恩主教和卡泽米尔族长交谈，了解他们的信仰与教义。",["O"]="与贝奥恩主教和卡泽米尔族长交谈，了解他们的信仰与教义。",["T"]="两种信仰，一个民族"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175167]=nil end
pfCoA.imported[175167]=true; pfCoA.friendText[175167]=true
pfDB["quests"]["zhCN"][175184]={["D"]="协助击败艾达·冈巴德要塞附近的暗燃公会斥候与暗燃游骑兵。",["O"]="协助击败艾达·冈巴德要塞附近的暗燃公会斥候与暗燃游骑兵。",["T"]="雪与灰之交"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175184]=nil end
pfCoA.imported[175184]=true; pfCoA.friendText[175184]=true
pfDB["quests"]["zhCN"][175199]={["D"]="<更仔细地检查这块影蚀矿石时，你注意到一处奇怪的反常：一道既不属于石头、也不属于照在它上面的光的“影子”。>$B$B<在去找能解读这种异常、并判定它是否与矿工们的遭遇有关的人之前，多收集一些样本会是明智之举。>",["O"]="在铁枝矿洞收集影蚀矿石，并找个能分析它的人。",["T"]="铁枝矿洞中的阴影"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175199]=nil end
pfCoA.imported[175199]=true; pfCoA.friendText[175199]=true
pfDB["quests"]["zhCN"][175345]={["D"]="击败在圣风修道院周围盘旋的圣风鹰。",["O"]="击败在圣风修道院周围盘旋的圣风鹰。",["T"]="正义虽盲却不聋"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][175345]=nil end
pfCoA.imported[175345]=true; pfCoA.friendText[175345]=true
pfDB["quests"]["zhCN"][200001]={["D"]="你发现了一张附在猎鹰上的纸条，上面写着：<如果你在读这张纸条，说明你找到了我的朋友。纸条上附有一个红色药瓶。如果他受伤了，把它给他，他会知道接下来该怎么做。>",["O"]="对猎鹰使用红色药瓶。",["T"]="猎鹰是朋友"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200001]=nil end
pfCoA.imported[200001]=true; pfCoA.friendText[200001]=true
pfDB["quests"]["zhCN"][200004]={["D"]="你发现了一张附在猎鹰上的纸条，上面写着：<如果你正在读这张纸条，说明你找到了我的朋友。纸条上附有一个红色药瓶。如果他受伤了，把它给他，他会知道接下来该怎么做。>",["O"]="对猎鹰使用红色药瓶。",["T"]="猎鹰是朋友"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200004]=nil end
pfCoA.imported[200004]=true; pfCoA.friendText[200004]=true
pfDB["quests"]["zhCN"][200007]={["D"]="你发现了一张附在猎鹰上的纸条，上面写着：<如果你正在读这张纸条，说明你找到了我的朋友。纸条上附有一个红色药瓶。如果他受伤了，把它给他，他会知道接下来该怎么做。>",["O"]="对猎鹰使用红色药瓶。",["T"]="猎鹰是朋友"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200007]=nil end
pfCoA.imported[200007]=true; pfCoA.friendText[200007]=true
pfDB["quests"]["zhCN"][200010]={["D"]="你发现了一张附在猎鹰上的纸条，上面写着：<如果你正在读这张纸条，说明你找到了我的朋友。纸条上附有一个红色药瓶。如果他受伤了，把它给他，他会知道接下来该怎么做。>",["O"]="对猎鹰使用红色药瓶。",["T"]="猎鹰是朋友"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200010]=nil end
pfCoA.imported[200010]=true; pfCoA.friendText[200010]=true
pfDB["quests"]["zhCN"][200016]={["D"]="你发现了一张附在猎鹰上的纸条，上面写着：<如果你正在读这张纸条，说明你找到了我的朋友。纸条上附有一个红色药瓶。如果他受伤了，把它给他，他会知道接下来该怎么做。>",["O"]="对猎鹰使用红色药瓶。",["T"]="猎鹰是朋友"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200016]=nil end
pfCoA.imported[200016]=true; pfCoA.friendText[200016]=true
pfDB["quests"]["zhCN"][200018]={["D"]="啊，$C。你的时刻终于到了。血液。到目前为止，你应该已经以某种方式熟悉了它。血液是生命。但你很快就会明白，血液也是力量。我希望你能想象一下，在一个你可以控制其他生物生命精华的世界里，你能做到什么。只需轻轻一挥手，就能粉碎他们的内脏……令人陶醉。时机成熟时，你会学到更多。现在，我需要你的帮助来进行我的研究，通过这个过程我也能帮助你学习。附近有一本《鲜血之书》，由劣魔营地里的一个可疑的暗夜精灵持有，我需要它来进行我的研究。帮我把它取来。",["O"]="从可疑的暗夜精灵那里收集鲜血之书。",["T"]="鲜血即力量"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200018]=nil end
pfCoA.imported[200018]=true; pfCoA.friendText[200018]=true
pfDB["quests"]["zhCN"][200020]={["D"]="啊，$C。你的时刻终于到了。血液。到目前为止，你应该已经以某种方式熟悉了它。血液是生命。但你很快就会明白，血液也是力量。我想让你想象一下，在一个你可以控制他人身体生命精华的世界里，你能做到什么。只需轻轻一挥手，就能粉碎他们的内脏……令人陶醉。在适当的时候，你会学到更多。现在，我需要你的帮助来进行我的研究，通过这个过程我也能帮助你学习。附近有一本《鲜血之书》，在小鬼出没的洞穴里，由一个神秘的巨魔持有，我需要它来进行我的研究。帮我把它取来，我相信他们中的一个身上带着它。",["O"]="从神秘的巨魔那里收集鲜血之书。",["T"]="鲜血即力量"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200020]=nil end
pfCoA.imported[200020]=true; pfCoA.friendText[200020]=true
pfDB["quests"]["zhCN"][200022]={["D"]="那么，开始了。向你致意，$N。我已能感受到你体内燃烧的邪能余烬——你开始觉察到它了。我羡慕你，曾几何时，我也还未像如今这般习惯它的存在。你是恶魔猎手，游走于凡人之躯与恶魔之力的边界。但你我与那些沉沦者不同——我们不会重蹈其他术士的覆辙，被邪能魔法暗藏的陷阱吞噬，哪怕他们大多至死未觉。或许终有一日，你也能强大到化身恶魔之形，但此刻，“邪能灌注”将助你释放真正的潜能。记住我的话：部落与联盟对我们毫无意义，但必须让他们相信我们是盟友——唯有如此，更宏大的目标才可能实现。当决战时刻来临，别忘了你真正的忠诚归于何处。现在，接受试炼吧。这附近藏着强大恶魔卡兹的颅骨——去把它带给我。",["O"]="取回卡兹的颅骨。",["T"]="步入恶魔之途"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200022]=nil end
pfCoA.imported[200022]=true; pfCoA.friendText[200022]=true
pfDB["quests"]["zhCN"][200025]={["D"]="“这么说，你是来‘投毒’的，对吗？我一向乐于指点有志精研毒术的新人……不过，偶尔也需要些小小的回报。这很公平，对吧？看看周围——形形色色的‘纯洁’市民，未被玷污，多么完美。”他晃了晃手中浑浊的神秘的混合药剂，“至于这瓶小玩意的作用？你无需过问。只需将它‘招呼’到三个人身上——其一，流亡者特鲁萨拉；其二，暗影杀手哈伦多尔；其三，奥金尼的巴雷拉姆。”",["O"]="将神秘的混合药剂泼洒在附近的市民身上。",["T"]="荼毒世界"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200025]=nil end
pfCoA.imported[200025]=true; pfCoA.friendText[200025]=true
pfDB["quests"]["zhCN"][200026]={["D"]="“这么说，你是来‘投毒’的，对吗？我一向乐于指点有志精研毒术的新人……不过，偶尔也需要些小小的回报。这很公平，对吧？看看周围——形形色色的‘纯洁’市民，未被玷污，多么完美。”他晃了晃手中浑浊的神秘的混合药剂，“至于这瓶小玩意的作用？你无需过问。只需将它‘招呼’到三个人身上——其一，潘加乔·日先知；其二，真理使者奥莫古尔格；其三，复生者奈凯。”",["O"]="将神秘的混合药剂泼洒在附近的市民身上。",["T"]="荼毒世界"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200026]=nil end
pfCoA.imported[200026]=true; pfCoA.friendText[200026]=true
pfDB["quests"]["zhCN"][200027]={["D"]="欢迎，$C。我能看出你已经和西莱图斯的力量建立了深厚的联系。让我来指引你吧，朋友。我有个至关重要的任务要交给你——根据侦察兵的报告，我有个朋友在矿井下受了伤。我刚得知这个消息，本想亲自前往，但转念一想，这个任务或许更适合像你这样的信徒。去找到他，用西莱图斯的力量治疗受伤的朋友，然后回来复命。",["O"]="使用1级洛阿之酿替你的训练师治疗受伤的朋友。",["T"]="医生来了！"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200027]=nil end
pfCoA.imported[200027]=true; pfCoA.friendText[200027]=true
pfDB["quests"]["zhCN"][200029]={["D"]="祖格祖格，$C。俺看出来你已经跟西莱图斯的力量混得挺熟了。让俺来指点你，兄弟。有个顶要紧的差事——侦察兵说俺有个兄弟在沙漠里被毒蝎子给蛰伤了。刚收到消息俺本要亲自去，但转念一想，这活儿正适合你这样的好手。那可是个硬骨头，纯血的巨魔汉子。说实在的，最近被那群天杀的蝎子伤到的兄弟可不少。不管咋说，手脚麻利点。去找到俺兄弟，用西莱图斯的力量治疗受伤的朋友，然后回来复命。",["O"]="使用1级洛阿之酿替你的训练师治疗受伤的朋友。",["T"]="医生来了！"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200029]=nil end
pfCoA.imported[200029]=true; pfCoA.friendText[200029]=true
pfDB["quests"]["zhCN"][200040]={["D"]="幸会啊，$C。真高兴你能来墓园赴约。多美的天气啊……腐土芬芳，鸦鸣悦耳……有趣，你已与亡者打过交道了。这份操控尸骸的天赋……正合我用。我要召唤个特别的存在……但尊贵如我岂能涉险？而你——成功了能学点本事，失败了……我就把你做成更实用的形态。去标记处找到仪式法阵并集齐仪式材料。别多想……你早就是棋盘上的卒子了。",["O"]="找到仪式法阵并与之互动。",["T"]="死亡的召唤"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200040]=nil end
pfCoA.imported[200040]=true; pfCoA.friendText[200040]=true
pfDB["quests"]["zhCN"][200041]={["D"]="地板上，仪式法阵旁放着一张字条。要召唤亡灵怪物，我得把以下材料带到仪式法阵来：骨头、新鲜血肉、颅骨。附近的迪菲亚强盗身上正好有我需要的东西。",["O"]="击杀迪菲亚强盗并拾取他们的骨头、新鲜血肉和颅骨。",["T"]="死亡的呼唤"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200041]=nil end
pfCoA.imported[200041]=true; pfCoA.friendText[200041]=true
pfDB["quests"]["zhCN"][200043]={["D"]="愿亡者与你同在，$C。很高兴你今天能来墓园相会。天气真不错，不是吗？看来你已通晓亡灵之术，我对你复活死者的能力印象深刻。或许你能为我所用——想必你不会介意。我想召唤一个特别强大的亡灵，但不敢亲自动手——我的身份太过重要。不过你若成功，必能获益良多。倘若失败？我只需将你复活，收为己用。不必多想。让我在地图上标记仪式地点。你必须先找到仪式法阵，并收集特定物品来完成仪式。现在，去吧。",["O"]="找到仪式法阵并与之互动。",["T"]="死亡的召唤"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200043]=nil end
pfCoA.imported[200043]=true; pfCoA.friendText[200043]=true
pfDB["quests"]["zhCN"][200044]={["D"]="要召唤那只亡灵怪物，我得将以下材料带到仪式法阵：骨头、新鲜血肉、颅骨。附近的穴居人身上正好有现成的。",["O"]="击杀穴居人并拾取他们的骨头、新鲜血肉和颅骨。",["T"]="死亡的呼唤"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200044]=nil end
pfCoA.imported[200044]=true; pfCoA.friendText[200044]=true
pfDB["quests"]["zhCN"][200046]={["D"]="愿亡者与你同在，$C。很高兴你今天能来墓园相会。天气真不错，不是吗？看来你已通晓亡灵之术，我对你复活死者的能力印象深刻。或许你能为我所用——想必你不会介意。我想召唤一个特别强大的亡灵，但不敢亲自动手——我的身份太过重要。不过你若成功，必能获益良多。倘若失败？我只需将你复活，收为己用。不必多想。让我在地图上标记仪式地点。你必须先找到仪式法阵，并收集特定物品来完成仪式。现在，去吧。",["O"]="找到仪式法阵并与之互动。",["T"]="死亡的召唤"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200046]=nil end
pfCoA.imported[200046]=true; pfCoA.friendText[200046]=true
pfDB["quests"]["zhCN"][200047]={["D"]="要召唤那只亡灵怪物，需将以下材料带至仪式法阵：骨头、新鲜血肉、颅骨。附近的劣魔们身上正好有所需之物。",["O"]="击杀劣魔并拾取他们的骨头、新鲜血肉和颅骨。",["T"]="死亡的呼唤"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200047]=nil end
pfCoA.imported[200047]=true; pfCoA.friendText[200047]=true
pfDB["quests"]["zhCN"][200049]={["D"]="愿亡者与你同在，$C。很高兴你今天能来墓园相会。天气真不错，不是吗？看来你已通晓亡灵之术，我对你复活死者的能力印象深刻。或许你能为我所用——想必你不会介意。我想召唤一个特别强大的亡灵，但不敢亲自动手——我的身份太过重要。不过你若成功，必能获益良多。倘若失败？我只需将你复活，收为己用。不必多想。让我在地图上标记仪式地点。你必须先找到仪式法阵，并收集特定物品来完成仪式。现在，去吧。",["O"]="找到仪式法阵并与之互动。",["T"]="死亡的召唤"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200049]=nil end
pfCoA.imported[200049]=true; pfCoA.friendText[200049]=true
pfDB["quests"]["zhCN"][200050]={["D"]="要召唤那个亡灵怪物，必须将以下材料带到仪式法阵：骨头、新鲜血肉、颅骨。附近的邪灵劣魔身上正好有我们需要的东西。",["O"]="击杀邪灵劣魔并拾取它们的骨头、新鲜血肉和颅骨。",["T"]="死亡的呼唤"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200050]=nil end
pfCoA.imported[200050]=true; pfCoA.friendText[200050]=true
pfDB["quests"]["zhCN"][200058]={["D"]="问候你，$C。你来得正是时候。我弄丢了一枚相当强大的护符——说“弄丢”或许不太准确，不过咱们还是别纠结字眼了。既然要请你帮忙，总该说明原委。事情是这样的：我本想感化当地的迪菲亚成员皈依安舍之光，向他们阐释其与圣光的联系……可惜他们并不领情，把我轰了出来。匆忙间，我把那枚坠饰弄丢了。请你帮我找回那枚遗失的坠饰。",["O"]="寻找遗失的坠饰。",["T"]="遗失的坠饰"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200058]=nil end
pfCoA.imported[200058]=true; pfCoA.friendText[200058]=true
pfDB["quests"]["zhCN"][200060]={["D"]="你来得很及时。我弄丢了一枚强大的坠饰，请帮我找回遗失的坠饰。",["O"]="寻找遗失的坠饰。",["T"]="遗失的坠饰"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200060]=nil end
pfCoA.imported[200060]=true; pfCoA.friendText[200060]=true
pfDB["quests"]["zhCN"][200061]={["D"]="你来得很及时。我弄丢了一枚强大的坠饰，请帮我找回遗失的坠饰。",["O"]="寻找遗失的坠饰。",["T"]="遗失的坠饰"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200061]=nil end
pfCoA.imported[200061]=true; pfCoA.friendText[200061]=true
pfDB["quests"]["zhCN"][200064]={["D"]="你来得很及时。我弄丢了一枚强大的坠饰，请帮我找回遗失的坠饰。",["O"]="寻找遗失的坠饰。",["T"]="遗失的坠饰"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200064]=nil end
pfCoA.imported[200064]=true; pfCoA.friendText[200064]=true
pfDB["quests"]["zhCN"][200065]={["D"]="你好！我在做一种特殊的枪，需要一些金属废料。请帮我收集一些。",["O"]="收集3块金属废料。",["T"]="巧夺天工！"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200065]=nil end
pfCoA.imported[200065]=true; pfCoA.friendText[200065]=true
pfDB["quests"]["zhCN"][200066]={["D"]="你好！我在做一种特殊的枪，需要一些金属废料。请帮我收集一些。",["O"]="收集3块金属废料。",["T"]="巧夺天工！"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200066]=nil end
pfCoA.imported[200066]=true; pfCoA.friendText[200066]=true
pfDB["quests"]["zhCN"][200067]={["D"]="你好。我在做一把特殊的枪，需要一些金属废料。请帮我收集一些。",["O"]="收集3块金属废料。",["T"]="巧夺天工！"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200067]=nil end
pfCoA.imported[200067]=true; pfCoA.friendText[200067]=true
pfDB["quests"]["zhCN"][200068]={["D"]="祖格祖格，$N。$B$B今天，我将证明兽人的智慧。鲜血与荣耀！我要为自己做一把枪，如果你帮我，也为你做一把！$B$B那边的小鬼洞穴里有些金属废料，可以用来给你我各做一把枪。帮我收集一些，我就造枪。",["O"]="收集3块金属废料。",["T"]="巧夺天工！"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200068]=nil end
pfCoA.imported[200068]=true; pfCoA.friendText[200068]=true
pfDB["quests"]["zhCN"][200160]={["D"]="欢迎，$C。我一直在寒脊山谷等待你的到来。$B$B你来找我寻求智慧，那么，我会给予你。$B$B成为$C大师的第一步是掌握巨熊之道。每一次的掌握都会带来新的挑战，但现在，让我们专注于释放你内心野性本能的意义。$B$B熊是庞大而凶猛的生物。它们只知道为生存所需做的一切，那就是杀戮。如果一头熊想结束你的生命，你几乎无法逃脱。$B$B通过巨熊之道，我们获得了野性、凶残和力量，毫不留情。$B$B通过终结此地西边的霜鬃巨魔幼崽的生命来向我展示你理解这一点，我会奖励你。",["O"]="击杀8只霜鬃巨魔幼崽。",["T"]="巨熊之道"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200160]=nil end
pfCoA.imported[200160]=true; pfCoA.friendText[200160]=true
pfDB["quests"]["zhCN"][200162]={["D"]="祖格祖格，$C。我一直在试炼谷等待你的到来。$B$B你来找我寻求智慧，那么，我会给予你。$B$B成为$C大师的第一步是掌握巨熊之道。每一次的掌握都会带来新的挑战，但现在，让我们专注于释放你内心野性本能的意义。$B$B熊是庞大而凶猛的生物。它们只知道为生存所需做的一切，那就是杀戮。如果一头熊想结束你的生命，你几乎无法逃脱。$B$B通过巨熊之道，我们获得了野性、凶残和力量，毫不留情。$B$B通过终结此地北边的地狱捕猎者来向我展示你理解这一点，我会奖励你。",["O"]="击杀4只地狱捕猎者。",["T"]="巨熊之道"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200162]=nil end
pfCoA.imported[200162]=true; pfCoA.friendText[200162]=true
pfDB["quests"]["zhCN"][200163]={["D"]="欢迎，$C。我已在红云台地等候多时。你为求教而来，我自当倾囊相授。要成为真正的$C大师，首先需领悟巨熊之道。每突破一重境界，自会有新的试炼，但此刻——且先唤醒你内心的野性。熊是庞大而凶悍的生灵。它们生存的法则唯有一条：杀戮。凡被熊盯上的猎物，极少能逃脱。通过感悟巨熊之力，我们将获得野性、凶暴与无悯之力。去附近峡谷宰了那些刺背野猪人，以此证明你已领悟此道。我自会给予奖赏。",["O"]="击杀8个刺背野猪人。",["T"]="巨熊之道"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][200163]=nil end
pfCoA.imported[200163]=true; pfCoA.friendText[200163]=true
pfDB["quests"]["zhCN"][254008]={["D"]="嗯，把宁神花和……不，不对。新来的，对吧？也许你能帮上忙，就当是你的试炼吧。战斗从来不是我的强项，几年前我参加这些试炼时，一只蝎子差点要了我的命，我用当地的仙人掌和一种稀有的奇异花朵做了药膏才活了下来。可那又有什么用呢？你觉得大家会为失败而归的我欢呼吗？在他们眼里，我是个失败的懦夫，是个完不成试炼的胆小鬼。但无论如何，我还是回到了这里，不是为了重蹈覆辙，而是因为我找到了自己的人生道路——我在努力寻找一种能治愈困扰我们已久的疾病的方法。所以，如果你在这场试炼中比我表现得更好，我想请你再帮我找一株那种奇异花朵。这次不是为了做治疗药膏，而是另有用处。当年历练时，我是在西北面一棵树下找到它的。",["O"]="找到奇异花朵。",["T"]="寻找解药"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][254008]=nil end
pfCoA.imported[254008]=true; pfCoA.friendText[254008]=true
pfDB["quests"]["zhCN"][254011]={["D"]="你认出眼前的生物正是你曾听说过的威胁——杜隆塔尔的怪物，一名鹰身人。也许一些亮晶晶的金属碎片、宝石或矿石能安抚她，让她愿意与你交谈。",["O"]="收集金属碎片。",["T"]="亮晶晶！"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][254011]=nil end
pfCoA.imported[254011]=true; pfCoA.friendText[254011]=true
pfDB["quests"]["zhCN"][254064]={["D"]="你知道，既然你反正要在这附近转悠，也许可以帮我个忙。我是个科学家，不是战士，你看。不幸的是，这两个身份的交集比我想承认的要多得多。我们被遗忘者挣脱了天灾军团，但很多人仍然效忠于它。有些人的腐烂程度严重得多，比如这里磨坊附近的大多数；但其他人则更难解释。我们的黑暗女士曾经是个女妖，而我却在这个区域发现了仍然被巫妖王束缚的女妖。也许这只是意志的问题。即便如此，至少应该有办法帮助那些还保留着一部分自我的人切断与巫妖王的联系，不是吗？这就是我的理论基础。唉，这种混合药剂已经是我能安全调配的极限了。也许你可以试试看——对僵尸测试混合药剂、对骷髅测试混合药剂、对女妖测试混合药剂，再看看受折磨的马莱克的反应？它应该能注入一股短暂的力量激增，如果我的理论正确，这或许能让他们有机会重获控制权。实际上，仅靠它本身效果甚微，但如果有像你这样的人先削弱束缚他们的力量，我想它会有效得多。",["O"]="使用罗德·毒击的混合药剂：对僵尸测试混合药剂（3次）、对骷髅测试混合药剂（3次）、对女妖测试混合药剂（3次），并对受折磨的马莱克进行测试。",["T"]="自由的本质"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][254064]=nil end
pfCoA.imported[254064]=true; pfCoA.friendText[254064]=true
pfDB["quests"]["zhCN"][254084]={["D"]="照这些战士受伤的速度，我的治疗草药很快就要用完了。我知道另一种能让他们同样快速恢复的疗法，但材料很难弄到手，而我又不是战士。如果你正好要出去，能不能把材料带回来？我需要毒蝎毒液、迅猛龙之血和野猪獠牙。别担心，只要处理得当，毒蝎毒液是无害的。",["O"]="护士辛加要你收集4瓶毒蝎毒液、4瓶迅猛龙之血和4根野猪獠牙。",["T"]="战士的补给"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][254084]=nil end
pfCoA.imported[254084]=true; pfCoA.friendText[254084]=true
pfDB["quests"]["zhCN"][254089]={["D"]="在你出发之前，我还得提一句，他以前常来这家酒馆喝“蜂蜜饮料”。他从不碰烈酒，总说那会影响他写作。也许你给他带点这个，也能有点帮助。……我为什么不一起去？不，你说得对。我害怕看到他变成这样。我甚至不知道他还会保留多少我所爱的那个人的样子，但他认出我的可能性，总比认出他那本没写完的小说和最爱喝的饮料要大。如果你弄到蜂蜜饮料，我就带上书去那儿跟你碰头。不管怎样，我都得面对他。",["O"]="将未完成的书和一瓶蜂蜜饮料带给被俘的狼人。",["T"]="阿德尔农场"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][254089]=nil end
pfCoA.imported[254089]=true; pfCoA.friendText[254089]=true
pfDB["quests"]["zhCN"][254108]={["D"]="你外出调查那种矿物的用途时，我从我们先前夺回的烧焦文件中拼凑出了一些线索，大概锁定了狮王之傲旅店里替迪菲亚兄弟会效力的内鬼。$B$B根据那些文件，此人应该就在旅店里工作，而且和迪菲亚兄弟会渊源颇深。我们只需要在店里盘问几个人，看看谁会露出马脚。",["O"]="在狮王之傲旅店中查明迪菲亚兄弟会的卧底，找出内鬼。",["T"]="最后的挖掘"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][254108]=nil end
pfCoA.imported[254108]=true; pfCoA.friendText[254108]=true
pfDB["quests"]["zhCN"][255048]={["D"]="啊，你来了。瞧，这才是我喜欢的！让人回来就真回来的人。$B$B现在听好了，小子，因为我给你准备了更轻松的活。轻松得像系鞋带或者数手指。我要雪茄。好雪茄。不是这儿有些人拿来充数的那种泡过水的烂木头。$B$B我在热砂港有个欠我人情的供货商。你只要过去，告诉他泽贝尔派你来的，然后把货取回来。不许讨价还价。不许自作聪明。拿着箱子直接回到这儿。明白了吗？",["O"]="从泽贝尔的供货商那里取回泽贝尔的雪茄货箱，然后回到热砂港的泽贝尔·斯普利特身边。",["T"]="水面上的浓烟"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][255048]=nil end
pfCoA.imported[255048]=true; pfCoA.friendText[255048]=true
pfDB["quests"]["zhCN"][255049]={["D"]="你有没有过那种觉得自己该做点什么的感觉？$B$B我从来不是能久坐不动的人，可我没法让自己离开同伴们……在埃德蒙出事后就更不行了。我想我一个人不够强，没法面对辛迪加，可一想到要留在这里什么都不做，我就心神不宁。$B$B你看起来很有本事。如果你要往那边去，就尽量多干掉那些恶棍。$B$B只是……别把命丢了。求你。",["O"]="在敦霍尔德城堡附近杀死8名辛迪加潜行者、5名辛迪加暗影法师和5名辛迪加卫士。",["T"]="危险的道路"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][255049]=nil end
pfCoA.imported[255049]=true; pfCoA.friendText[255049]=true
pfDB["quests"]["zhCN"][255070]={["D"]="在这片被诅咒的土地上，唯一还在顽强求生的，就是我那些可怜的南瓜了……可就连它们也在我的眼前枯萎……要是能用法术解决我所有的问题就好了……$B$B魔法……没错！嘿，别那么看着我，我知道这听起来很离谱。但我说的可不是什么黑暗法术。这片林子里我所知的另一种魔法，是阿德尔斯塔特那些偷鸡摸狗的附魔师们用的。$B$B你说，我们是不是该让他们发挥点更好的作用？",["O"]="为莱顿·奥尔瑟姆收集附魔尘。",["T"]="耕除污秽"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][255070]=nil end
pfCoA.imported[255070]=true; pfCoA.friendText[255070]=true
pfDB["quests"]["zhCN"][255079]={["D"]="啊……看来笛子还是不足以唤醒她的灵魂。可惜了，老兄。它唱得那么动听，可她的心依然沉重。$B$B不过——我们可不会放弃！不，不，我们只需要更猛烈些的东西。更响亮些的……一面鼓！没错，就是它！$B$B制皮匠鲁娜可以用合适的材料给我们缝制一面鼓……你愿意为我那可怜的老姐姐做这件事吗？",["O"]="也许笛子选错了乐器。从乱齿土狼身上收集5张土狼皮、1张贫瘠之地长颈鹿皮和3银币，然后交给鲁娜制作一面鼓。",["T"]="找准节奏"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][255079]=nil end
pfCoA.imported[255079]=true; pfCoA.friendText[255079]=true
pfDB["quests"]["zhCN"][255114]={["D"]="愿圣光保佑你，好心的旅人！如果你正前往野外，也许你能以圣光之名帮我一个小忙？我们湖畔镇曾经有一件古老的圣物——泰瑞奈尔的圣杯。一件美丽之物，我的描述难以道尽其美。它不久前被暗皮豺狼人氏族抢走了，我们没有能力夺回。但如果你在旅途中偶然发现了它，我恳求你把它带回我的教堂。",["O"]="为诺里斯神父找回泰瑞奈尔的圣杯。",["T"]="圣光的祝福"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][255114]=nil end
pfCoA.imported[255114]=true; pfCoA.friendText[255114]=true
pfDB["quests"]["zhCN"][255120]={["D"]="那么，还记得我说过我们大多数人都不碰瘟疫之水吗？嗯……有那么一小撮可疑的家伙却对它爱得不行。瘟疫使者林度恩恰好就是其中之一。别问我为什么，我那口不起眼的井显然配不上他高雅的品味。$B$B不，他坚持要直接取自瘟疫之地的样本。$B$B不过，他还没疯到派我横穿整个洛丹伦去源头取水……但他的架子够大，非要我从达隆米尔湖汇入希尔斯布莱德河的地方取。$B$B愿意再帮一位女士一次忙吗？",["O"]="从西瘟疫之地边界的达隆米尔湖瀑布取一桶瘟疫之水。",["T"]="适合疯子的水"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][255120]=nil end
pfCoA.imported[255120]=true; pfCoA.friendText[255120]=true
pfDB["quests"]["zhCN"][255125]={["D"]="好了，下一个是吞食者。它只吃更强壮的野生动物。塔伦米尔附近没什么合它口味的，所以你得多带它走远一些。$B$B顺便也让它吃上十只，我正好试试这到底有没有什么用处。",["O"]="把吞食者带出希尔斯布莱德，杀死10只老灰熊、巨型食苔蛛或野生山地狮来喂它。",["T"]="吞食者的盛宴"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][255125]=nil end
pfCoA.imported[255125]=true; pfCoA.friendText[255125]=true
pfDB["quests"]["zhCN"][255136]={["D"]="这对皇家药剂师协会来说可不是好兆头。我会把这些发现呈报给黑暗女士本人，尽管我猜这样的真相会在幽暗城掀起波澜。$B$B把这本日志带到塔伦米尔，交给药剂师林度恩。他的手段也许比我还阴暗，但他对黑暗女士的忠诚从未动摇过。$B$B这种背叛绝不能听之任之……我也无意保持沉默。",["O"]="把枯萎谷卫兵日志带给塔伦米尔的药剂师林度恩。",["T"]="呈交黑暗女士的报告"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][255136]=nil end
pfCoA.imported[255136]=true; pfCoA.friendText[255136]=true
pfDB["quests"]["zhCN"][255153]={["D"]="好了，现在过来仔细听，我不想重复第二遍。$B$B我把这些东西放进了一个加固的箱子，用我能弄到的最好的衬垫裹好了。你最好别摔它、别晃它、别倒过来放、别扔它，除了像抱着你头生子一样抱着它，别的什么都不许做。听明白了吗？！$B$B你要把它送到很南边的米奈希尔港，交给考古学家弗拉冈特。这一侧大陆上，我认识的敢指望把这些东西修复回来的，只有他一个。",["O"]="把一箱极易碎的遗物安全送到米奈希尔港的考古学家弗拉冈特手中。",["T"]="米奈希尔港的交付"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][255153]=nil end
pfCoA.imported[255153]=true; pfCoA.friendText[255153]=true
pfDB["quests"]["zhCN"][500005]={["D"]="是他们派你来的吗？如果你又是那种混蛋合同经理，那就转身，从哪来回哪去。我已经被糟糕的命令和更糟糕的文件搞得焦头烂额了。$B$B刚从铁炉堡接到一份额外订单。大单子。很突然。他们非但没给我们加派人手，反而把整个伐木队都换掉了。没时间培训，没时间计划，只管完成它。$B$B我落后了，我讨厌落后。如果你使得动斧子，也不怕冷，那正好能帮上忙。我们需要霜松原木，十二根。你可以在附近的林子里找到它们。$B$B这不是白干活。我会确保让你不虚此行。",["O"]="在冷铸营地附近砍伐丹莫罗的树木，带回12根霜松原木。",["T"]="冷铸营地的木材"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][500005]=nil end
pfCoA.imported[500005]=true; pfCoA.friendText[500005]=true
pfDB["quests"]["zhCN"][500006]={["D"]="你看到营地上面那片高地了吗？就是在那里，它带走了最后一个猎人。我们找到了血迹。除此之外，什么也没留下。$B$B他们叫它冰皮兽。一头霜刃豹。体型巨大，悄无声息，而且聪明得让我们设下的陷阱都落了空。它攻击迅猛，只在雪地里留下一片血红，然后就再次消失得无影无踪。$B$B太多人因为追捕它而丧命了。这不再关乎荣誉或狩猎的乐趣。只要它还在那片山岭中潜行，我们就没法在那里工作。我也不想再派我们的人去那冰天雪地里送死了。$B$B如果你愿意冒这个险，那就去吧。但一定要确保你能一击命中。冰皮兽不会给你第二次机会。",["O"]="你的任务是追踪并猎杀盘踞在营地上方冷铸山脊的精英霜刃豹——冰皮兽。",["T"]="不破的冰皮兽"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][500006]=nil end
pfCoA.imported[500006]=true; pfCoA.friendText[500006]=true
pfDB["quests"]["zhCN"][909040]={["D"]="整个行动都靠水运转，而现在废土强盗那群渣滓弄得我们连一滴余水都快没有了。夺回我们的水泵是一回事，但我们的储备已经低到危险的地步。要让加基森保持供水，我们需要更多水，而且要快。$B$B你去收拾那些强盗的同时，顺路到热砂港把这份订单替我送过去。当地的一个搬运工，泽贝尔·斯普利特，应该是我们快速补水的接头人。交给他，他知道该怎么做。",["O"]="把比尔格维兹尔的订单交给热砂港的泽贝尔·斯普利特。",["T"]="紧急措施"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][909040]=nil end
pfCoA.imported[909040]=true; pfCoA.friendText[909040]=true
pfDB["quests"]["zhCN"][967098]={["D"]="前往冬泉谷的麦索瑞尔并消灭深蓝龙族。你必须启用“为了联盟！”才能推进此任务。",["O"]="前往冬泉谷的麦索瑞尔并消灭深蓝龙族。你必须启用“为了联盟！”才能推进此任务。",["T"]="联盟远征：钴蓝清除（高风险）"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][967098]=nil end
pfCoA.imported[967098]=true; pfCoA.friendText[967098]=true
pfDB["quests"]["zhCN"][982258]={["D"]="沙丘躁动不安。$B$B当沙粒升腾并凝聚成形，那不是愤怒，而是警告。当有什么东西打破了平衡，当足迹停留过久，或是鲜血无故流淌，沙漠便会聚拢起来。$B$B你在沙丘上看到的那些移动的生物，并不是你所理解的那种元素生物。那是沙丘对入侵的回应。$B$B去面对其中一个。当它倒下时，它留下的沙子仍会因运动而温热。那就是活化流沙。只取走留下的部分。不要让它散开。不要耽搁。",["O"]="杀死一个狂风漩涡并收集它的活化流沙。",["T"]="活化流沙中的低语"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][982258]=nil end
pfCoA.imported[982258]=true; pfCoA.friendText[982258]=true
pfDB["quests"]["zhCN"][999914]={["D"]="检查尸体后，你发现了巡逻员留下的这份不尽详实的报告。$B$B这份报告应该被送回哨兵岭——档案管理员塞尔诺会想知道发生了什么。",["O"]="将不尽详实的报告交给档案管理员塞尔诺。",["T"]="不尽详实的报告"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][999914]=nil end
pfCoA.imported[999914]=true; pfCoA.friendText[999914]=true
pfDB["quests"]["zhCN"][999933]={["D"]="羊皮纸令人作呕——沾满了唾液和血污。这些文件的作者支离破碎地散落在你四周，已经面目全非。$B$B档案管理员塞尔诺会想看到这份浸满唾液的报告，她会知道这是谁的。",["O"]="将浸满唾液的报告交给档案管理员塞尔诺。",["T"]="浸满唾液的报告"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][999933]=nil end
pfCoA.imported[999933]=true; pfCoA.friendText[999933]=true
pfDB["quests"]["zhCN"][1005664]={["D"]="你好，英雄！我们最近陷入了供应短缺的困境，希望您这样的工匠能帮我们摆脱困境。请帮我们收集10份新鲜的鼠尾鱼。",["O"]="收集10份新鲜的鼠尾鱼。",["T"]="一线之隔：新鲜的鼠尾鱼"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1005664]=nil end
pfCoA.imported[1005664]=true; pfCoA.friendText[1005664]=true
pfDB["quests"]["zhCN"][1038797]={["D"]="你好，英雄！我们最近陷入了供应短缺的困境，希望您这样的工匠能帮我们摆脱困境。请帮我们收集6份卷轴：附魔护腕 - 次级力量。",["O"]="收集6份卷轴：附魔护腕 - 次级力量。",["T"]="补给短缺：卷轴：附魔护腕 - 次级力量"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1038797]=nil end
pfCoA.imported[1038797]=true; pfCoA.friendText[1038797]=true
pfDB["quests"]["zhCN"][1038884]={["D"]="你好，英雄！我们最近陷入了供应短缺的困境，希望您这样的工匠能帮我们摆脱困境。请帮我们收集1份卷轴：附魔武器 - 强效智力。",["O"]="收集1份卷轴：附魔武器 - 强效智力。",["T"]="补给短缺：卷轴：附魔武器 - 强效智力"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1038884]=nil end
pfCoA.imported[1038884]=true; pfCoA.friendText[1038884]=true
pfDB["quests"]["zhCN"][1660004]={["D"]="西蒂斯曾是……一场风暴。她的教义非正统；甚至可说是危险的。许多学生因她离开了教会。$b$b所以当宗教裁判所传唤我作证时，我同意指证她。$b$b我得知她与最亲信的圈子在瀑布上方一座旧庄园里秘密集会。那些集会上，西蒂斯谈论圣光、生命、死亡……$b$b还有暗影的本质。$b$b她的异端思想仍玷污着那片土地。但若你去那里务必小心；她的追随者众多，宗教裁判所从未将他们一网打尽……",["O"]="找到通往瀑布顶端的隐秘小径，直面北郡前任女修道院长的罪孽。",["T"]="引导疯狂的话语"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660004]=nil end
pfCoA.imported[1660004]=true; pfCoA.friendText[1660004]=true
pfDB["quests"]["zhCN"][1660009]={["D"]="我和光辉教徒打交道太多次了，他们一眼就能认出我。但你不同……你是生面孔。$b$b嗯，我觉得这伪装能蒙混过关。准备好了就告诉我，我帮你穿上。不对，不是那样穿，别犯傻。$b$b伪装好后要低调。穿过村庄到对面别引人注意，找到他们所谓的国王。大多数邪教没了强势领袖就会瓦解。$b$b如果这个教派也是如此，你说不定能及时阻止格罗达的儿子丧失理智。",["O"]="准备好伪装时告诉阿拉斯洛尔，潜入辉光镇击杀邪教领袖光辉圣君。",["T"]="光辉圣君"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660009]=nil end
pfCoA.imported[1660009]=true; pfCoA.friendText[1660009]=true
pfDB["quests"]["zhCN"][1660013]={["D"]="所以……你并非自愿前来，而是出于……“利他之心”。<这个词充满轻蔑，仿佛在他眼中这更像弱点而非美德。>$b$b我受誓言约束；不能透露成员信息。你必须向我们的女士、导师与引路人——艾吉娅女士恳求。她会决定如何处置你，以及你是否会重蹈艾丽德娜的命运。$b$b你会在更深处的大厅里找到艾吉娅女士。",["O"]="与艾吉娅女士交谈，向这位秃鹫教派领袖询问萨瑞尔的妹妹艾丽德娜出了什么事。",["T"]="永不归来的姐妹"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660013]=nil end
pfCoA.imported[1660013]=true; pfCoA.friendText[1660013]=true
pfDB["quests"]["zhCN"][1660039]={["D"]="你可曾遇见过那个被放逐者，瑞德娜？$b她就在我们上方的山丘扎营。$b$b上次我与她交谈时，她说了句令我至今难忘的话：$b“比说谎者更拼命维护谎言的，唯有信以为真的愚者。”$b$b那个被称为“圣辉陛下的右手”的家伙就是活生生的例证。他绝非普通追随者；瑞德娜坚称他比其主人更残忍、更专横、更狂热。$b$b若你胆识过人，就在穿越辉光镇时斩杀他，然后向瑞德娜复命。她与他之间……尚有未了之怨。",["O"]="在辉光镇击败圣辉陛下的右手。",["T"]="斩断右手"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660039]=nil end
pfCoA.imported[1660039]=true; pfCoA.friendText[1660039]=true
pfDB["quests"]["zhCN"][1660040]={["D"]="要进藏骨堂？$b$b<精灵怀疑地打量着你，在判断你是否胜任之前先掂量着你的价值。>$b$b有个由脏腑与骸骨拼凑的怪物正在藏骨堂隧道中游窜，饥渴地啃噬着尸体。那些蠢笨的渎神蠕虫不过是它孵化的子嗣。$b$b去杀了那怪物……我敢肯定教团会慷慨奖赏你。",["O"]="在月光藏骨堂击败腐肉衍生体。",["T"]="不安的内脏"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660040]=nil end
pfCoA.imported[1660040]=true; pfCoA.friendText[1660040]=true
pfDB["quests"]["zhCN"][1660042]={["D"]="我们是怪物。但比我们命运更可悲的，是那些游荡在林间原野的野兽——它们困惑而痛苦的悲惨境遇。$b$b曾几何时，我的心或许还会怜悯它们。但我已无怜悯可施。况且，最实际的做法便是将它们彻底终结。$b$b尤其是凯恩家猎犬——那条忠诚的老猎犬。$b$b绕行宅邸，找到它的坟墓，确保它已真正死亡。它绝不会是第一条嗅到主人气息……进而吞噬主人的亡灵獒犬。",["O"]="在庄园后击败凯恩家猎犬。",["T"]="我回家了"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660042]=nil end
pfCoA.imported[1660042]=true; pfCoA.friendText[1660042]=true
pfDB["quests"]["zhCN"][1660052]={["D"]="凿子、锤子、角尺、圆规……这些才是我们石匠工会富余的东西。刀剑、弓弩、法杖、战斧？我们连该握哪头都分不清。而你则不同……$b$b此地东边，亮水湖畔盘踞着一伙亮水叛军，他们公然抗拒黑暗女士的统治；都是些天真愚昧的蠢货，竟以为生者会张开双臂欢迎他们。$b$b我的兄弟也在其中。若等塞弗伦地方法官派出他的死亡杀手，消息必将走漏；我的名誉将受玷污，连带我作为工会会长的完美声望也会蒙尘。$b$b剿灭那些叛军。不留活口。最重要的是——确保我的兄弟无法生还。",["O"]="找到沿亮水湖岸固守的亮水叛军并将其剿灭。",["T"]="清白的名声"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660052]=nil end
pfCoA.imported[1660052]=true; pfCoA.friendText[1660052]=true
pfDB["quests"]["zhCN"][1660054]={["D"]="<看来你是少数愿意聆听女妖布道的好奇之人。>$b$b<或许她有些值得分享的见闻。>",["O"]="暂离喧嚣匆忙，停留片刻，聆听黑暗女祭司阿莎拉的话。",["T"]="稍作停留"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660054]=nil end
pfCoA.imported[1660054]=true; pfCoA.friendText[1660054]=true
pfDB["quests"]["zhCN"][1660056]={["D"]="阿格莉亚·斯帕达夫人是一位饱受岁月摧残的女士。近来她身患多种疾病，只能卧床休养。$b$b唯有一物能缓解她的痛苦：由她的首席炼金师调配的药剂。$b$b我已收集了部分原料，但清单冗长且繁琐。我们仍需艾尔格里斯花瓣、丹卡扎德烈酒浓缩液、南瓜汁和一只鱼人眼球。$b$b去市集转转吧。等您凑齐所有材料，请到夫人的宅邸汇报。我不敢独自上路，但您……您更坚韧果敢，不是吗？",["O"]="在闪金镇市场购买药水原料：艾尔格里斯花瓣、丹卡扎德烈酒浓缩液、南瓜汁和鱼人眼球。",["T"]="阿格莉亚的药"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660056]=nil end
pfCoA.imported[1660056]=true; pfCoA.friendText[1660056]=true
pfDB["quests"]["zhCN"][1660065]={["D"]="请坐，不必拘束。我们俩都有位置。$b$b<老兽人做出欢迎的手势，喃喃自语般低语。>$b$b<或许他有些值得分享的见闻。>",["O"]="暂离喧嚣匆忙，停留片刻，聆听巴加穆尔·天牙的话。",["T"]="稍作停留"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660065]=nil end
pfCoA.imported[1660065]=true; pfCoA.friendText[1660065]=true
pfDB["quests"]["zhCN"][1660070]={["D"]="<这位年长的牛头人符合圣所守护者的描述，据传是她族类中最具智慧的存在之一。>$b$b<或许她有些值得与你分享的见闻。>",["O"]="暂离喧嚣匆忙，停留片刻，聆听阿穆斯·灰眼的话。",["T"]="稍作停留"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660070]=nil end
pfCoA.imported[1660070]=true; pfCoA.friendText[1660070]=true
pfDB["quests"]["zhCN"][1660072]={["D"]="你从秃鹫邪教手中生还，这已充分证明了你的价值。$b$b在我们上方的悬崖之巅，矗立着瑟伦迪翁圣所，瑟伦迪翁哨兵们在那里锤炼自己的意志。$b$b她们会欢迎像你这样的人去挑战她们。这既能让你清醒头脑，或许也能从她们身上学到一二。$b$b去挑战她们的对决，然后向她们的领袖阿德莉娅·铸魂复命。告诉她，我需要她的哨兵们出动应对邪教威胁。",["O"]="与瑟伦迪翁圣所的瑟伦迪翁哨兵交谈，向她们发起决斗以协助训练。",["T"]="瑟伦迪翁的援助"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660072]=nil end
pfCoA.imported[1660072]=true; pfCoA.friendText[1660072]=true
pfDB["quests"]["zhCN"][1660078]={["D"]="当心！这条隧道已经瘫痪好几天了。$b$b我的发明——我亲手打造的自动机械<他在你面前晃着双手，滑稽远多于悲怆>——背叛了我。它们竟敢反抗我！$b$b现在它们攻击任何靠近的生物。已经闹出人命了，更糟的是彻底毁了我的声誉！$b$b别进那条隧道，除非……<侏儒眼中闪过机会主义的光芒>。$b$b仔细看来，你与旁人不同。或许你能从它们手中存活。摧毁它们……没错！进去把它们拆成可复用机械零件带回来给我。",["O"]="击败堵塞卡拉诺斯隧道的失控自动机，从它们的残骸中回收可复用机械零件。",["T"]="罢工的机器人"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660078]=nil end
pfCoA.imported[1660078]=true; pfCoA.friendText[1660078]=true
pfDB["quests"]["zhCN"][1660079]={["D"]="<矮人将一把大口径火枪夹在膝间，用通条在枪管里捅刷：推入，旋转，抽出，直到污垢松动飞溅而出。>$b$b抱歉，没注意到有观众。$b$b有兴趣来几发实弹射击吗？训练假人永远渴望着铅弹；运气好的话，或许能吸引到买家注意。$b$b这些弹药总不会自己卖出去。",["O"]="在卡拉诺斯上方的山脊上对着训练假人测试戈尔纳恩火枪和弹药。",["T"]="实弹演示"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660079]=nil end
pfCoA.imported[1660079]=true; pfCoA.friendText[1660079]=true
pfDB["quests"]["zhCN"][1660080]={["D"]="<矮人一边用铲子奋力上下挖掘，一边低声嘟囔着战争、死者与伪君子。>$b$b<或许他有些值得分享的见闻。>",["O"]="暂离喧嚣匆忙，停留片刻，聆听掘墓人诺努伊德的话。",["T"]="稍作停留"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660080]=nil end
pfCoA.imported[1660080]=true; pfCoA.friendText[1660080]=true
pfDB["quests"]["zhCN"][1660083]={["D"]="在普通难度下击败沃尔津，那个可怕的亡灵巨魔。",["O"]="在普通难度下击败沃尔津，那个可怕的亡灵巨魔。",["T"]="死亡洛阿的意志"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660083]=nil end
pfCoA.imported[1660083]=true; pfCoA.friendText[1660083]=true
pfDB["quests"]["zhCN"][1660084]={["D"]="在普通难度下击败通往彼界之路上的彼岸之蝠、彼岸之蛛和彼岸的嘶鸣者。",["O"]="在普通难度下击败通往彼界之路上的彼岸之蝠、彼岸之蛛和彼岸的嘶鸣者。",["T"]="邪恶家族"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660084]=nil end
pfCoA.imported[1660084]=true; pfCoA.friendText[1660084]=true
pfDB["quests"]["zhCN"][1660085]={["D"]="当你斟酌我们的提议时，请铭记：凡为巢穴献上食粮者，必得巨秃鹫之眷顾。正因如此，艾丽德娜生前的遗物，如今将归属于夺走她性命之人。$b$b<精灵那尖锐的双手——比起同族更似秃鹫之爪——握住你的手掌，将一枚雕纹精美的坠饰放入你掌心。>$b$b此乃艾丽德娜的遗物之一。她的颈饰。随你处置。",["O"]="与萨瑞尔·振翼交谈，将妹妹艾丽德娜的坠饰交给他。",["T"]="艾丽德娜的传家宝"}; if pfDB["quests"]["zhCN-tbc"] then pfDB["quests"]["zhCN-tbc"][1660085]=nil end
pfCoA.imported[1660085]=true; pfCoA.friendText[1660085]=true
