# Database build

The runtime database provider indexes stable dungeon keys, encounter IDs and NPC IDs.
Encounter and NPC lookups return lists because wings and encounters can overlap.
The existing catalogue shape and saved-variable keys remain unchanged.

Run from the repository root with Lua 5.1 or newer:

    lua tools/build-database.lua

This executes the existing data-only import sequence and writes Data/GeneratedCatalogue.lua.
The generated snapshot is optional until validated; the checked-in placeholder uses the existing adapter.
The current TOC still loads source tables because quest and other auxiliary consumers may depend on them.
Do not remove source tables until those dependencies have been audited.
No new data sources or guessed IDs are introduced.
