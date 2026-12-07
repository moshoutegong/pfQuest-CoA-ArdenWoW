# pfQuest-CoA-ArdenWoW（魔兽世界 3.3.5a 中文增强版）

基于 [Shagu/pfQuest](https://github.com/shagu/pfQuest) 深度定制的 **Conquest of Azeroth (CoA v1.5.1+)** / **ArdenWoW** 专用任务地图与中文数据库插件（WoW 3.3.5a）。

- **当前版本**：`6.9.5-CoA-zhCN.10`
- **内置任务总量**：`10,320` 条（覆盖经典旧世、TBC、WLK、Project Ascension、CoA 21 职业及苍白疆域等新地图）
- **内置中文 NPC/怪物词库**：`37,436` 条（覆盖 ArdenWoW 官网 99.87% 真实可玩单位，通过 `HM_pfQuest` 接口统一供 DragonUI 姓名板与外部汉化插件复用）
- **更新记录**：见 [CHANGELOG.md](./CHANGELOG.md) 与 [CoA汉化增强版说明.md](./CoA汉化增强版说明.md)

## 主要特性
- **完整 CoA v1.5.1+ & ArdenWoW 数据支持**：涵盖苍白边境（Pale Reach）、德鲁克萨尔（Druk'Thar）、丹卡扎德（Dun Kazad）等新增区域地图映射、小地图比例尺与精选可接任务。
- **英文服务器原生中文显示**：支持 `enUS` 客户端连接英文服务端时，自动将任务标题、目标、正文、追踪栏、地图标点及鼠标提示统一显示为中文，底层仍保留英文精准匹配不丢追踪。
- **非破坏式增量补丁架构**：所有 CoA v1.5.1+ / ArdenWoW 增量数据与个人覆写层均独立挂载在 `coa/data.xml` 末尾，不破坏原有基础库。
- **低内存与防卡顿优化**：内置紧凑倒排索引、零临时表高频 Hook、轮询降频与按需性能监控工具（`/pfperf`）。

## 安装方法
1. 完全退出游戏，如有旧版 `Interface\AddOns\pfQuest` 请先备份到 `AddOns` 目录之外。
2. 下载本仓库代码（或从 [Releases](../../releases) 下载打包好的压缩包）。
3. 将文件夹重命名为 **`pfQuest`** 后放入游戏目录 `Interface\AddOns\` 下，确保目录结构为：
   ```text
   Interface/AddOns/pfQuest/pfQuest.toc
   ```
4. 启动游戏，勾选加载 **pfQuest** 即可（原有 `WTF` 配置与任务完成历史无需清除）。

> 建议不同时启用 Questie / Questie-X，以免地图上重叠绘制双份任务图标。

## 常用斜杠命令
- `/db show`：打开 pfQuest 数据库浏览器
- `/pfperf on` / `/pfperf` / `/pfperf off`：开启/查看/关闭帧耗时与 Lua 内存监控
- `/pfcoacn`：手动刷新原生界面中文显示
- `/pfcoascan`：扫描任务日志中未汉化的任务并记录到 SavedVariables

## 致谢与协议
- 核心框架基于 [Shagu/pfQuest](https://github.com/shagu/pfQuest)（MIT License，见 [LICENSE](./LICENSE)）。
- 部分 CoA / Ascension 修正与社区数据溯源见 [coa/licenses/NOTICE.txt](./coa/licenses/NOTICE.txt)。
