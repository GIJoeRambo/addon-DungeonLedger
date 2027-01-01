## Native satellite maps

- Satellite mode exclusively uses numeric Blizzard texture IDs, preserving per-tile UV and layer data. Missing native floors explicitly report unavailable instead of silently showing parchment or bundled art. Source audit: 85 of 95 distinct listed floors have minimap tile data; client texture availability unverified.

## Dual map modes

- Import pinned Routes floor, tile and route data; switch satellite and native parchment with matching route coordinates. Legacy parchment fallback retained. Custom artwork not copied; client validation pending.

## Model viewer docking and drag lock

- Join the two outer borders at their seven-unit outsets; lock drag to the dominant axis after a five-unit threshold until release.

## Refine encounter model viewer

- Restore native 3D detail portrait; share main window border; use boss name as title; add vertical model panning when supported.

## Encounter model viewer

- Clicking an encounter opens a reusable native full-body model side panel. Restore the detail portrait to native 2D; hide viewer on navigation and window close. Client camera behavior requires validation.

## Reduce duplicate catalogue loading

- Load validated generated catalogue first and skip legacy catalogue allocation when available. Retain auxiliary source tables for compatibility. CI publishes the validated snapshot.

## Database build validation

- Add automated Lua snapshot build and retain matched NPC metadata for alias-resolved bosses.

## Database refactor foundation

- Add stable-ID lookup provider and offline catalogue builder. Preserve runtime adapter fallback until generated data is validated.

## Boss portrait fallback correction

- Allow valid display IDs to override custom icons, resolve legacy boss metadata through explicit aliases, and mask fallback portraits. No guessed display IDs.

## Remove bundled boss portraits

- Remove numeric static portrait assets and use native question-mark fallback. Preserve special icons and other art.

## Native generated 2D portraits

- Prefer SetPortraitTextureFromCreatureDisplayID for eligible bosses, use native texture masks, retain bundled fallback. Stop creating 3D portrait frames in UI. Client output verification pending.

## Experimental circular model viewport

- Simulate circular boss portraits with reusable opaque corner strips, synchronized with card selection colors. Raise portrait decorations above model and mask. Map markers retain rectangular models because map backgrounds are not solid. Client verification pending.

## Model highlight layering

- Raise model frames above card selection layers. Circular model clipping remains unsupported by the current texture mask approach; verify frame ordering in client.

## Model portrait visual test

- Enlarge model viewport by 15% and hide underlying static portrait on successful model setup. Keep fallback on explicit failure. Circular clipping is not implemented; PlayerModel is not a maskable texture.

## Experimental client model portraits

- Reuse PlayerModel frames for eligible boss display IDs, retain static texture underneath and preserve custom icons. Client framing and layer verification pending.

## Resource service foundation

- Centralize texture resolution, item icons, portrait and cover selection, map assets and texture fallback. Preserve bundled art and existing visual layout pending client validation.

## Native minimap pilot

- Ragefire Chasm uses native client texture IDs, matching Routes 1.8.3 route and boss coordinates. Other pages retain existing art. In-game verification pending.

## Persistent localization scan policy

- Scan once per character and locale, then use saved data. `/dl locale refresh` explicitly retries missing NPC and quest names. No automatic daily scan or quest-log capture outside a scan.

## Client localization service

- Centralize boss and quest localization, cache client names per language, bounded NPC lookup retries and quest event capture. Existing static translations remain fallback. Client verification pending.

## Card pixel alignment

- Replace overlapping silhouettes with independent border and interior spans, snapped to common absolute physical-pixel bounds. Refresh on show and resize. Client rendering verification pending.

## Unified card styling

- All gallery, encounter, loot, quest, quest-step and reward cards inherit UI.Style.card through UI.Card. Preserve per-feature content and state colors. Shared physical-pixel outline; client verification pending.

## Feature UI migration

- Route map marker and overlay, detail portrait, quest location button, minimap launcher and repeated inset/grid layout through shared components. Keep event and feature callbacks in UI.lua. Client verification pending.

## Composite UI widgets

- Extract gallery, encounter, loot, quest and reward widgets, tabs, input and grid layout into the shared component module. Preserve page data and existing layout parameters. Client verification pending.

## Shared UI components

- Extract existing native UI primitives, window controls, scroll views, card rendering and shared colors into UI/Components.lua. Preserve existing layouts and callbacks; client verification pending.

## Data integration update

- Load quest maps, chains, rewards and shareability before applying the supplied journal updates, then adapt the final database. Reference event registrations are suppressed.
- Resolve portrait NPC IDs and retain exclusive/shared loot provenance. Client verification pending.

## DungeonJournal data integration (alpha)

- Use supplied dungeon and three raid pages, including shared loot; preserve unmatched legacy raids. Match reference rates only by NPC and item ID. No client test yet.

# 更新日志

## 0.5.0 UI follow-up

- Compact gallery cards from 166 to 104 pixels and crop cover textures more tightly; original assets unchanged.
- Reduce detail banner height and expand encounter and loot scroll areas.
- Explicitly anchor scroll children and protect optional item-cache lookups and icon rendering so offline loot rows can render without cached item information.
- Client rendering and the reported empty-loot issue still require in-game verification.

## 0.4.3-ui-alpha

- 目录改为双列宽幅封面，副本名和等级分别放在左上与左下。返回时保留目录滚动位置。
- 27 个目录条目优先读取本地 ForeverDungeonJournal 封面，缺图时显示原生封面或深色底板。

## 0.4.2-data-alpha

- 以离线目录替代 Encounter Journal 扫描，导入 43 个副本条目、323 条首领记录和 6,116 条掉落关联。支持中英文副本名、等级、已核对的原生封面、首领模型头像和数据库参考掉率。
- 目录可在客户端手册 API 缺失时加载。掉率和掉落记录缺失时有独立提示。
- Lua 语法及离线数据检查通过。验证中英文目录、分类、分区、首领及物品 ID 唯一性、领主大厅掉落和未知掉率。当前 1,400 条关联缺少掉率，70 条首领记录缺少已导入掉落，10 个目录条目有原生封面。实机渲染待验收。

## 0.4.1-alpha

- 将运行计时统一到 `D.elapsed`。在副本内运行时读取当前时间，离开时记录最后在本时间，已有结束时间优先。返回同一次运行时继续按进入时间计时，包含离开期间。
- 迷你窗口的周期刷新只作用于自己的计时摘要，避免每秒重绘完整窗口的掉落列表。
- 增加需求、来源调查与验收记录。详情布局待讨论，数据覆盖和素材待实机验证。
- Fengari 语法检查通过，模拟事件覆盖计时越过 8 秒、离本停住、重返同一实例不增加进入次数、手动结束后固定。客户端启动与实际事件投递待验收。

## 0.4.0-ui-alpha

- 增加以 Encounter Journal API 为数据源的目录与详情原型。

## 0.3.1

- 移除可疑战斗日志注册，调整启动与窗口管理。用户确认该版本能够在 Forever 启动。

## 0.5.0-ui-alpha
- Preserve the supplied catalogue unchanged (34 dungeon entries, 9 raids, 323 encounters, 6116 loot associations).
- Use bundled cover art, static portrait index, and supplied theme data in two-level journal UI.
- Missing portraits use a question-mark icon; missing drop rates remain unknown. Some cover art relies on client textures or a generic raid icon.
- Reference map, route, quest and other modules are retained but not loaded. No new combat events.
- Client runtime verification pending. Existing income tracker remains experimental.
