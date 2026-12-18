# pfQuest [Arden定制版]（魔兽世界 3.3.5a 中文增强版）

基于 [Shagu/pfQuest](https://github.com/shagu/pfQuest) 深度定制的 **Conquest of Azeroth (CoA)** / **ArdenWoW** 专用任务地图与中文数据库插件（WoW 3.3.5a），由 **B站魔兽特工** 持续汉化更新与修复（QQ：87862345）。

- **当前版本**：`6.9.5-CoA-zhCN.20`
- **内置任务总量**：`10,500+` 条（覆盖经典旧世、TBC、WLK、Project Ascension、CoA 21 职业、苍白边境、雷文德斯与阿扎尔博览会）
- **内置中文 NPC/怪物词库**：`38,000+` 条（覆盖 ArdenWoW 官网真实可玩单位，并通过 `HM_pfQuest` 接口向姓名板与外部插件统一供数）

## 主要特性
- **完整适配 ArdenWoW 50 任务上限**：原生 1–25 槽与 `COAQLOG` 26–50 扩展槽一体化支持，地图点位、小地图追踪、任务详情、目标进度与鼠标提示全面生效。
- **英文服务端原生中文显示**：支持 `enUS` 客户端连接英文服务端时，自动将任务日志、对话面板、召唤板、追踪栏、地图标点及鼠标提示统一显示为中文，底层保留英文精准匹配。
- **非破坏式增量补丁架构**：所有 CoA / ArdenWoW 增量数据与坐标修正均独立挂载在 `coa/data.xml` 中，不破坏原版基础库。
- **低内存与防卡顿优化**：内置紧凑倒排索引、零污染 `hooksecurefunc` 钩子、低开销轮询与按需性能监控工具（`/pfperf`）。

## 安装方法
1. 完全退出游戏，如有旧版 `Interface\AddOns\pfQuest` 请先备份到 `AddOns` 目录之外。
2. 从 [Releases](../../releases) 下载最新打包压缩包并解压。
3. 确保文件夹名为 **`pfQuest`** 并放入游戏目录 `Interface\AddOns\` 下，目录结构如下：
   ```text
   Interface/AddOns/pfQuest/pfQuest.toc
   ```
4. 启动游戏，在插件列表勾选加载 **pfQuest [Arden定制版]** 即可（原有 `WTF` 配置与任务完成历史无需清除）。

> 建议不同时启用 Questie / Questie-X，以免地图上重叠绘制双份任务图标。

## 常用斜杠命令
- `/db show`：打开 pfQuest 数据库浏览器
- `/pfperf on` / `/pfperf` / `/pfperf off`：开启/查看/关闭帧耗时与 Lua 内存监控
- `/pfcoacn`：手动刷新原生界面中文显示
- `/pfcoascan`：扫描任务日志中未汉化的任务并记录到 SavedVariables

---

## 更新记录（Changelog）

### [v6.9.5-CoA-zhCN.20] - 2026-12-18
- **同步 2026-12-17 服务器更新数据**（`coa/data_arden_20261217.lua`）
  - 新增 **131 条**任务（雷文德斯 59 条、阿扎尔博览会 60 条、飞升 PvP 9 条、贫瘠之地 3 条）、**555 个** NPC 与 **26 个**交互物件完整中文数据。
- **全量任务目标译名一致性修复**（`coa/data_arden_consistency.lua`）
  - 统一 **148 条** CoA 任务（含全部召唤板日常、瘟疫使者诺斯、职业书任务等）的标题、目标、描述与实际怪物/物件/物品中文译名，清理 `[KC] ` 击杀计数前缀。
- **底层重构 50 任务扩展槽一体化支持与零污染挂钩**（`coa/extended_locale.lua`、`quest.lua`、`database.lua`、`map.lua`）
  - 被动只读监听 `COAQLOG` 频道同步第 26–50 号扩展槽任务，与原生 1–25 槽统一管理：26–50 号任务现已完整支持地图/小地图点位、交任务 `?` 图标、隐藏已接 `!`、鼠标提示 `x/y` 进度、等级前缀 `[60]` 与动态缩放着色。
  - 将 `QuestInfo_Display`、`QuestLog_Update`、`QuestLogTitleButton_OnClick`、`WorldMapQuestFrame_OnMouseUp` 全部由全局覆盖改为 `hooksecurefunc`，彻底消除对 `WorldMapFrame` / `QuestLogFrame` 的安全污染。
  - 修复任务日志点击「显示」按钮触发安全函数拦截、任务日志与动作条浮在世界地图上方的问题，改回走原生 `ShowUIPanel(WorldMapFrame)` 并加战斗中保护提示。
- **修复 1.12→3.3.5a 旧地图坐标整体偏移**（`coa/data_wotlk_coords.lua`）
  - 对照客户端 `WorldMapArea.dbc` / `WorldMapOverlay.dbc` 核验全部 65 张旧世与外域地图，为边界发生扩建的**东瘟疫之地（139）**与**暴风城（1519）**旧库基础坐标做一次性精准换算（如奎尔林斯小屋精灵 `51.8,21.7 → 47.0,17.3`、圣光之愿 `81.5,59.7 → 75.5,53.8`），同时保留 CoA 3.3.5a 新坐标不被二次换算。
- **追踪栏、鼠标提示与杂项优化**（`coa/native_locale.lua`、`coa/compat.lua`、`coa/data_arden_locale.lua`、`coa/data_arden_npcs_03.lua`、`updatenotify.lua`、`pfQuest.toc`）
  - 修复追踪栏计数器行被任务目标覆盖、任务名与下方文本行距重叠、弯引号英文被误判为已汉化、随机地下城任务提示不换行等问题；补全召唤板奖励提示与 PvP 计数词条、补全主城动态训练假人中文名。
  - 彻底关闭上游 `shagu.org` 版本更新广播弹窗。
  - 优化插件标题与说明为 `pfQuest [Arden定制版]`，合并说明与更新记录至单一 `README.md`。

### [v6.9.5-CoA-zhCN.19] - 2026-12-16
- 修复 10 项帧率与 GC 性能瓶颈（减少 `SearchQuests` 重复全扫与临时表分配），补全冬幕节新任务与主城训练假人词库。

### [v6.9.5-CoA-zhCN.11 ~ .18] - 2026-12-06 ~ 2026-12-15
- 持续同步 ArdenWoW 任务/NPC/物件更新与召唤板（CallBoardUI）标题/奖励汉化；统一 21 职业、副本名、苍白边境/灰空城/圣风修道院/埃尔德梅恩/影井等新增地名及国服官方 NPC 译名；修复任务日志显示等级切回英文等问题。

### [v6.9.5-CoA-zhCN.6 ~ .10] - 2026-12-03 ~ 2026-12-05
- 同步 CoA v1.5.1+ 任务与 3 张自定义新地图、补全 107 条召唤板周常/日常与 19,911 条 ArdenWoW 全量 NPC 中文词库（总计 37,436+ 条）、修复单位头像框中文显示与 `browser.lua` 报错。

---

## 致谢与协议
- 核心框架基于 [Shagu/pfQuest](https://github.com/shagu/pfQuest)（MIT License，见 [LICENSE](./LICENSE)）。
- 部分 CoA / Ascension 修正与社区数据溯源见 [coa/licenses/NOTICE.txt](./coa/licenses/NOTICE.txt)。
