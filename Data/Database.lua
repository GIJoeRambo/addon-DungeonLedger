local _,D=...
local P={}; D.Database=P
local byKey,byEncounter,byNPC={},{},{}
local function append(index,id,value)
 if not id then return end
 local list=index[id] or {}; index[id]=list; list[#list+1]=value
end
for _,d in ipairs(D.catalogue or {}) do
 byKey[d.key]=d
 for _,b in ipairs(d.bosses or {}) do
  local ref={dungeon=d,boss=b}
  append(byEncounter,b.id,ref); append(byNPC,b.npcID,ref)
 end
end
function P.Pages() return D.catalogue end
function P.Dungeon(key) return byKey[key] end
function P.Encounter(id) return byEncounter[id] or {} end
function P.Creature(id) return byNPC[id] or {} end
