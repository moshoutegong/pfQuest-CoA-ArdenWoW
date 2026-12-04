# pfQuest CoA 中文增强版说明

- **适用版本**：魔兽世界 3.3.5a（Conquest of Azeroth / Project Ascension / ArdenWoW）
- **当前版本**：`6.9.5-CoA-zhCN.8`
- **基础框架**：基于 [Shagu/pfQuest](https://github.com/shagu/pfQuest) 6.9.5 扩展

## 版本特性

1. **CoA v1.5.1+ 与 ArdenWoW 数据库集成**
   - 整合经典旧世、TBC、WLK、Project Ascension 与 CoA 自定义数据（优先级 `CoA > Ascension > WotLK`），无需同时安装 Questie-X 即可独立使用。
   - 已收录 **10,320 条**任务与 **37,436 条**中文 NPC/怪物词条（覆盖 ArdenWoW 官网 99.87% 真实可玩单位），支持苍白疆域（Pale Reach）、德鲁克萨（Druk'Thar）、丹卡扎德（Dun Kazad）等新增区域地图映射与小地图比例尺。
   - 精选补录 ArdenWoW 线上可接任务，并基于真实坐标为新增区域及飞升任务补充目标怪物与物件标点。

2. **英文服务端中文显示**
   - 在 `enUS` 客户端连接英文服务器环境下，自动将任务标题、目标、正文、追踪栏、地图标点及鼠标提示统一显示为简体中文。
   - 底层保留英文原始键值与任务 ID 精准识别，支持同名多 ID 任务区分，不破坏服务端进度追踪。
   - 保留 `HM_pfQuest` 中文查询接口兼容，兼容扩展任务日志（26–50 号槽位）。

3. **稳定性与性能优化**
   - 采用非破坏式增量补丁挂载在 `coa/data.xml` 末尾，不改动原有基础库文件，预留 `coa/data_local_custom*.lua` 供后续独立维护。
   - 修复地图节点悬停提示框 `this` 指向异常、登录后中英文点位初始化竞态，以及 ArdenWoW 原生 50 任务上限在超过 40 行时的扫描截断问题。
   - 内置紧凑倒排索引、零临时表高频 Hook、轮询降频优化与按需性能统计工具（`/pfperf`）。

## 安装方法

1. 完全退出游戏，如有旧版 `Interface/AddOns/pfQuest`，请先备份到 `AddOns` 目录之外。
2. 将本插件文件夹重命名为 `pfQuest` 并放入 `Interface/AddOns/`，确保最终路径为 `Interface/AddOns/pfQuest/pfQuest.toc`。
3. 原有 `WTF` 配置与任务完成历史可直接沿用，无需清空。
4. 建议仅启用一套任务地图插件，避免与其他任务插件同时在地图上重复绘制图标。

## 常用命令

- `/db show`：打开 pfQuest 数据库浏览器
- `/pfperf on` / `/pfperf` / `/pfperf off`：开启、查看或关闭帧耗时与 Lua 内存统计
- `/pfcoacn`：手动刷新原生界面中文显示
- `/pfcoascan`：扫描任务日志中尚未汉化的任务并记录

## 详细更新记录

各版本具体新增与修复条目请查看 [CHANGELOG.md](./CHANGELOG.md)。
