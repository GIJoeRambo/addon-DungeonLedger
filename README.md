# DungeonLedger · 副本日志

面向 World of Warcraft Forever 1.60.1（Build 71619，TOC 16001）的轻量副本手册与角色日志。当前版本为界面原型。

- 已在 `_forever_/Interface/AddOns/DungeonLedger` 的开发副本中更新。若游戏已开，请退出再启动，使客户端读取新增的 TOC 数据文件。手动安装时，将目录放在该位置，并保留 `WTF` 下的角色存档。
- `/dl` 打开双列封面目录。当前含 34 个地下城、9 个团队副本、323 条首领记录和 6,116 条首领与掉落关联。27 个条目优先显示本地 ForeverDungeonJournal 的封面。素材不可用时显示原生贴图或深色底板，仍可按名称和等级浏览。
- 掉落来自 ForeverDB，列表仅展示已导入的关联。掉率缺失表示未知。原生物品缓存就绪后会显示客户端名称、品质和图标。团队副本分类包含参考数据列出的尚未开放条目。
- `/dlmini` 打开旧版迷你摘要。金币字段目前来自余额变化，仅适合调试。物品字段来自拾取聊天消息，背包入账与金币归因仍需实现。
- 小地图按钮左键打开完整窗口，右键打开迷你窗口。数据和窗口位置按角色保存。

需求与阶段边界见 [REQUIREMENTS.md](REQUIREMENTS.md)，数据来源见 [THIRD_PARTY.md](THIRD_PARTY.md)，版本变更见 [CHANGELOG.md](CHANGELOG.md)。


## Encounter model viewer

Click a real boss row to open the attached native PlayerModel viewer. It closes on navigation or main-window hide; missing display IDs show an unavailable message. Rotation is active only while dragging; zoom uses the client model scale. Client validation pending.
