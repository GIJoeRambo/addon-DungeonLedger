local _,D=...
local zh=GetLocale()=='zhCN' or GetLocale()=='zhTW'
local function L(a,b) return zh and a or b end
local full,mini,ticker,home,detail,grid,bossPane,lootPane
local selectedInstance,selectedBoss,raid=false,nil,false
local theme
local function paint(t,c) if t and c then t:SetColorTexture(unpack(c)) end end
local cards,bossRows,lootRows={},{},{}
local catalogue,encounters,items={},{},{}
local C={gold={.92,.76,.40},muted={.66,.62,.54},white={.92,.89,.81},edge={.34,.26,.15},panel={.075,.065,.055,.97}}
local function tint(t,c) t:SetTextColor(c[1],c[2],c[3]) end
local function texture(parent,layer,color)
 local t=parent:CreateTexture(nil,layer or 'BACKGROUND'); if color then t:SetColorTexture(unpack(color)) end; return t
end
local function solid(parent,color) local t=texture(parent,'BACKGROUND',color); t:SetAllPoints(); parent.fill=t; return t end
local function border(f,color)
 local c=color or C.edge; local lines={}
 for i=1,4 do local t=texture(f,'BORDER',{c[1],c[2],c[3],1}); lines[i]=t
  if i==1 then t:SetPoint('TOPLEFT'); t:SetPoint('TOPRIGHT'); t:SetHeight(1)
  elseif i==2 then t:SetPoint('BOTTOMLEFT'); t:SetPoint('BOTTOMRIGHT'); t:SetHeight(1)
  elseif i==3 then t:SetPoint('TOPLEFT'); t:SetPoint('BOTTOMLEFT'); t:SetWidth(1)
  else t:SetPoint('TOPRIGHT'); t:SetPoint('BOTTOMRIGHT'); t:SetWidth(1) end
 end
 return lines
end
local function label(f,x,y,size,txt,color,w)
 local t=f:CreateFontString(nil,'OVERLAY','GameFontNormal'); t:SetPoint('TOPLEFT',x,y); local font=t:GetFont(); if font then t:SetFont(font,size,'') end; t:SetJustifyH('LEFT'); t:SetJustifyV('TOP'); tint(t,color or C.white); if w then t:SetWidth(w) end; t:SetText(txt or ''); return t
end
local function button(f,x,y,w,h,txt,fn)
 local b=CreateFrame('Button',nil,f); b:SetSize(w,h); b:SetPoint('TOPLEFT',x,y); solid(b,{.15,.115,.075,1}); border(b); local t=label(b,0,0,13,txt,C.gold); t:ClearAllPoints(); t:SetPoint('CENTER'); local hl=texture(b,'HIGHLIGHT',{.7,.52,.22,.18}); hl:SetAllPoints(); b:SetScript('OnClick',fn); return b
end
local function panel(parent,x,y,w,h)
 local f=CreateFrame('Frame',nil,parent); f:SetPoint('TOPLEFT',x,y); f:SetSize(w,h); solid(f,C.panel); border(f); return f
end
local function frame(w,h,key)
 local f=CreateFrame('Frame',nil,UIParent); f:SetSize(w,h); f:SetPoint(key=='mini' and 'TOPRIGHT' or 'CENTER',key=='mini' and -180 or 0,key=='mini' and -170 or 0); f:SetClampedToScreen(true); f:SetMovable(true); f:EnableMouse(true); f:RegisterForDrag('LeftButton'); f:SetFrameStrata('DIALOG')
 local bg=solid(f,{.052,.045,.04,.98}); local p=D.db.ui[key]; if p then f:ClearAllPoints(); f:SetPoint(p[1],UIParent,p[2],p[3],p[4]) end
 if key=='full' then local scale=math.min(1,(UIParent:GetWidth()-30)/w,(UIParent:GetHeight()-30)/h); if scale>0 then f:SetScale(scale) end end
 if BackdropTemplateMixin then
  local edge=CreateFrame('Frame',nil,f,'BackdropTemplate'); edge:SetPoint('TOPLEFT',-7,7); edge:SetPoint('BOTTOMRIGHT',7,-7); edge:SetBackdrop({edgeFile='Interface\\DialogFrame\\UI-DialogBox-Border',edgeSize=24}); edge:SetBackdropBorderColor(.82,.69,.46,1)
 else border(f,C.gold) end
 f:SetScript('OnDragStart',function(self) if not D.db.ui.lock then self:StartMoving() end end); f:SetScript('OnDragStop',function(self) self:StopMovingOrSizing(); local a,_,b,x,y=self:GetPoint(); D.db.ui[key]={a,b,x,y} end); f:Hide(); return f
end
local function scroll(parent,x,y,w,h)
 local s=CreateFrame('ScrollFrame',nil,parent); s:SetSize(w-13,h); s:SetPoint('TOPLEFT',x,y); s:EnableMouseWheel(true)
 local child=CreateFrame('Frame',nil,s); child:SetSize(w-13,h); child:SetPoint('TOPLEFT',s,'TOPLEFT'); s:SetScrollChild(child); child:SetFrameLevel(s:GetFrameLevel()+1)
 local bar=CreateFrame('Slider',nil,parent); bar:SetPoint('TOPLEFT',x+w-9,y+2); bar:SetSize(8,h-4); bar:SetOrientation('VERTICAL'); bar:SetMinMaxValues(0,1); bar:SetValueStep(1); bar:SetValue(0); solid(bar,{.12,.10,.08,1}); bar:SetThumbTexture('Interface\\Buttons\\UI-ScrollBar-Knob'); local thumb=bar:GetThumbTexture(); if thumb then thumb:SetSize(12,20) end
 bar:SetScript('OnValueChanged',function(_,v) s:SetVerticalScroll(v) end)
 s:SetScript('OnMouseWheel',function(_,delta) local a,b=bar:GetMinMaxValues(); bar:SetValue(math.max(a,math.min(b,bar:GetValue()-delta*80))) end)
 local obj={frame=s,child=child,bar=bar,width=w-13,height=h}
 function obj:resize(content,reset) child:SetHeight(math.max(h,content)); local max=math.max(0,content-h); bar:SetMinMaxValues(0,math.max(1,max)); bar:SetValue(reset and 0 or math.min(max,bar:GetValue())); if max>0 then bar:Show() else bar:Hide(); s:SetVerticalScroll(0) end end
 return obj
end
local function image(t,asset,fallback)
 t:SetTexture(asset or fallback or 'Interface\\Icons\\INV_Misc_Book_09'); t:SetTexCoord(0,1,0,1)
end
local journalCovers = {
 hallofthanes='HallOfThanes.blp', ruinsoflordaeron='RuinsOfLordaeron.blp',
 sm_graveyard='ScarletMonasteryGraveyardHome.blp', sm_library='ScarletMonasteryLibraryHome.blp',
 sm_armory='ScarletMonasteryArmoryHome.blp', sm_cathedral='ScarletMonasteryCathedralHome.blp',
 drownedcity='DrownedCityHome.blp', razorfendowns='RazorfenDownsHome.blp',
 kroldok='KroldokHome.blp', uldaman='UldamanHome.blp', zulfarrak='ZulFarrakHome.blp',
 alcazprison='AlcazPrisonHome.blp', maraudon='MaraudonHome.blp', sunkentemple='SunkenTempleHome.blp',
 blackrockdepths='BlackrockDepthsHome.blp', lowerblackrock='BlackrockSpireHome.blp',
 upperblackrock='UpperBlackrockSpireHome.blp', diremaul_east='DireMaulHome.blp',
 diremaul_west='DireMaulWestHome.blp', diremaul_north='DireMaulNorthHome.blp',
 blackmawhold='BlackmawHoldHome.blp', scholomance='ScholomanceHome.blp',
 stratholme='StratholmeHome.blp', shapersterrace='ShapersTerraceHome.blp',
 barrowdeeps='BarrowDeepsHome.blp', hyjalsummit='HyjalSummitHome.blp', onyxia='OnyxiasLairHome.blp',
}
local function cover(t,instance)
 local file=journalCovers[instance.key]
 local aliases={deadmines='The Deadmines',stockade='The Stockade',stratholme='Stratholme: Living'}
 local artName=aliases[instance.key] or instance.name
 local art=D.DUNGEON_HOME_ART and D.DUNGEON_HOME_ART[artName]
 local coords=D.DUNGEON_HOME_TEXCOORD and D.DUNGEON_HOME_TEXCOORD[artName]
 if file then
  t:SetTexture(nil)
  local loaded=t:SetTexture('Interface\\AddOns\\DungeonLedger\\Media\\'..file)
  if loaded~=false and t:GetTexture() then
   t:SetTexCoord(.03,.97,.27,.73)
   return true
  end
 end
 local asset=art or instance.cover
 if not asset and instance.raid then asset='Interface\\AddOns\\DungeonLedger\\Media\\RaidSkullIcon.tga' end
 if type(asset)=='string' then asset=asset:gsub('ForeverDungeonJournal','DungeonLedger') end
 image(t,asset,'Interface\\Icons\\INV_Misc_Book_09')
 if coords then
  local l,r,top,bottom=unpack(coords); local mid=(top+bottom)/2; local half=(bottom-top)*.34
  t:SetTexCoord(l,r,mid-half,mid+half)
 else t:SetTexCoord(.03,.97,.32,.76) end
 return true
end
local function portrait(t,boss)
 image(t,nil,'Interface\\Icons\\INV_Misc_QuestionMark')
 local file=D.portraits[boss.displayID or 0]
 if file then image(t,'Interface\\AddOns\\DungeonLedger\\Media\\'..file:gsub('/','\\')) end
end
local function instanceLevels(instance)
 local levels=tostring(instance.minLevel)
 if instance.minLevel~=instance.maxLevel then levels=levels..'–'..instance.maxLevel end
 return levels
end
local function clear(rows) for _,r in ipairs(rows) do r:Hide() end end
local function reason()
 return L('数据库暂无已导入记录。','No records imported for this entry.')
end
local function gold(n) n=n or 0; return string.format('%dg %02ds %02dc',math.floor(n/10000),math.floor(n/100)%100,n%100) end
local function clock(n) n=math.max(0,math.floor(n or 0)); return string.format('%02d:%02d',math.floor(n/60),n%60) end
local function summary(r)
 if not r then return L('尚无副本记录','No instance recorded') end
 local v,p=D.value(r); local elapsed=D.elapsed(r)
 return (r.name or '?')..'   '..clock(elapsed)..'\n'..L('金币 ','Cash ')..gold(r.gold)..'\n'..L('物品估值 ','Vendor ')..gold(v)..'\n'..L('总收益 ','Total ')..gold(v+(r.gold or 0))..(p>0 and ('  (?'..p..')') or '')..'\n'..L('小怪统计暂停 · 首领事件 ','Kills paused · Boss events ')..(r.bosses or 0)
end
local function reps(r) local t={}; for k,v in pairs(r and r.rep or {}) do t[#t+1]=k..'  +'..v end; table.sort(t); return table.concat(t,'\n') end
local function show(f) if f==full then mini:Hide() else full:Hide() end; f:Show(); D.refresh() end
local function toggle(f) if f:IsShown() then f:Hide() else show(f) end end
local renderHome,openInstance,openBoss,renderItems
local cardHeight,cardGap=125,8
local function card(i)
 if cards[i] then return cards[i] end
 local width=(grid.width-3*cardGap)/2
 local b=CreateFrame('Button',nil,grid.child); b:SetSize(width,cardHeight)
 solid(b,{.10,.075,.05,1}); border(b,C.edge)
 b.art=texture(b,'ARTWORK'); b.art:SetPoint('TOPLEFT',3,-3); b.art:SetPoint('BOTTOMRIGHT',-3,3)
 local top=texture(b,'OVERLAY',{.025,.02,.017,.68})
 top:SetPoint('TOPLEFT',3,-3); top:SetPoint('TOPRIGHT',-3,-3); top:SetHeight(27)
 local bottom=texture(b,'OVERLAY',{.025,.02,.017,.68})
 bottom:SetPoint('BOTTOMLEFT',3,3); bottom:SetPoint('BOTTOMRIGHT',-3,3); bottom:SetHeight(24)
 b.title=label(b,11,-6,16,'',C.gold,width-26); b.title:SetWordWrap(false)
 b.level=label(b,0,0,13,'',C.white)
 b.level:ClearAllPoints(); b.level:SetPoint('BOTTOMLEFT',11,6)
 local hl=texture(b,'HIGHLIGHT',{.85,.65,.25,.17}); hl:SetAllPoints(); b:SetScript('OnClick',function(self) if self.data then openInstance(self.data) end end)
 cards[i]=b; return b
end
renderHome=function(reset,scan)
 home:Show(); detail:Hide(); selectedInstance=nil; selectedBoss=nil; full.crumb:SetText(raid and L('团队副本','Raids') or L('地下城','Dungeons')); full.back:Hide()
 if scan or #catalogue==0 then catalogue=D.journal.scan(raid) end
 local q=home.search:GetText() or ''; q=q:lower(); clear(cards); local n=0
 for _,d in ipairs(catalogue) do
  if q=='' or d.name:lower():find(q,1,true) or D.journal.name(d):lower():find(q,1,true) then
   n=n+1; local b=card(n); b.data=d; b:ClearAllPoints()
   b:SetPoint('TOPLEFT',grid.child,'TOPLEFT',cardGap+((n-1)%2)*(b:GetWidth()+cardGap),-cardGap-math.floor((n-1)/2)*(cardHeight+cardGap))
   b.art:SetShown(cover(b.art,d))
   b.title:SetText(D.journal.name(d)); b.level:SetText('LV '..instanceLevels(d)..'   ·   '..#d.bosses..L(' 位首领',' encounters')); b:Show()
  end
 end
 home.count:SetText(string.format(L('%d 个副本','%d instances'),n)); grid:resize(math.ceil(n/2)*(cardHeight+cardGap)+cardGap,reset)
end
local function bossRow(i)
 if bossRows[i] then return bossRows[i] end
 local b=CreateFrame('Button',nil,bossPane.child); b:SetSize(bossPane.width-4,48); b:SetPoint('TOPLEFT',2,-(i-1)*50); solid(b,{.105,.09,.075,1}); border(b)
 b.sel=texture(b,'BACKGROUND',{.38,.26,.105,.8}); b.sel:SetAllPoints(); b.sel:Hide()
 b.icon=texture(b,'ARTWORK'); b.icon:SetSize(36,36); b.icon:SetPoint('LEFT',6,0); b.name=label(b,49,-8,13,'',C.white,bossPane.width-64)
 local hl=texture(b,'HIGHLIGHT',{.9,.7,.3,.14}); hl:SetAllPoints(); b:SetScript('OnClick',function(self) if self.data then openBoss(self.data) end end); bossRows[i]=b; return b
end
local function itemRow(i)
 if lootRows[i] then return lootRows[i] end
 local b=CreateFrame('Button',nil,lootPane.child); b:SetSize(lootPane.width-4,42); b:SetPoint('TOPLEFT',2,-(i-1)*44); solid(b,{.105,.09,.075,1}); border(b)
 b.icon=texture(b,'ARTWORK'); b.icon:SetSize(32,32); b.icon:SetPoint('LEFT',6,0); b.name=label(b,48,-12,13,'',C.white,275); b.name:SetWordWrap(false); b.category=label(b,330,-13,12,'',C.muted,118); b.category:SetWordWrap(false); b.sub=label(b,lootPane.width-100,-13,12,'',C.muted,92)
 local hl=texture(b,'HIGHLIGHT',{.8,.6,.25,.12}); hl:SetAllPoints()
 b:SetScript('OnEnter',function(self) if self.data and GameTooltip then GameTooltip:SetOwner(self,'ANCHOR_RIGHT'); GameTooltip:SetHyperlink('item:'..self.data.id); GameTooltip:Show() end end); b:SetScript('OnLeave',function() if GameTooltip then GameTooltip:Hide() end end)
 lootRows[i]=b; return b
end
renderItems=function(reset)
 clear(lootRows)
 for i,v in ipairs(items) do
  local b=itemRow(i); b.data=v; paint(b.fill,theme and theme.lootRow or {.105,.09,.075,1})
  local name,quality,icon,itemType,itemSubType
  -- Offline data is authoritative; cache enrichment must never abort a row.
  local lookup=GetItemInfo or (C_Item and C_Item.GetItemInfo)
  if type(lookup)=='function' then
   local ok,n,_,q,_,_,it,st,_,_,ic=pcall(lookup,v.id)
   if ok then name,quality,icon,itemType,itemSubType=n,q,ic,it,st end
  end
  if not itemSubType or itemSubType=='' then
   local instant=GetItemInfoInstant or (C_Item and C_Item.GetItemInfoInstant)
   if type(instant)=='function' then
    local ok,_,it,st=pcall(instant,v.id)
    if ok then itemType,itemSubType=it,st end
   end
  end
  local category=(itemSubType and itemSubType~='' and itemSubType) or (itemType and itemType~='' and itemType) or L('未知','Unknown')
  b.category:SetText(v.category and v.category~='' and (function() local l=D.ContentLocales and D.ContentLocales[GetLocale()]; local parts=l and l.slotParts; return (v.category:gsub('[^,]+',function(s) local k=s:match('^%s*(.-)%s*
  local ok=pcall(image,b.icon,icon or v.icon,'Interface\\Icons\\INV_Misc_QuestionMark')
  if not ok then image(b.icon,nil,'Interface\\Icons\\INV_Misc_QuestionMark') end
  b.name:SetText(name or v.name or ('Item '..v.id))
  local color=ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[quality or v.quality or 1]
  if color then b.name:SetTextColor(color.r,color.g,color.b) else tint(b.name,C.white) end
  local rate=type(v.rate)=='number' and string.format('%.2f%%',v.rate) or L('未知','Unknown')
  b.sub:SetText(rate)
  b:Show()
 end
 lootPane:resize(#items*44,reset)
end
openBoss=function(b)
 selectedBoss=b; for _,r in ipairs(bossRows) do if r:IsShown() and r.data==b then r.sel:Show(); tint(r.name,C.gold) else r.sel:Hide(); tint(r.name,C.white) end end
 detail.bossTitle:SetText(D.journal.name(b)); portrait(detail.bossIcon,b); detail.bossIcon:Show()
 local desc=type(b.description)=='string' and b.description or ''; detail.desc:SetText(desc~='' and desc or L('暂无首领简介。','No encounter description.'))
 local rows,err=D.journal.loot(selectedInstance,b); items=rows or {}; detail.lootStatus:SetText(err and reason() or string.format(L('%d 件物品 · 导入数据库','%d items · imported data'),#items)); renderItems(true)
end
openInstance=function(d)
 selectedInstance=d; selectedBoss=nil; theme=D.THEMES[d.name] or D.THEMES[d.key=='stratholme' and 'Stratholme: Living' or d.key=='stockade' and 'The Stockade' or d.key=='deadmines' and 'The Deadmines' or ''];
 paint(detail.left.fill,theme and theme.left or C.panel); paint(detail.right.fill,theme and theme.right or C.panel); paint(detail.banner.fill,theme and theme.header or C.panel); home:Hide(); detail:Show(); full.back:Show(); full.crumb:SetText(D.journal.name(d)); detail.hero:SetShown(cover(detail.hero,d)); detail.title:SetText(D.journal.name(d)..'  ·  '..instanceLevels(d))
 local rows,err=D.journal.bosses(d); encounters=rows or {}; clear(bossRows); clear(lootRows); items={}; lootPane:resize(0,true)
 detail.bossStatus:SetText(err and reason(err) or string.format(L('%d 位首领','%d encounters'),#encounters)); detail.bossTitle:SetText(L('选择首领','Select an encounter')); detail.desc:SetText(''); detail.lootStatus:SetText(''); detail.bossIcon:Hide()
 for i,b in ipairs(encounters) do local r=bossRow(i); r.data=b; paint(r.fill,theme and theme.row or {.105,.09,.075,1}); paint(r.sel,theme and theme.rowSelected or {.38,.26,.105,.8}); portrait(r.icon,b); r.name:SetText(D.journal.name(b)); r.sel:Hide(); r:Show() end
 bossPane:resize(#encounters*50,true); if encounters[1] then openBoss(encounters[1]) end
end
function D.update()
 if not full then return end
 if mini:IsShown() then local r=D.current(); mini.body:SetText(summary(r)..'\n'..reps(r)) end
 -- Item rows refresh only on explicit selection or item cache events.
end
function D.itemCache() if full and full:IsShown() and detail:IsShown() and selectedBoss then renderItems(false) end end
function D.init()
 full=frame(880,600,'full'); mini=frame(300,260,'mini')
 local header=panel(full,7,-7,866,43); local logo=texture(header,'ARTWORK'); logo:SetSize(30,30); logo:SetPoint('LEFT',9,0); image(logo,'Interface\\AddOns\\DungeonLedger\\Media\\ForeverIcon.tga'); label(header,48,-10,19,'DungeonLedger',C.gold)
 full.back=button(header,244,-7,62,28,L('返回','Back'),function() renderHome(false,false) end); full.back:Hide(); full.crumb=label(header,320,-12,15,L('地下城','Dungeons'),C.muted,440)
 button(header,792,-7,28,28,'−',function() show(mini) end); button(header,826,-7,28,28,'×',function() full:Hide() end)
 home=CreateFrame('Frame',nil,full); home:SetPoint('TOPLEFT',12,-59); home:SetSize(856,530)
 button(home,4,0,96,28,L('地下城','Dungeons'),function() raid=false; catalogue={}; renderHome(true,true) end); button(home,106,0,96,28,L('团队副本','Raids'),function() raid=true; catalogue={}; renderHome(true,true) end)
 home.search=CreateFrame('EditBox',nil,home,'InputBoxTemplate'); home.search:SetSize(216,26); home.search:SetPoint('TOPLEFT',240,-1); home.search:SetAutoFocus(false); home.search:SetMaxLetters(80); home.search:SetScript('OnEscapePressed',function(self) self:ClearFocus() end); home.search:SetScript('OnTextChanged',function() if grid and home:IsShown() then renderHome(true,false) end end)
 label(home,211,-7,12,L('搜索','Find'),C.muted); home.count=label(home,667,-7,13,'',C.gold,170)
 local gallery=panel(home,0,-39,842,483)
 grid=scroll(gallery,0,-1,842,481)
 detail=CreateFrame('Frame',nil,full); detail:SetPoint('TOPLEFT',12,-59); detail:SetSize(856,530); detail:Hide()
 local banner=panel(detail,0,0,842,72); detail.banner=banner; detail.hero=texture(banner,'ARTWORK'); detail.hero:SetPoint('TOPLEFT',1,-1); detail.hero:SetSize(280,70); local dim=texture(banner,'OVERLAY',{.04,.035,.03,.58}); dim:SetPoint('TOPLEFT',280,0); dim:SetPoint('BOTTOMRIGHT'); detail.title=label(banner,298,-12,21,'',C.gold,530); label(banner,299,-43,12,L('地下城手册  /  首领与掉落','Instance journal  /  Encounters & loot'),C.white)
 local left=panel(detail,0,-80,252,442); detail.left=left; label(left,10,-10,15,L('首领列表','Encounters'),C.gold); detail.bossStatus=label(left,10,-31,11,'',C.muted,230); bossPane=scroll(left,5,-55,242,380)
 local right=panel(detail,262,-80,580,442); detail.right=right; detail.bossIcon=texture(right,'ARTWORK'); detail.bossIcon:SetSize(54,54); detail.bossIcon:SetPoint('TOPLEFT',12,-12); detail.bossTitle=label(right,78,-12,19,'',C.gold,480); detail.desc=label(right,78,-38,12,'',C.muted,480); detail.desc:SetMaxLines(3); label(right,12,-79,15,L('掉落物品','Loot'),C.gold); detail.lootStatus=label(right,12,-101,11,'',C.muted,470); button(right,488,-76,78,27,L('刷新','Refresh'),function() if selectedBoss then openBoss(selectedBoss) elseif selectedInstance then openInstance(selectedInstance) end end); label(right,15,-124,11,L('物品名称','Item'),C.muted); label(right,339,-124,11,L('类别','Category'),C.muted); label(right,462,-124,11,L('默认掉率','DB rate'),C.muted); lootPane=scroll(right,7,-144,565,289)
 local mt=label(mini,10,-10,16,'DungeonLedger',C.gold); button(mini,220,-6,32,25,'+',function() show(full) end); button(mini,258,-6,32,25,'X',function() mini:Hide() end); mini.body=label(mini,10,-42,14,'',C.white,280); button(mini,10,-230,120,24,L('锁定/解锁','Lock/unlock'),function() D.db.ui.lock=not D.db.ui.lock end)
 full:SetScript('OnShow',function() if not full.opened then full.opened=true; renderHome(true,true) end end)
 -- Only the existing mini summary requires a periodic refresh.
 if C_Timer and C_Timer.NewTicker then
  mini:SetScript('OnShow',function()
   if not ticker then
    ticker=C_Timer.NewTicker(1,function()
     local r=D.current()
     if D.active and r and not r.finished then mini.body:SetText(summary(r)..'\n'..reps(r)) end
    end)
   end
  end)
  mini:SetScript('OnHide',function() if ticker then ticker:Cancel(); ticker=nil end end)
 end
 if Minimap then local b=CreateFrame('Button',nil,Minimap); b:SetSize(30,30); b:SetPoint('BOTTOMLEFT',-5,0); b:SetNormalTexture('Interface\\Icons\\INV_Misc_Book_09'); b:RegisterForClicks('LeftButtonUp','RightButtonUp'); b:SetScript('OnClick',function(_,k) if k=='RightButton' then toggle(mini) else toggle(full) end end) end
end
function D.auto(inside) if not mini then return end; if inside then show(mini) else mini:Hide() end end
SLASH_DUNGEONLEDGER1='/dl'; SlashCmdList.DUNGEONLEDGER=function() if full then toggle(full) end end
SLASH_DUNGEONLEDGERMINI1='/dlmini'; SlashCmdList.DUNGEONLEDGERMINI=function() if mini then toggle(mini) end end
); return (parts and parts[k]) or k end)) end)() or category)
  local ok=pcall(image,b.icon,icon or v.icon,'Interface\\Icons\\INV_Misc_QuestionMark')
  if not ok then image(b.icon,nil,'Interface\\Icons\\INV_Misc_QuestionMark') end
  b.name:SetText(name or v.name or ('Item '..v.id))
  local color=ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[quality or v.quality or 1]
  if color then b.name:SetTextColor(color.r,color.g,color.b) else tint(b.name,C.white) end
  local rate=type(v.rate)=='number' and string.format('%.2f%%',v.rate) or L('未知','Unknown')
  b.sub:SetText(rate)
  b:Show()
 end
 lootPane:resize(#items*44,reset)
end
openBoss=function(b)
 selectedBoss=b; for _,r in ipairs(bossRows) do if r:IsShown() and r.data==b then r.sel:Show(); tint(r.name,C.gold) else r.sel:Hide(); tint(r.name,C.white) end end
 detail.bossTitle:SetText(D.journal.name(b)); portrait(detail.bossIcon,b); detail.bossIcon:Show()
 local desc=type(b.description)=='string' and b.description or ''; detail.desc:SetText(desc~='' and desc or L('暂无首领简介。','No encounter description.'))
 local rows,err=D.journal.loot(selectedInstance,b); items=rows or {}; detail.lootStatus:SetText(err and reason() or string.format(L('%d 件物品 · 导入数据库','%d items · imported data'),#items)); renderItems(true)
end
openInstance=function(d)
 selectedInstance=d; selectedBoss=nil; theme=D.THEMES[d.name] or D.THEMES[d.key=='stratholme' and 'Stratholme: Living' or d.key=='stockade' and 'The Stockade' or d.key=='deadmines' and 'The Deadmines' or ''];
 paint(detail.left.fill,theme and theme.left or C.panel); paint(detail.right.fill,theme and theme.right or C.panel); paint(detail.banner.fill,theme and theme.header or C.panel); home:Hide(); detail:Show(); full.back:Show(); full.crumb:SetText(D.journal.name(d)); detail.hero:SetShown(cover(detail.hero,d)); detail.title:SetText(D.journal.name(d)..'  ·  '..instanceLevels(d))
 local rows,err=D.journal.bosses(d); encounters=rows or {}; clear(bossRows); clear(lootRows); items={}; lootPane:resize(0,true)
 detail.bossStatus:SetText(err and reason(err) or string.format(L('%d 位首领','%d encounters'),#encounters)); detail.bossTitle:SetText(L('选择首领','Select an encounter')); detail.desc:SetText(''); detail.lootStatus:SetText(''); detail.bossIcon:Hide()
 for i,b in ipairs(encounters) do local r=bossRow(i); r.data=b; paint(r.fill,theme and theme.row or {.105,.09,.075,1}); paint(r.sel,theme and theme.rowSelected or {.38,.26,.105,.8}); portrait(r.icon,b); r.name:SetText(D.journal.name(b)); r.sel:Hide(); r:Show() end
 bossPane:resize(#encounters*50,true); if encounters[1] then openBoss(encounters[1]) end
end
function D.update()
 if not full then return end
 if mini:IsShown() then local r=D.current(); mini.body:SetText(summary(r)..'\n'..reps(r)) end
 -- Item rows refresh only on explicit selection or item cache events.
end
function D.itemCache() if full and full:IsShown() and detail:IsShown() and selectedBoss then renderItems(false) end end
function D.init()
 full=frame(880,600,'full'); mini=frame(300,260,'mini')
 local header=panel(full,7,-7,866,43); local logo=texture(header,'ARTWORK'); logo:SetSize(30,30); logo:SetPoint('LEFT',9,0); image(logo,'Interface\\AddOns\\DungeonLedger\\Media\\ForeverIcon.tga'); label(header,48,-10,19,'DungeonLedger',C.gold)
 full.back=button(header,244,-7,62,28,L('返回','Back'),function() renderHome(false,false) end); full.back:Hide(); full.crumb=label(header,320,-12,15,L('地下城','Dungeons'),C.muted,440)
 button(header,792,-7,28,28,'−',function() show(mini) end); button(header,826,-7,28,28,'×',function() full:Hide() end)
 home=CreateFrame('Frame',nil,full); home:SetPoint('TOPLEFT',12,-59); home:SetSize(856,530)
 button(home,4,0,96,28,L('地下城','Dungeons'),function() raid=false; catalogue={}; renderHome(true,true) end); button(home,106,0,96,28,L('团队副本','Raids'),function() raid=true; catalogue={}; renderHome(true,true) end)
 home.search=CreateFrame('EditBox',nil,home,'InputBoxTemplate'); home.search:SetSize(216,26); home.search:SetPoint('TOPLEFT',240,-1); home.search:SetAutoFocus(false); home.search:SetMaxLetters(80); home.search:SetScript('OnEscapePressed',function(self) self:ClearFocus() end); home.search:SetScript('OnTextChanged',function() if grid and home:IsShown() then renderHome(true,false) end end)
 label(home,211,-7,12,L('搜索','Find'),C.muted); home.count=label(home,667,-7,13,'',C.gold,170)
 local gallery=panel(home,0,-39,842,483)
 grid=scroll(gallery,0,-1,842,481)
 detail=CreateFrame('Frame',nil,full); detail:SetPoint('TOPLEFT',12,-59); detail:SetSize(856,530); detail:Hide()
 local banner=panel(detail,0,0,842,72); detail.banner=banner; detail.hero=texture(banner,'ARTWORK'); detail.hero:SetPoint('TOPLEFT',1,-1); detail.hero:SetSize(280,70); local dim=texture(banner,'OVERLAY',{.04,.035,.03,.58}); dim:SetPoint('TOPLEFT',280,0); dim:SetPoint('BOTTOMRIGHT'); detail.title=label(banner,298,-12,21,'',C.gold,530); label(banner,299,-43,12,L('地下城手册  /  首领与掉落','Instance journal  /  Encounters & loot'),C.white)
 local left=panel(detail,0,-80,252,442); detail.left=left; label(left,10,-10,15,L('首领列表','Encounters'),C.gold); detail.bossStatus=label(left,10,-31,11,'',C.muted,230); bossPane=scroll(left,5,-55,242,380)
 local right=panel(detail,262,-80,580,442); detail.right=right; detail.bossIcon=texture(right,'ARTWORK'); detail.bossIcon:SetSize(54,54); detail.bossIcon:SetPoint('TOPLEFT',12,-12); detail.bossTitle=label(right,78,-12,19,'',C.gold,480); detail.desc=label(right,78,-38,12,'',C.muted,480); detail.desc:SetMaxLines(3); label(right,12,-79,15,L('掉落物品','Loot'),C.gold); detail.lootStatus=label(right,12,-101,11,'',C.muted,470); button(right,488,-76,78,27,L('刷新','Refresh'),function() if selectedBoss then openBoss(selectedBoss) elseif selectedInstance then openInstance(selectedInstance) end end); label(right,15,-124,11,L('物品名称','Item'),C.muted); label(right,339,-124,11,L('类别','Category'),C.muted); label(right,462,-124,11,L('默认掉率','DB rate'),C.muted); lootPane=scroll(right,7,-144,565,289)
 local mt=label(mini,10,-10,16,'DungeonLedger',C.gold); button(mini,220,-6,32,25,'+',function() show(full) end); button(mini,258,-6,32,25,'X',function() mini:Hide() end); mini.body=label(mini,10,-42,14,'',C.white,280); button(mini,10,-230,120,24,L('锁定/解锁','Lock/unlock'),function() D.db.ui.lock=not D.db.ui.lock end)
 full:SetScript('OnShow',function() if not full.opened then full.opened=true; renderHome(true,true) end end)
 -- Only the existing mini summary requires a periodic refresh.
 if C_Timer and C_Timer.NewTicker then
  mini:SetScript('OnShow',function()
   if not ticker then
    ticker=C_Timer.NewTicker(1,function()
     local r=D.current()
     if D.active and r and not r.finished then mini.body:SetText(summary(r)..'\n'..reps(r)) end
    end)
   end
  end)
  mini:SetScript('OnHide',function() if ticker then ticker:Cancel(); ticker=nil end end)
 end
 if Minimap then local b=CreateFrame('Button',nil,Minimap); b:SetSize(30,30); b:SetPoint('BOTTOMLEFT',-5,0); b:SetNormalTexture('Interface\\Icons\\INV_Misc_Book_09'); b:RegisterForClicks('LeftButtonUp','RightButtonUp'); b:SetScript('OnClick',function(_,k) if k=='RightButton' then toggle(mini) else toggle(full) end end) end
end
function D.auto(inside) if not mini then return end; if inside then show(mini) else mini:Hide() end end
SLASH_DUNGEONLEDGER1='/dl'; SlashCmdList.DUNGEONLEDGER=function() if full then toggle(full) end end
SLASH_DUNGEONLEDGERMINI1='/dlmini'; SlashCmdList.DUNGEONLEDGERMINI=function() if mini then toggle(mini) end end
