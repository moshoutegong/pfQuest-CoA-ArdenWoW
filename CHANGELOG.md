# 更新记录（Changelog）

## [v6.9.5-CoA-zhCN.10] - 2026-12-05

### 召唤板周常与日常任务全量中文补全
- **新增全部 107 条缺失的召唤板（Callboard）周常与日常任务完整汉化**（`coa/data_local_custom.lua`、`coa/data_local_custom_locale.lua`、`coa/data.xml`）
  - 补全全部 7 个世界首领周常（`艾泽拉斯的威胁：卡扎克 / 泰拉尔 / 艾索雷葛斯 / 瑟提斯 / 阿塔祖尔 / 索格斯之意志 / 科里姆·雪墓`），完整包含标题（`T`）、目标（`O`）与任务剧情描述（`D`），并为已有真实坐标的 4 位世界首领（`14471` 瑟提斯、`6109` 艾索雷葛斯、`12397` 卡扎克、`14890` 泰拉尔）及 `战斗的召唤：世界首领` 关联真实地图首领点位。
  - 同步补全 `Ascension (PvE)` 其余 8 条、`Ascension (PvP)` 1 条（`城市攻防：雷霆崖之战`）、`Ascension` 声望/入侵系列 4 条、`Ascension (Profession)` 专业召唤板 33 条及 `Ascension (High-Risk)` 血腥远征系列 54 条，所有物品名、子区域名与怪物名均与 `pfQuest` 原版中文保持 100% 一致。
  - 全量以非破坏式自定义补丁挂载至 `coa/data.xml` 末尾，UTF-8 无 BOM，自动跳过 `REUSE` 占位条目。

---

## [v6.9.5-CoA-zhCN.9] - 2026-12-04

### 单位头像框中文显示修复
- **修复目标/焦点/目标的目标/焦点的目标与 Boss 头像框仍显示英文的问题**（`coa/native_locale.lua`）
  - 修正 WoW 3.3.5a 原生头像框名字控件名（由错误的 `TargetFrameTextureFrameNameText` 等改为实际的 `TargetFrameTextureFrameName`、`FocusFrameTextureFrameName`、`TargetFrameToTTextureFrameName`、`FocusFrameToTTextureFrameName`），同时兼容旧名兜底。
  - 新增 `Boss1TargetFrameTextureFrameName` ～ `Boss4TargetFrameTextureFrameName` 汉化并监听 `INSTANCE_ENCOUNTER_ENGAGE_UNIT`。
  - 增加安全 `hooksecurefunc("UnitFrame_Update", ...)` 钩子（仅改 FontString 文本、零污染），切目标同帧显示中文且不再被刷新回滚英文。
  - 暴露 `pfCoA.nativeLocale.unitChineseName` 接口供 [DragonUI-Arden](https://github.com/moshoutegong/DragonUI-Arden) 独立 ToT 框与 Boss 框直接复用。

---

## [v6.9.5-CoA-zhCN.8] - 2026-12-04

### 全量 NPC / 怪物中文词库补全
- **新增 ArdenWoW 全量 NPC/怪物中文名补丁**（`coa/data_arden_npcs_01.lua` ～ `03.lua`、`coa/data.xml`）
  - 基于 ArdenWoW 官网数据库深度同步（39,745 / 39,797，覆盖率 99.87%），排除服务器不可见触发器/Dummy/测试占位后，以非破坏式增量方式新增 **19,911 条**真实 NPC、怪物、首领与召唤物/宠物中英文词条，**0 覆盖**既有中文译名。
  - 补全后 `pfQuest` 内置中文 NPC/怪物总数达到 **37,436 条**，通过 `HM_pfQuest:GetUnitCN` / `UnitToCN` 的 O(1) 哈希倒排索引向 [DragonUI-Arden](https://github.com/moshoutegong/DragonUI-Arden) 姓名板与黑猫汉化统一供数，确保地图标点、任务追踪、鼠标提示与头顶血条译名 100% 一致。
  - 仅写入 `pfDB["units"]["enUS"]` / `zhCN` 字符串并同步清空对应 `-tbc` 遮蔽键位，**不写入 `pfDB["units"]["data"]`**，避免增加地图标点扫描与运行期帧率开销；总计拆分为 3 个独立文件（共 0.92 MB，无临时子表直写，UTF-8 无 BOM）。

---

## [v6.9.5-CoA-zhCN.7] - 2026-12-04

### 界面与任务汉化增强
- **启用并补全 `pfQuest` 插件简体中文界面**（`locales.lua`、`map.lua`）
  - 适配 `enUS` 客户端：当 `GetLocale()` 无对应语种表时默认启用内置 `zhCN` 界面词库，补齐原版约 20 条缺失的设置项与提示词条（包括设置面板、小地图图标提示、任务日志按钮与世界地图下拉菜单）。
  - 修复 `map.lua` 中探索触发点在中文界面下硬编码比对 `"Trigger"` 导致不显示“探索”的问题。
- **修复苍白海岸等新任务进度目标不汉化的问题**（`coa/compat.lua`、`coa/native_locale.lua`、`coa/data_arden_locale.lua`）
  - 扩展 `pfCoA.TranslateObjective` 匹配规则，同时兼容中文全角冒号 `：`、半角冒号 `:`、末尾 `(完成)` 后缀及悬浮框 `×数量` 格式，全面生效 `pfCoA.textZh` 中的自定义事件目标翻译（如 `找到十字军`、`焚烧尸体`、`击败圣风新兵`、`照料受伤的士兵`、`发现加尔代恩村` 等）。
  - 补齐无计数器完成句目标行（如 `Travel to Kharanos ... (完成)`、`Return to Aralia ... (完成)`）自动回退对应任务中文目标的逻辑。
  - 补充 20 条常见战场/竞技场/地下城日常目标短语中文（如 `Victory in Battleground` → `战场获胜`）。
- **新增大地图/追踪栏完成交付提示汉化**（`coa/native_locale.lua`）
  - Hook `GetQuestLogCompletionText`，自动汉化 DragonUI 大地图右侧任务列表、追踪栏与原生界面中已完成任务的英文交付提示（如 `Report to Lieutenant Frieren`、`Return to ...`、`Speak with ...`）。
- **新增任务超链接鼠标悬停弹窗汉化**（`coa/native_locale.lua`）
  - Hook `GameTooltip` / `ItemRefTooltip` 的 `SetHyperlink("quest:...")`，自动将悬停弹窗中的任务标题、目标描述及 `- 要求×数量` 列表替换为中文。

### 问题修复
- **修复 `browser.lua` 触发 `GameTooltip:SetOwner(): Can't set owner to self` 报错**（`browser.lua`）
  - 修复 `pfBrowserIcon`（小地图图标）、`ResultButtonEnter` 与 `ShowTooltip` 回调依赖全局 `this` 的 WoW 3.3.5a 兼容性缺陷，改为优先使用参数 `self` 并防御 `owner == GameTooltip`，同时修正 `ANCHOR_BOTTOMLEFT` 漏加引号的问题。

---

## [v6.9.5-CoA-zhCN.6] - 2026-12-03

> 适配 **Conquest of Azeroth (CoA v1.5.1+)** 与 **ArdenWoW (WoW 3.3.5a)** 服务器。本次所有数据扩展均以非破坏式增量补丁挂载在 `coa/data.xml` 末尾，不改动原有基础库 `db/` 与 `coa/data_01..46.lua`。

### 新增内容
- **同步 CoA v1.5.1+ 最新任务与实体数据**（`coa/data_coa_v151.lua`、`coa/data_coa_v151_locale.lua`）
  - 新增 **617 条** CoA 任务（覆盖苍白疆域 Pale Reach 等新区域），修补 **57 条**既有任务结构数据。
  - 新增 **316 个** NPC、**67 个** 交互物件、**122 件** 物品及对应中英文词条。
  - 新增 **103 条**任务追踪栏目标短语中文映射（`pfCoA.textZh`）。
  - 注册 **3 张 CoA 新增自定义地图**（苍白疆域 `2063↔10302`、德鲁克萨 `2064↔10292`、丹卡扎德 `2067↔10306`）的地图 ID 映射与小地图参数，并补齐 **118 张**副本/区域小地图比例尺。
- **精选补录 ArdenWoW 线上可接任务**（`coa/data_arden_curated.lua`、`coa/data_arden_locale.lua`）
  - 对照 ArdenWoW 官方数据库全量 10,695 条任务，排除原版九大职业废弃任务（CoA 为 21 自定义职业）及测试/占位条目后，精选新增 **84 条**可接任务（希尔斯布莱德丘陵 59 条、塔纳利斯 15 条、黑石岩窟 4 条、荆棘谷 3 条、苍白疆域 3 条），同步补充 **34 个** NPC 与 **36 件**物品及真实掉落来源。
  - 更新后插件内置任务总量达到 **10,320 条**。
- **补全飞升/新地图任务怪物与物件地图标点**（`coa/data_arden_objpins.lua`）
  - 基于真实坐标库，为 **23 条**任务（希尔斯布莱德/奥特兰克 18 条、塔纳利斯 1 条、苍白疆域新地图 4 条）关联目标怪物/物件/物品 `obj` 索引，打开大地图与小地图即可直接定位刷怪与采集区域。
- **预留本地自定义覆写层**（`coa/data_local_custom.lua`、`coa/data_local_custom_locale.lua`）
  - 支持后续脱离原版数据文件独立新增/修订任务、NPC、物件、坐标与汉化。

### 汉化补全与一致性修正
- 补全本地原有 **27 条**可玩任务的中文标题、目标与任务正文，以及 **23 个** WLK 副本区域中文地名。
- 修正 2 个希尔斯布莱德经典首领 NPC 的漏译名（`2473 格拉尼斯塔德`、`2474 库德罗斯`）。
- 统一所有新增任务在标题、目标、正文、NPC/物件/物品名与追踪栏之间的中文译名，排查并清理西班牙语残留与机翻漂移。

### 问题修复
- **适配 ArdenWoW 50 个同时任务上限**（`quest.lua`、`tracker.lua`、`coa/extended_locale.lua`）
  - 解除 `quest.lua` 与 `tracker.lua` 中写死的 `1..40` 任务日志行循环上限，改为动态读取 `GetNumQuestLogEntries()` 的实际总行数，避免任务数量超过 25 个后第 41 行起的任务不显示地图点位或漏出追踪。
  - 将 `tracker.lua` 的追踪按钮上限从 `25` 提升至 `50`。
  - 优化 `coa/extended_locale.lua` 扩展任务列表标题的汉化查询，优先读取条目任务 ID 并回退查词库，免点击即可直接显示中文标题。
- **修复登录后部分地图任务点位仍显示英文的竞态 Bug**（`quest.lua`、`coa/compat.lua`）
  - 修复 `quest.lua` 在 `pfCoA.ApplyChinese()` 切换中文前抢先扫描任务日志导致个别任务点位滞留英文的问题。
  - 新增 `pfCoA.chineseApplied` 就绪门控，并在 `ApplyChinese()` 完成后触发 `pfQuest:ResetAll()`（同步清空 `pfQuest.queue`），彻底消除中英文混显。

### 性能与校验
- 所有新增 `.lua` / `.xml` 均保存为 **UTF-8 无 BOM**，通过 WoW 3.3.5a Lua 5.1 语法与 XML 校验。
- 新增静态数据仅占总表量的 **+1.75%**（0.98 MB / 约 1.02 万表），**零新增 `OnUpdate` 循环与运行时临时表分配**，保留全部既有防卡顿优化（游戏内可通过 `/pfperf on` 与 `/pfperf` 自检帧耗时与 Lua 内存）。

---

## 历史版本（v6.9.5-CoA-zhCN.1 ~ .5）
详见 [CoA汉化增强版说明.md](./CoA汉化增强版说明.md)。
