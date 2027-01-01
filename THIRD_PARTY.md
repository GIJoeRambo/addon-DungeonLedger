# 目录数据来源

`Data/Catalogue.lua` 是 GPL-3.0-only 数据文件，完整许可和上游署名位于 [Data](Data)。游戏名称、贴图和模型属于 Blizzard Entertainment。

- Checkov23 的 Forever Dungeon Routes 1.8.3（GPL-3.0-or-later）提供副本地图 ID、分区、等级、首领遭遇 ID、中英文名称和模型 ID。使用 `Data/Dungeons.lua`、`Data/Encounters.lua` 和 `Data/BossPictures.lua` 的字段生成精简目录。[Forever Dungeon Routes](https://github.com/Checkov23/ForeverDungeonRoutes)
- ForeverDB 2027-01-01 提供 NPC、物品和掉落关联，固定于提交 `d163f7196d83ddd47aa3e2378a27af795763dbad`。导入器只保留匹配到首领的武器、护甲和配方。同名 NPC 有歧义时跳过。`drop` 的万分数换算为百分数，上游以零表示未知。来源包含多类记录和版本，所显示数值为数据库参考值。上游标准包按物品限制了来源数量，导入结果也受此限制。[ForeverDB 固定版本](https://github.com/foreverfraddons/forever-db/tree/d163f7196d83ddd47aa3e2378a27af795763dbad)
- 感谢 Drop Tables contributors。他们的署名与许可和 ForeverDB 的其他上游来源一并保存在 [Data/LICENSE-DATA.txt](Data/LICENSE-DATA.txt)。[Drop Tables](https://github.com/valcheffnet/DropTables)

使用附带的 [Lua 导入脚本](tools/import-catalogue.lua) 重建目录。第一个参数指向上述 Routes 版本的 `Data`，第二个参数指向上述 ForeverDB 提交的 `ForeverDB`，第三个参数为 `Data/Catalogue.lua`。数据文件随插件直接加载。源插件及导入器只在开发重建数据时使用。

目录封面可读取本机安装的 ExehnTV ForeverDungeonJournal 的 `Media` 路径。贴图留在原安装目录，DungeonLedger 的目录数据独立加载。[DungeonJournal](https://www.curseforge.com/wow/addons/dungeonjournal)


Map data: ForeverDungeonRoutes commit 0f60135f3a877b48b5830722276c7ac119e088fc (GPL-3.0-or-later). Upstream route attribution retained in source headers. Picture metadata only; no separately licensed artwork copied.
