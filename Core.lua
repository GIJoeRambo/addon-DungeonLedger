local _, D = ...
local e=CreateFrame('Frame'); local active=false; local money
local function now() return time() end
function D.current() return D.db and D.db.current end
function D.elapsed(r)
 if not r then return 0 end
 local stopped = r.finished
 if not stopped and (not active or r ~= D.current()) then stopped = r.last or r.started end
 return math.max(0, (stopped or now()) - r.started)
end
function D.refresh() if D.update then D.update() end end
local function zone()
 local inside,kind=IsInInstance(); local name,_,difficulty,_,_,_,_,id=GetInstanceInfo(); local yes=inside and (kind=='party' or kind=='raid')
 if yes then
  local key=tostring(id or name)..':'..tostring(difficulty or 0); local r=D.current()
  if not r or r.key~=key then
   if r then r.finished=r.last or now(); table.insert(D.db.history,1,r) end
   D.db.current={key=key,name=name,started=now(),gold=0,items={},rep={},kills=0,bosses=0}; D.db.entries[key]=(D.db.entries[key] or 0)+1
  end
  D.current().last=now()
 end
 if yes~=active then
  if not yes then
   local r = D.current()
   if r and not r.finished then r.last = now() end
  end
  active=yes; D.active=active; money=GetMoney(); if D.auto then D.auto(yes) end
 end
 D.active=active; D.refresh()
end
local function item(msg)
 local r=D.current(); if not active or not r then return end
 local link=msg:match('(|c%x+|Hitem:.-|h.-|h|r)') or msg:match('(|Hitem:.-|h.-|h)'); if not link then return end
 local id=tonumber(link:match('item:(%d+)')); if not id then return end
 local n=tonumber(msg:match('|h|r%s*[xX×]%s*(%d+)') or msg:match('|h%s*[xX×]%s*(%d+)')) or 1
 local own=false
 for _,key in ipairs({'LOOT_ITEM_SELF','LOOT_ITEM_SELF_MULTIPLE','LOOT_ITEM_PUSHED_SELF','LOOT_ITEM_PUSHED_SELF_MULTIPLE','LOOT_ITEM_CREATED_SELF','LOOT_ITEM_CREATED_SELF_MULTIPLE'}) do
  local fmt=_G[key]; if fmt then local prefix=fmt:match('^(.-)%%'); if prefix and prefix~='' and msg:sub(1,#prefix)==prefix then own=true end end
 end
 if not own then return end
 local v=r.items[id] or {count=0,link=link}; r.items[id]=v; v.count=v.count+n
end
function D.value(r) local total,pending=0,0; for id,v in pairs(r and r.items or {}) do local price=select(11,GetItemInfo(id)); if price then total=total+price*v.count else pending=pending+v.count end end; return total,pending end
function D.finish() local r=D.current(); if r and not r.finished then r.finished=now(); r.manual=true; D.refresh() end end
function D.newRun() local r=D.current(); if r then r.finished=r.finished or r.last or now(); table.insert(D.db.history,1,r); D.db.current=nil end; if active then zone() end; D.refresh() end
local function rep(msg)
 local name,n=msg:match('Reputation with (.-) increased by (%d+)'); if not name then name,n=msg:match('你在(.-)中的声望提高了(%d+)') end; if not name then name,n=msg:match('(.-)的声望提高了(%d+)') end
 if name and n then local r=D.current(); r.rep[name]=(r.rep[name] or 0)+tonumber(n) end
end
local events={'PLAYER_LOGIN','PLAYER_ENTERING_WORLD','ZONE_CHANGED_NEW_AREA','PLAYER_MONEY','CHAT_MSG_LOOT','CHAT_MSG_COMBAT_FACTION_CHANGE','ENCOUNTER_END','GET_ITEM_INFO_RECEIVED'}
-- Register only the basic collection events; no restricted combat log probes.
D.events={}; for _,v in ipairs(events) do e:RegisterEvent(v); D.events[v]=true end
e:SetScript('OnEvent',function(_,event,...)
 if event=='PLAYER_LOGIN' then DungeonLedgerDB=DungeonLedgerDB or {}; D.db=DungeonLedgerDB; D.db.history=D.db.history or {}; D.db.entries=D.db.entries or {}; D.db.stars=D.db.stars or {}; D.db.ui=D.db.ui or {}; money=GetMoney(); if D.init then D.init() end; zone(); return end
 if not D.db then return end
 if event=='GET_ITEM_INFO_RECEIVED' then if D.itemCache then D.itemCache(...) end; return end
 if event=='PLAYER_ENTERING_WORLD' or event=='ZONE_CHANGED_NEW_AREA' then zone(); return end
 if event=='PLAYER_MONEY' then local m=GetMoney(); if active and D.current() and not D.current().finished and money and m>money then D.current().gold=D.current().gold+m-money end; money=m end
 local r=D.current(); if active and r and not r.finished then
  r.last=now()
  if event=='CHAT_MSG_LOOT' then item(...) elseif event=='CHAT_MSG_COMBAT_FACTION_CHANGE' then rep(...) elseif event=='ENCOUNTER_END' then local id,name,_,_,success=...; if success==1 then r.bosses=r.bosses+1; r.bossNames=r.bossNames or {}; r.bossNames[name or tostring(id)]=true end end
 end
 D.refresh()
end)
