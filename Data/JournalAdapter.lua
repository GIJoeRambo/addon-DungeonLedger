-- DungeonJournal is authoritative for supplied pages; legacy catalogue supplies metadata and verified matching rates.
local _, D = ...
if D.generatedCatalogue then D.catalogue=D.generatedCatalogue; D.generatedCatalogue=nil; return end
local old = D.catalogue
local byName = {}
for _, d in ipairs(old) do byName[d.name] = d end
local aliases = {
 ["Hall of Thanes"]="The Hall of Thanes", ["The Deadmines"]="Deadmines",
 ["The Stockade"]="Stormwind Stockade", ["Shaper's Terrace"]="The Shaper's Terrace",
 ["Stratholme: Living"]="Stratholme", ["Stratholme: Undead"]="Stratholme",
 ["Barrow Deeps"]="The Barrow Deeps",
}
local function copy(t)
 local n={} for k,v in pairs(t or {}) do n[k]=v end return n
end
local function localized(lang, kind, name)
 local l=D.ContentLocales and D.ContentLocales[lang]
 local v=l and l[kind] and l[kind][name]
 return type(v)=="table" and v.name or v
end
local result, used = {}, {}
for _, name in ipairs(D.ORDER or {}) do
 local raw=D.DB[name]
 if raw then
  local prior=byName[aliases[name] or name]
  local d=copy(prior)
  if prior then used[prior]=true end
  d.name=name
  d.nameCN=localized("zhCN","dungeons",name) or d.nameCN
  d.nameTW=localized("zhTW","dungeons",name) or d.nameTW
  d.key=d.key or name
  if name=="Stratholme: Undead" then d.key="stratholme_undead"; d.nameCN="斯坦索姆：亡灵区"; d.nameTW="斯坦索姆：亡靈區"
  elseif name=="Stratholme: Living" then d.nameCN="斯坦索姆：血色区"; d.nameTW="斯坦索姆：血色區" end
  local lo,hi=tostring(raw.level or ""):match("(%d+)%D+(%d+)")
  d.minLevel=tonumber(lo) or tonumber(raw.level) or d.minLevel
  d.maxLevel=tonumber(hi) or tonumber(raw.level) or d.maxLevel
  d.raid=raw.raidPage==true or d.raid
  d.quests=raw.quests or {}; d.source="DungeonJournal"; d.raw=raw; d.bosses={}
  local oldBosses={}
  for _, b in ipairs(prior and prior.bosses or {}) do oldBosses[b.name]=b end
  for _, b in ipairs(raw.bosses or {}) do
   local match=oldBosses[b.name]
   if not match then
    for _,alias in ipairs(b.aliases or {}) do if oldBosses[alias] then match=oldBosses[alias]; break end end
   end
   if not match and b.npcID then
    for _, candidate in ipairs(prior and prior.bosses or {}) do if candidate.npcID==b.npcID then match=candidate; break end end
   end
   local n=copy(b)
   n.id=b.id or (match and match.id)
   n.npcID=b.npcID or (match and match.npcID)
   n.nameCN=localized("zhCN","bosses",b.name) or (match and match.nameCN)
   n.nameTW=localized("zhTW","bosses",b.name) or (match and match.nameTW)
   n.displayID=b.displayID or (D.STATIC_DISPLAY_IDS and D.STATIC_DISPLAY_IDS[b.portraitNpcID or b.npcID]) or (match and match.displayID)
   n.loot={}
   local rates={}
   if match and n.npcID and match.npcID==n.npcID then
    for _, item in ipairs(match.loot or {}) do rates[item.id]=item end
   end
   local seen={}
   local function add(list)
    for _, item in ipairs(list or {}) do
     if type(item[1])=="number" and not seen[item[1]] then
      seen[item[1]]=true
      local ref=rates[item[1]]
      n.loot[#n.loot+1]={id=item[1],name=item[2],category=item[3],quality=item[4],rate=ref and ref.rate,icon=ref and ref.icon}
     end
    end
   end
   add(b.loot)
   n.exclusiveLoot=copy(n.loot)
   local shared=D.GetBossSharedLoot and D.GetBossSharedLoot(name,b)
   n.sharedLoot=shared or {}
   add(shared)
   d.bosses[#d.bosses+1]=n
  end
  result[#result+1]=d
 end
end
-- Preserve legacy pages only where no supplied DungeonJournal page exists.
for _, d in ipairs(old) do if not used[d] and not d.raid then d.source="Legacy"; result[#result+1]=d end end
D.catalogue=result
