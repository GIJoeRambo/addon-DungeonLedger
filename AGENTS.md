# DungeonLedger 开发说明

- 目标客户端为 Forever 1.60.1 Build 71619，TOC Interface 16001。以本地客户端与参考插件的实际行为为依据。
- 优先事件驱动。仅可见且运行中的计时需要周期更新。测试每个新增事件，禁止直接恢复 `COMBAT_LOG_EVENT_UNFILTERED`。
- 保存角色数据时兼容旧存档。以稳定 ID 连接数据，分别记录地图 ID、UI 地图 ID、手册 ID、遭遇 ID、NPC ID 和物品 ID。名称用于展示，本地化缺口可回退为英文。
- 重大架构或 UI 变更先与用户讨论。维护 README、REQUIREMENTS、AGENTS 和 CHANGELOG。

## 源码与兼容性调查

- `Core.lua` 当前兼管注册、实例切换、历史和收益。实例判定键来自地图与难度，能识别连续访问同一区域，却无法区分同地图同难度的重置。换图会为旧记录设置 `finished`，该字段无法独立证明已通关。余额增加会计入金币，拾取消息只识别部分本地化格式，不能当作准确收益。首领计数来自 `ENCOUNTER_END` 成功事件，尚无稳定映射、去重及通关判定。
- `Journal.lua` 从离线 `Data/Catalogue.lua` 读取副本、首领与掉落。数据导入脚本、固定来源与许可见 [THIRD_PARTY.md](THIRD_PARTY.md)。`UI.lua` 保持两级导航、滚动和提示，窗口尚缺完整缩放和独立大小记忆。
- 本地 `Wow.exe` 文件版本为 1.60.1.71619。v0.3 警告位置只指向 `pcall`，现有本地 taint 日志找不到 DungeonLedger 条目。v0.3.1 的成功启动来自用户验收。本次调查未运行游戏客户端。

## 来源调查

- ExehnTV 的 ForeverDungeonJournal 4.0.3 使用自带表。`Data/Dungeons.lua` 包含副本等级、首领、掉落及任务奖励。首领掉落条目通常以物品 ID、名称、部位、品质开始，例如 Hall of Thanes 的第 4 列是品质，不能当作掉率。`Data/SharedLoot.lua` 与 `Data/RouteDrops.lua` 是后续来源核对入口。`UI/ThemeData.lua` 定义封面及裁切，混用原生贴图和插件自带 BLP。`Core/Journal.lua` 的 `MakeHomeDungeonCard` 使用宽幅封面卡片和遮罩，详情使用首领列表与掉落区。`Systems/BakedPortraits.lua` 使用自带 NPC 头像，源码也有原生显示模型路径。项目发布页标注 All Rights Reserved，未取得源码、资源或整包数据库的复用授权。[DungeonJournal 发布页](https://www.curseforge.com/wow/addons/dungeonjournal/files/all?gameVersionTypeId=88568)
- ForeverDungeonRoutes 1.8.3 的 `Data/Dungeons.lua` 包含实例、等级、简中名称和楼层。`Data/Floors.lua` 定义原生拼图和世界范围，`Data/Pictures.lua` 定义自制地图、裁切及仿射坐标。`Data/DefaultRoutes.lua` 记录推荐路径和首领位置及部分来源，`Data/Quests.lua`、`Data/Entrances.lua`、`Data/Rooms.lua` 是后续核对点。`Data/Encounters.lua` 提供遭遇 ID 别名和本地化。`Core.lua` 同时接收 `ENCOUNTER_END` 与 `BOSS_KILL`，`Routes.lua` 处理进度与重置。这里只将它作为逐项客户端验证的线索。源码为 GPL-3.0-or-later，其地图署名文件明确部分地图另有授权。[Forever Dungeon Routes 发布页](https://www.curseforge.com/wow/addons/forever-dungeon-routes)
- 同名的 lemillermicrosoft 项目使用客户端手册，是旧 README 引用的 API 参考，与 ExehnTV 的本地手册数据库是两个项目。[客户端手册参考](https://github.com/lemillermicrosoft/ForeverDungeonJournal)
- 本地 ForeverLevelingBiS v1.24.0 的 TOC 同样标注 All Rights Reserved。其 `pct` 可作为排查来源的线索，建立掉率前须核对授权和数值含义。Forever 客户端和可授权的数据集是后续核实入口。[forever-db 数据说明](https://github.com/foreverfraddons/forever-db)

## 建议架构

先维持现有入口。经讨论确认后，引入有来源标记的静态数据层和独立的客户端 API 适配层，由两级 UI 读取统一数据。统计层随后拆分为运行生命周期和事件采集，保留旧存档读取路径。地图层待布局确认后接入，只读楼层、路径和进度数据。首批验证可用一个经典地下城和一个 Forever 新增地下城，覆盖原生封面、首领别名、物品缓存及缺失掉率。


## Encounter model viewer

Click a real boss row to open the attached native PlayerModel viewer. It closes on navigation or main-window hide; missing display IDs show an unavailable message. Rotation is active only while dragging; zoom uses the client model scale. Client validation pending.
