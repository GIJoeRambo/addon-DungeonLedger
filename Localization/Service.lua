local _, D = ...
local L = {}; D.Locale=L
local lang=GetLocale()
local cache
local function good(v)
 if type(issecretvalue)=='function' and issecretvalue(v) then return nil end
 if type(v)=='string' and v~='' and v~=UNKNOWN and v~=UNKNOWNOBJECT and v~=RETRIEVING_DATA and v~=RETRIEVING_ITEM_INFO then return v end
end
local function call(fn,...)
 if type(fn)~='function' then return end
 local ok,a,b=pcall(fn,...); if ok then return good(a),good(b) end
end
local function static(kind,key)
 local c=D.ContentLocales and D.ContentLocales[lang]
 return c and c[kind] and c[kind][key]
end
local function init()
 if not D.db then return end
 D.db.localeCache=D.db.localeCache or {}
 D.db.localeCache[lang]=D.db.localeCache[lang] or {bosses={},quests={},dungeons={}}
 cache=D.db.localeCache[lang]
end
local function single(b)
 local n=b.name or ''
 return tonumber(b.npcID) and not b.trash and not b.recipeTab and n~='The Seven' and n~='The Lost Dwarves' and not n:find(' & ',1,true) and not n:find(' and ',1,true) and not n:find('/',1,true)
end
local tip
local function creature(id)
 local link=('unit:Creature-0-0-0-0-%d-0000000000'):format(id)
 if C_TooltipInfo and C_TooltipInfo.GetHyperlink then
  local ok,data=pcall(C_TooltipInfo.GetHyperlink,link)
  local line=ok and type(data)=='table' and data.lines and data.lines[1]
  if line then
   if not line.leftText and TooltipUtil and TooltipUtil.SurfaceArgs then pcall(TooltipUtil.SurfaceArgs,line) end
   return good(line.leftText)
  end
  return
 end
 if not tip then tip=CreateFrame('GameTooltip','DungeonLedgerLocaleScan',UIParent,'GameTooltipTemplate') end
 local ok=pcall(function() tip:SetOwner(UIParent,'ANCHOR_NONE'); tip:ClearLines(); tip:SetHyperlink(link) end)
 local fs=_G.DungeonLedgerLocaleScanTextLeft1
 local name=ok and fs and good(fs:GetText()); tip:Hide(); return name
end
function L.Name(entry)
 local kind=entry.bosses and 'dungeons' or 'bosses'
 local id=tonumber(entry.npcID)
 local v=kind=='bosses' and single(entry) and cache and cache.bosses[id] or kind=='dungeons' and cache and cache.dungeons[entry.name]
 local s=static(kind,entry.name)
 return v or good(type(s)=='table' and s.name or s) or (lang=='zhCN' and entry.nameCN) or (lang=='zhTW' and entry.nameTW) or entry.name
end
function L.Quest(q,k)
 local id=tonumber(q.id)
 local v=cache and id and cache.quests[id]
 local s=static('quests',q.id)
 return (v and v[k]) or (type(s)=='table' and s[k]) or q[k]
end
local function save(id,obj,desc)
 id=tonumber(id); if not cache or not id or id<=0 then return end
 local q=cache.quests[id] or {}; cache.quests[id]=q
 q.objective=good(obj) or q.objective; q.description=good(desc) or q.description
end
local function scanLog()
 if not GetNumQuestLogEntries or not GetQuestLogTitle or not GetQuestLogQuestText then return end
 for i=1,GetNumQuestLogEntries() do
  local ok,title,_,_,header,_,_,_,id=pcall(GetQuestLogTitle,i)
  if ok and not header and tonumber(id) then
   local desc,obj=call(GetQuestLogQuestText,i); save(id,obj,desc)
   if cache and good(title) then cache.quests[id].name=title end
  end
 end
end
local scanning=false
local function say(msg)
 print('DungeonLedger: '..msg)
end
local function scan(pass)
 local queue,seen={},{}
 local function add(kind,id)
  id=tonumber(id)
  if not id or id<=0 then return end
  local key=kind..id
  if seen[key] then return end
  seen[key]=true
  if kind=='boss' and not cache.bosses[id] or kind=='quest' and not (cache.quests[id] and cache.quests[id].name) then
   queue[#queue+1]={kind=kind,id=id}
  end
 end
 for _,d in ipairs(D.catalogue or {}) do
  for _,b in ipairs(d.bosses or {}) do if single(b) then add('boss',b.npcID) end end
  for _,q in ipairs(d.quests or {}) do add('quest',q.id) end
 end
 for _,steps in pairs(D.QUEST_PREREQ_CHAINS or {}) do
  for _,q in ipairs(steps) do add('quest',q.id) end
 end
 local i=1; local missing=false
 local function step()
  for n=1,20 do
   local entry=queue[i]
   if not entry then
    if missing and pass<3 then C_Timer.After(pass==1 and 30 or 120,function() scan(pass+1) end)
    else
     scanning=false; cache.initialScanDone=true
     if D.localeChanged then D.localeChanged() end
     say(lang=='zhCN' and '本地化扫描完成。' or 'Localization scan complete.')
    end
    return
   end
   i=i+1
   local id=entry.id
   if entry.kind=='boss' then
    local name=creature(id)
    if name then cache.bosses[id]=name else missing=true end
   else
    local name=call(C_QuestLog and C_QuestLog.GetTitleForQuestID,id)
    if name then cache.quests[id]=cache.quests[id] or {}; cache.quests[id].name=name else missing=true end
   end
  end
  C_Timer.After(.1,step)
 end
 step()
end
function L.Refresh()
 if scanning then say(lang=='zhCN' and '扫描正在进行。' or 'Scan already running.'); return end
 init()
 if not cache or not C_Timer then return end
 scanning=true
 say(lang=='zhCN' and '开始补全本地化数据库。' or 'Scanning missing localization data.')
 scanLog(); scan(1)
end
local e=CreateFrame('Frame')
for _,event in ipairs({'PLAYER_LOGIN','QUEST_DETAIL','QUEST_LOG_UPDATE','QUEST_ACCEPTED'}) do e:RegisterEvent(event) end
e:SetScript('OnEvent',function(_,event)
 if event=='PLAYER_LOGIN' then
  if C_Timer then C_Timer.After(3,function()
   init()
   if cache and not cache.initialScanDone then L.Refresh() end
  end) else init() end
 elseif scanning then
  if event=='QUEST_DETAIL' then save(GetQuestID and GetQuestID(),call(GetObjectiveText),call(GetQuestText))
  else scanLog() end
 end
end)
