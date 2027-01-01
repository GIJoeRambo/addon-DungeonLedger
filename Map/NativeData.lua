-- GPL-3.0-or-later; source: ForeverDungeonRoutes 0f60135f3a877b48b5830722276c7ac119e088fc
local _,D=...
local S=D.RouteSource
D.NativeMaps={}
local aliases={["The Hall of Thanes"]="Hall of Thanes",["Deadmines"]="The Deadmines",["Stormwind Stockade"]="The Stockade",["The Drowned City"]="The Drowned City",["The Shaper's Terrace"]="Shaper's Terrace",["The Barrow Deeps"]="Barrow Deeps"}
for _,d in ipairs(S.Dungeons) do
 local m={floors={},bosses={},paths={},links={},notes={}}
 local indices={}
 for i,id in ipairs(d.floors) do
  local f=S.Floors[id] or {}
  indices[id]=i
  m.floors[i]={id=id,label=(GetLocale()=="zhCN" and f.nameCN or GetLocale()=="zhTW" and f.nameTW) or f.name or d.name,tiles=S.MinimapArt[id],paper=f.tiles}
 end
 local route=S.DefaultRoutes[d.key]
 if route then
  for _,p in ipairs(route.paths or {}) do local i=indices[p.floor]; if i then m.paths[i]=m.paths[i] or {}; table.insert(m.paths[i],p) end end
  for _,p in ipairs(route.stops or {}) do local i=indices[p.floor]; if i then m.bosses[#m.bosses+1]={floor=i,x=p.x,y=p.y,name=p.name,ids=p.encounters,kind=p.kind,note=p.noteCN or p.note} end end
  for _,p in ipairs(route.links or {}) do if indices[p.floor] and indices[p.to] then m.links[#m.links+1]={floor=indices[p.floor],to=indices[p.to],x=p.x,y=p.y,label=p.label} end end
 end
 D.NativeMaps[d.name]=m; D.NativeMaps[d.key]=m
 if d.name=="Stratholme" then D.NativeMaps["Stratholme: Living"]=m; D.NativeMaps["Stratholme: Undead"]=m end
 if aliases[d.name] then D.NativeMaps[aliases[d.name]]=m end
end
D.RouteSource=nil
