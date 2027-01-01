local _,D=...
local zh=GetLocale()=='zhCN' or GetLocale()=='zhTW'
local function L(a,b) return zh and a or b end
local full,mini,ticker,home,detail,grid,bossPane,lootPane
local selectedInstance,selectedBoss,raid=false,nil,false
local theme
local function paint(t,c) if t and c then t:SetColorTexture(unpack(c)) end end
local cards,bossRows,lootRows={},{},{}
local lootHeaders={}
local itemInfoCache, requestedItems, visibleItems = {}, {}, {}
local redrawPending=false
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
 local b=CreateFrame('Button',nil,f); b:SetSize(w,h); b:SetPoint('TOPLEFT',x,y); solid(b,{.15,.115,.075,1}); b.baseEdges=border(b); local t=label(b,0,0,13,txt,C.gold); t:ClearAllPoints(); t:SetPoint('CENTER'); local hl=texture(b,'HIGHLIGHT',{.7,.52,.22,.18}); hl:SetAllPoints(); b:SetScript('OnClick',fn); return b
end
local function panel(parent,x,y,w,h)
 local f=CreateFrame('Frame',nil,parent); f:SetPoint('TOPLEFT',x,y); f:SetSize(w,h); solid(f,C.panel); f.baseEdges=border(f); return f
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
 local bar=CreateFrame('Slider',nil,parent); bar:SetPoint('TOPLEFT',x+w-9,y+2); bar:SetSize(8,h-4); bar:SetOrientation('VERTICAL'); bar:SetMinMaxValues(0,1); bar:SetValueStep(1); bar:SetValue(0); solid(bar,{.12,.10,.08,1}); bar:SetThumbTexture('Interface\\Buttons\\UI-ScrollBar-Knob'); local nativeThumb=bar:GetThumbTexture()
 if nativeThumb then nativeThumb:SetSize(8,1); nativeThumb:SetAlpha(0) end
 local thumb=bar:CreateTexture(nil,'OVERLAY')
 thumb:SetColorTexture(.48,.43,.34,1)
 local thumbHeight=12
 local function positionThumb(v)
  local lo,hi=bar:GetMinMaxValues()
  local fraction=hi>lo and math.max(0,math.min(1,(v-lo)/(hi-lo))) or 0
  thumb:ClearAllPoints()
  thumb:SetPoint('TOP',bar,'TOP',0,-(bar:GetHeight()-thumbHeight)*fraction)
 end
 bar:SetScript('OnValueChanged',function(_,v) s:SetVerticalScroll(v); positionThumb(v) end)
 s:SetScript('OnMouseWheel',function(_,delta) local a,b=bar:GetMinMaxValues(); bar:SetValue(math.max(a,math.min(b,bar:GetValue()-delta*80))) end)
 local obj={frame=s,child=child,bar=bar,width=w-13,height=h}
 function obj:resize(content,reset)
  local viewport=s:GetHeight()
  local total=math.max(viewport,content)
  local max=math.max(0,total-viewport)
  child:SetHeight(total)
  local previous=bar:GetValue()
  if thumb then
   local track=bar:GetHeight()
   thumbHeight=math.min(track,math.max(12,track*viewport/total))
   thumb:SetSize(8,thumbHeight)
  end
  bar:SetMinMaxValues(0,math.max(1,max))
  local value=reset and 0 or math.min(max,previous)
  bar:SetValue(value)
  s:SetVerticalScroll(value)
  positionThumb(value)
  if max>0 then bar:Show() else bar:Hide() end
 end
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
local function cover(t,instance,wide)
 local file=journalCovers[instance.key]
 local aliases={deadmines='The Deadmines',stockade='The Stockade',stratholme='Stratholme: Living'}
 local artName=aliases[instance.key] or instance.name
 local art=D.DUNGEON_HOME_ART and D.DUNGEON_HOME_ART[artName]
 local coords=D.DUNGEON_HOME_TEXCOORD and D.DUNGEON_HOME_TEXCOORD[artName]
 if file then
  t:SetTexture(nil)
  local loaded=t:SetTexture('Interface\\AddOns\\DungeonLedger\\Media\\'..file)
  if loaded~=false and t:GetTexture() then
   t:SetTexCoord(.03,.97,wide and .425 or .27,wide and .575 or .73)
   return true
  end
 end
 local asset=art or instance.cover
 if not asset and instance.raid then asset='Interface\\AddOns\\DungeonLedger\\Media\\RaidSkullIcon.tga' end
 if type(asset)=='string' then asset=asset:gsub('ForeverDungeonJournal','DungeonLedger') end
 image(t,asset,'Interface\\Icons\\INV_Misc_Book_09')
 if coords then
  local l,r,top,bottom=unpack(coords); local mid=(top+bottom)/2; local half=(bottom-top)*(wide and .10 or .34)
  t:SetTexCoord(l,r,mid-half,mid+half)
 else t:SetTexCoord(.03,.97,wide and .425 or .32,wide and .575 or .76) end
 return true
end
local media='Interface\\AddOns\\DungeonLedger\\Media\\'
local portraitMasks={}
local function portrait(t,boss)
 local mask=portraitMasks[t]
 if boss.customIcon and not boss.trash then
  if not mask then
   local parent=t:GetParent()
   if parent and parent.CreateMaskTexture and t.AddMaskTexture then
    mask=parent:CreateMaskTexture()
    mask:SetTexture('Interface\\CharacterFrame\\TempPortraitAlphaMask','CLAMPTOBLACKADDITIVE','CLAMPTOBLACKADDITIVE')
    mask:SetAllPoints(t)
    portraitMasks[t]=mask
   end
  end
  if mask and not mask.applied then t:AddMaskTexture(mask); mask.applied=true end
 elseif mask and mask.applied then
  t:RemoveMaskTexture(mask); mask.applied=false
 end
 if boss.trash then image(t,media..'LootBags.tga'); return end
 if boss.customIcon then image(t,boss.customIcon); return end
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
 b.title=label(b,11,-6,16,'',C.gold,width-26); b.title:SetWordWrap(false)
 b.level=label(b,0,0,13,'',C.white)
 b.level:ClearAllPoints(); b.level:SetPoint('BOTTOMLEFT',11,6); local font,size=b.level:GetFont(); if font then b.level:SetFont(font,size,'OUTLINE') end; b.level:SetShadowColor(0,0,0,1); b.level:SetShadowOffset(1,-1)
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
   b.title:SetText(D.journal.name(d)); b.level:SetText('LV '..instanceLevels(d)..' · '..#d.bosses..L(' 位首领',' encounters')); b:Show()
  end
 end
 home.count:SetText(string.format(L('%d 个副本','%d instances'),n)); grid:resize(math.ceil(n/2)*(cardHeight+cardGap)+cardGap,reset)
end
local function questBevel(f,edgeSize)
 for _,e in ipairs(f.baseEdges or {}) do e:Hide() end
 if not BackdropTemplateMixin then return end
 local rim=CreateFrame('Frame',nil,f,'BackdropTemplate')
 rim:SetAllPoints(); rim:SetFrameLevel(f:GetFrameLevel()+1); rim:SetBackdrop({edgeFile='Interface\\Tooltips\\UI-Tooltip-Border',edgeSize=edgeSize or 10})
 rim:SetBackdropBorderColor(.67,.49,.27,1); rim:EnableMouse(false); f.questRim=rim
end
-- Draw both silhouettes on the same physical-pixel grid.
local function encounterCard(f)
 f.fill:Hide()
 local function pixel()
  local h
  if GetPhysicalScreenSize then local _,ph=GetPhysicalScreenSize(); h=ph end
  if not h or h<=0 then h=768 end
  local scale=f:GetEffectiveScale()
  return 768/h/(scale>0 and scale or 1)
 end
 local layouts={}
 local function shape(layer,color,sub,inner)
  local parts={}
  local function add()
   local t=texture(f,layer,color)
   if sub then t:SetDrawLayer(layer,sub) end
   if t.SetSnapToPixelGrid then t:SetSnapToPixelGrid(true) end
   if t.SetTexelSnappingBias then t:SetTexelSnappingBias(0) end
   parts[#parts+1]=t
   return t
  end
  local middle=add()
  local top,bottom={},{}
  for i=1,4 do top[i]=add(); bottom[i]=add() end
  local function layout()
   local p=pixel()
   local edge=inner and p or 0
   local function anchor(t,inset,offset,isBottom)
    local a=isBottom and 'BOTTOM' or 'TOP'
    local y=isBottom and offset or -offset
    t:ClearAllPoints()
    t:SetPoint(a..'LEFT',f,a..'LEFT',inset,y)
    t:SetPoint(a..'RIGHT',f,a..'RIGHT',-inset,y)
    t:SetHeight(p)
   end
   middle:ClearAllPoints()
   middle:SetPoint('TOPLEFT',f,'TOPLEFT',edge,-4*p)
   middle:SetPoint('BOTTOMRIGHT',f,'BOTTOMRIGHT',-edge,4*p)
   for i=1,4 do
    local inset=(4-i)*p
    if inner then inset=inset+p end
    anchor(top[i],inset,(i-1)*p,false)
    anchor(bottom[i],inset,(i-1)*p,true)
   end
   if inner then top[1]:Hide(); bottom[1]:Hide() end
  end
  layouts[#layouts+1]=layout
  layout()
  return {SetColorTexture=function(_,...) for _,t in ipairs(parts) do t:SetColorTexture(...) end end,
   Show=function() for i,t in ipairs(parts) do if not inner or (i~=2 and i~=3) then t:Show() end end end,
   Hide=function() for _,t in ipairs(parts) do t:Hide() end end}
 end
 shape('BACKGROUND',{.43,.33,.21,1},nil,false)
 local function inner(layer,color,sub) return shape(layer,color,sub,true) end
 f.fill=inner('ARTWORK',{.105,.09,.075,1},0)
 f.cardInner=inner
 f:HookScript('OnShow',function() for _,layout in ipairs(layouts) do layout() end end)
end
local function bossRow(i)
 if bossRows[i] then return bossRows[i] end
 local b=CreateFrame('Button',nil,bossPane.child); b:SetSize(bossPane.width,74); b:SetPoint('TOPLEFT',0,-(i-1)*77); solid(b,{.105,.09,.075,1}); encounterCard(b)
 b.sel=b.cardInner('ARTWORK',{.38,.26,.105,.8},1); b.sel:Hide()
 b.icon=texture(b,'OVERLAY'); b.icon:SetSize(50,50); b.icon:SetPoint('LEFT',9,0); b.name=label(b,68,-27,13,'',C.white,bossPane.width-76); b.name:SetWordWrap(false)
 b.dragon=texture(b,'OVERLAY'); b.dragon:SetSize(64,64); b.dragon:SetPoint('CENTER',b.icon); b.dragon:SetTexture(media..'RarePortraitDragonFrame.tga')
 b.badge=b:CreateTexture(nil,'OVERLAY',nil,6); b.badge:SetSize(26,26); b.badge:SetPoint('CENTER',b.icon,'BOTTOMLEFT',8,5); b.badge:SetTexture(media..'BossLevelBadge.tga')
 b.level=b:CreateFontString(nil,'OVERLAY','GameFontHighlightSmall'); b.level:SetPoint('CENTER',b.badge); b.level:SetTextColor(1,1,1)
 b.rare=label(b,bossPane.width-40,-27,12,'',C.gold,34)
 local hl=b.cardInner('HIGHLIGHT',{.9,.7,.3,.14}); b:SetScript('OnClick',function(self) if self.data then openBoss(self.data) end end); bossRows[i]=b; return b
end
local function itemRow(i)
 if lootRows[i] then return lootRows[i] end
 local b=CreateFrame('Button',nil,lootPane.child); b:SetSize(lootPane.width-4,42); b:SetPoint('TOPLEFT',2,-(i-1)*44); solid(b,{.105,.09,.075,1}); encounterCard(b)
 b.icon=texture(b,'OVERLAY'); b.icon:SetSize(32,32); b.icon:SetPoint('LEFT',6,0); b.name=label(b,48,-12,13,'',C.white,275); b.name:SetWordWrap(false); b.category=label(b,330,-13,13,'',C.muted,118); b.category:SetWordWrap(false); b.sub=label(b,lootPane.width-100,-13,13,'',C.muted,92)
 local hl=b.cardInner('HIGHLIGHT',{.8,.6,.25,.12})
 b:SetScript('OnEnter',function(self) if self.data and GameTooltip then GameTooltip:SetOwner(self,'ANCHOR_RIGHT'); GameTooltip:SetHyperlink('item:'..self.data.id); GameTooltip:Show() end end); b:SetScript('OnLeave',function() if GameTooltip then GameTooltip:Hide() end end)
 lootRows[i]=b; return b
end
local function lootGroup(v)
 local c=(v.category or ''):lower()
 local first=c:match('^[^,]+') or c
 if c:find('recipe',1,true) or c:find('blueprint',1,true) then return 4 end
 if first=='relic' or c:find('libram',1,true) or c:find('idol',1,true) or c:find('totem',1,true) or c:find('sigil',1,true) then return 2 end
 local lookup=GetItemInfoInstant or (C_Item and C_Item.GetItemInfoInstant)
 if type(lookup)=='function' then
  local ok,_,_,_,equip,_,class,subclass=pcall(lookup,v.id)
  if ok then
   if equip=='INVTYPE_RELIC' or (class==4 and subclass and subclass>=7 and subclass<=10) then return 2 end
   if class==2 then return 1 elseif class==4 then return 3 elseif class==9 then return 4 end
  end
 end
 if c:find('shield',1,true) or c:find('held in off',1,true) then return 3 end
 if first=='main hand' or first=='one-hand' or first=='two-hand' or first=='ranged' or first=='thrown' or c:find('wand',1,true) then return 1 end
 if first=='off hand' or first=='off-hand' then
  for _,w in ipairs({'axe','dagger','sword','mace','fist weapon','wand','weapon'}) do if c:find(w,1,true) then return 1 end end
  return 3
 end
 local armor={head=true,shoulder=true,chest=true,wrist=true,hands=true,waist=true,legs=true,feet=true,back=true,neck=true,finger=true,trinket=true,shirt=true}
 if armor[first] then return 3 end
 return 5
end
renderItems=function(reset)
 clear(lootRows); clear(lootHeaders)
 visibleItems={}
 local groups={{},{},{},{},{}}
 for _,v in ipairs(items) do local g=lootGroup(v); groups[g][#groups[g]+1]=v end
 local titles={L('武器','Weapons'),L('圣物','Relics'),L('装备','Armor & accessories'),L('图纸与配方','Recipes & plans'),L('其他物品','Other items')}
 local i,y=0,0
 for g,entries in ipairs(groups) do
 if #entries>0 then
  local h=lootHeaders[g]
  if not h then h=label(lootPane.child,8,0,14,'',C.gold,lootPane.width-20); lootHeaders[g]=h end
  h:ClearAllPoints(); h:SetPoint('TOPLEFT',8,-y-5); h:SetText(titles[g]); h:Show(); y=y+28
 for _,v in ipairs(entries) do
  i=i+1
  local b=itemRow(i); b:ClearAllPoints(); b:SetPoint('TOPLEFT',2,-y); y=y+44; b.data=v; paint(b.fill,theme and theme.lootRow or {.105,.09,.075,1})
  visibleItems[v.id]=true
  local name,quality,icon,itemType,itemSubType
  local cached=itemInfoCache[v.id]
  if cached then name,quality,icon,itemType,itemSubType=cached.name,cached.quality,cached.icon,cached.itemType,cached.itemSubType else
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
  if name and icon then itemInfoCache[v.id]={name=name,quality=quality,icon=icon,itemType=itemType,itemSubType=itemSubType}
  elseif not requestedItems[v.id] and C_Item and type(C_Item.RequestLoadItemDataByID)=='function' then
   requestedItems[v.id]=true; pcall(C_Item.RequestLoadItemDataByID,v.id)
  end
  end
  local category=(itemSubType and itemSubType~='' and itemSubType) or (itemType and itemType~='' and itemType) or L('未知','Unknown')
  local parts=D.ContentLocales and D.ContentLocales[GetLocale()]
  parts=parts and parts.slotParts
  if type(v.category)=='string' and v.category~='' then
   category=v.category:gsub('[^,]+',function(s)
    local k=s:match('^%s*(.-)%s*$')
    return (parts and parts[k]) or k
   end)
  end
  b.category:SetText(category)
  local ok=pcall(image,b.icon,icon or v.icon,'Interface\\Icons\\INV_Misc_QuestionMark')
  if not ok then image(b.icon,nil,'Interface\\Icons\\INV_Misc_QuestionMark') end
  b.name:SetText(name or v.name or ('Item '..v.id))
  local color=ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[quality or v.quality or 1]
  if color then b.name:SetTextColor(color.r,color.g,color.b) else tint(b.name,C.white) end
  local rate=type(v.rate)=='number' and string.format('%.2f%%',v.rate) or L('未知','Unknown')
  b.sub:SetText(rate)
  b:Show()
 end
 end end
 lootPane:resize(y,reset)
end
openBoss=function(b)
 if selectedBoss==b then return end
 selectedBoss=b; for _,r in ipairs(bossRows) do if r:IsShown() and r.data==b then r.sel:Show(); tint(r.name,C.gold) else r.sel:Hide(); tint(r.name,C.white) end end
 detail.bossTitle:SetText(D.journal.name(b)); portrait(detail.bossIcon,b); detail.bossIcon:Show()
 local real=not b.trash and not b.recipeTab
 local levels=D.BOSS_LEVELS and D.BOSS_LEVELS[b.fdjDungeon or selectedInstance.name]
 local level=levels and levels[b.name]
 detail.bossDragon:SetShown(real); if b.rare then detail.bossDragon:SetVertexColor(1,1,1) else detail.bossDragon:SetVertexColor(1,.76,.32) end
 detail.bossBadge:SetShown(real and level~=nil); detail.bossLevel:SetShown(real and level~=nil); detail.bossLevel:SetText(level or '')

 local rows,err=D.journal.loot(selectedInstance,b); items=rows or {}; detail.lootStatus:SetText(err and (L('掉落物品','Loot')..' - '..reason()) or string.format(L('掉落物品 (%d)','Loot (%d)'),#items)); renderItems(true)
end
local mode='bosses'
local mapFloor=1
local function questField(q,k)
 local loc=D.ContentLocales and D.ContentLocales[GetLocale()]
 local v=loc and loc.quests and loc.quests[q.id]
 return type(v)=='table' and v[k] or q[k]
end
local questFaction=(UnitFactionGroup and UnitFactionGroup('player')) or 'Alliance'
local questSelected,questExpanded
local ink={.20,.12,.055}
local function rewardText(v)
 return tostring(v):gsub('•',' / '):gsub('·',' / '):gsub('‧',' / '):gsub('▪',' / '):gsub('◆',' / '):gsub('→',' / '):gsub(' ',' ')
end
local _,playerClass=UnitClass('player')
local function classMatches(q)
 if not q.classOnly then return true end
 if type(q.classOnly)=='table' then for _,c in ipairs(q.classOnly) do if tostring(c):upper()==playerClass then return true end end; return false end
 return tostring(q.classOnly):upper()==playerClass
end
local function questFont(t,size)
 local font=GameFontHighlight:GetFont()
 if font then t:SetFont(font,size,'') end
 t:SetShadowOffset(0,0)
end
local function checkTexture(parent)
 local t=texture(parent,'OVERLAY'); t:SetTexture('Interface\\Buttons\\UI-CheckBox-Check'); t:SetVertexColor(.3,1,.25); t:SetSize(22,22); return t
end
local function classIcon(t,q)
 local c=CLASS_ICON_TCOORDS and CLASS_ICON_TCOORDS[playerClass]
 t:SetShown(q.classOnly~=nil and c~=nil)
 if c then t:SetTexture('Interface\\GLUES\\CHARACTERCREATE\\UI-CHARACTERCREATE-CLASSES'); t:SetTexCoord(unpack(c)) end
end
local function questDone(q)
 local id=tonumber(q.id)
 if not id or id<=0 then return false end
 local fn=C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted or IsQuestFlaggedCompleted
 if fn then local ok,v=pcall(fn,id); return ok and v end
 return false
end
local function questMap(q,turnin)
 local start=q.startMap or q.map or (D.QUEST_START_MAPS and D.QUEST_START_MAPS[q.id])
 local spot
 if turnin then spot=q.turninMap or (D.TURNIN_SPOTS and D.TURNIN_SPOTS[q.id]); if not spot and q.pickup==q.turnin then spot=start end else spot=start end
 return type(spot)=='table' and spot.mapID and spot.x and spot.y and spot or nil
end
local function openQuestMap(spot)
 if not spot then return end
 if ShowUIPanel and WorldMapFrame then ShowUIPanel(WorldMapFrame) elseif ToggleWorldMap then ToggleWorldMap() end
 if WorldMapFrame and WorldMapFrame.SetMapID then WorldMapFrame:SetMapID(spot.mapID) end
 if C_Map and C_Map.SetUserWaypoint and UiMapPoint and UiMapPoint.CreateFromCoordinates then
  local ok=pcall(C_Map.SetUserWaypoint,UiMapPoint.CreateFromCoordinates(spot.mapID,spot.x,spot.y))
  if ok and C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then pcall(C_SuperTrack.SetSuperTrackedUserWaypoint,true) end
 end
end
local function shareIndex(q)
 local id=q and tonumber(q.id)
 if not id or not C_QuestLog or not C_QuestLog.GetLogIndexForQuestID or not C_QuestLog.IsPushableQuest then return end
 local index=C_QuestLog.GetLogIndexForQuestID(id)
 if index and index>0 and C_QuestLog.IsPushableQuest(id) then return index end
end
local function updateReward(row)
 local fn=C_Item and C_Item.GetItemInfo or GetItemInfo
 local name,_,quality,_,_,_,_,_,_,icon
 if fn then name,_,quality,_,_,_,_,_,_,icon=fn(row.itemID) end
 row.txt:SetText(name or row.fallbackName or tostring(row.itemID))
 local c=ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[quality or row.fallbackQuality or 1]
 if c then row.txt:SetTextColor(c.r,c.g,c.b) end
 if icon then image(row.icon,icon) end
end
local function questDetail(q)
 local p=detail.questRight
 p.title:SetText(questField(q,'name') or ''); p.check:SetShown(questDone(q)); classIcon(p.class,q)
 p.class:ClearAllPoints(); p.class:SetPoint('TOPLEFT',p.title,'TOPLEFT',math.min(310,p.title:GetStringWidth()+8),0)
 p.level:SetText(tostring(q.requires or q.level or '?')..L('级起可接','+ required'))
 p.share:SetEnabled(shareIndex(q)~=nil); p.share.quest=q; local sc=theme and theme.rowSelected or C.panel; paint(p.share.fill,sc); if p.share.questRim then p.share.questRim:SetBackdropBorderColor(math.min(1,sc[1]+.35),math.min(1,sc[2]+.35),math.min(1,sc[3]+.35),1) end
 p.body:Hide()
 local y=6
 for i,v in ipairs({{L('目标','Objective'),questField(q,'objective')},{L('接取地点','Pickup'),questField(q,'pickup')},{L('交付地点','Turn in'),questField(q,'turnin')}}) do
  local section=p.sections[i]; section.head:SetText(v[1]); section.head:ClearAllPoints(); section.head:SetPoint('TOPLEFT',8,-y)
  section.body:SetText(v[2] or ''); section.body:ClearAllPoints(); section.body:SetPoint('TOPLEFT',8,-y-21)
  section.head:SetShown(v[2]~=nil); section.body:SetShown(v[2]~=nil)
  if i>1 then local b=p.locations[i-1]; b.spot=questMap(q,i==3); b:ClearAllPoints(); b:SetPoint('LEFT',section.head,'RIGHT',7,0); b:SetShown(b.spot~=nil and v[2]~=nil) end
  if v[2] then y=y+21+section.body:GetStringHeight()+14 end
 end
 clear(p.rewards)
 local raw=rewardText(q.rewardSummary or q.rewards or questField(q,'rewards') or '')
 local xp=raw:match('([%d,%.]+)%s*XP') or (D.FOREVER_QUEST_XP_FALLBACK and D.FOREVER_QUEST_XP_FALLBACK[q.id]) or q.liveXPFallback
 local money=raw:match('(%d+g%s*%d*s?%s*%d*c?)') or raw:match('(%d+s%s*%d*c?)') or raw:match('(%d+c)')
 local summary={}
 local names={["Kirin Tor"]="肯瑞托",["Argent Dawn"]="银色黎明",["Darnassus"]="达纳苏斯",["Ironforge"]="铁炉堡",["Stormwind"]="暴风城",["Gnomeregan Exiles"]="诺莫瑞根流亡者",["Thunder Bluff"]="雷霆崖",["Orgrimmar"]="奥格瑞玛",["Undercity"]="幽暗城",["Darkspear Trolls"]="暗矛巨魔",["Booty Bay"]="藏宝海湾",["Ratchet"]="棘齿城",["Alliance"]="联盟",["Horde"]="部落"}
 if xp then summary[#summary+1]={'XP','+'..tostring(xp),'xp'} end
 for faction,amount in raw:gmatch('([%a][%a%s%-]+)%s+%+(%d+)') do
  faction=faction:match('^%s*(.-)%s*$')
  local name=faction
  if GetLocale()=='zhCN' then name=names[faction] or faction end
  summary[#summary+1]={'+'..amount,name}
 end
 if money then
  local coins={}
  local icons={g='Gold',s='Silver',c='Copper'}
  for n,u in money:gmatch('(%d+)%s*([gsc])') do
   coins[#coins+1]=n..' |TInterface\\MoneyFrame\\UI-'..icons[u]..'Icon:15:15:0:0|t'
  end
  if #coins>0 then summary[#summary+1]={table.concat(coins,'  '),'','money'} end
 end
 p.summary:Hide(); p.rewardBadges=p.rewardBadges or {}; clear(p.rewardBadges)
 if #summary>0 then y=y+10 end
 local x=8; local lineHeight=34
 for i,v in ipairs(summary) do
  local badge=p.rewardBadges[i]
  if not badge then
   badge=CreateFrame('Frame',nil,p.scroll.child); badge:SetHeight(32)
   local bg=solid(badge,{.075,.15,.065,1}); bg:ClearAllPoints(); bg:SetPoint('TOPLEFT',4,-4); bg:SetPoint('BOTTOMRIGHT',-4,4)
   questBevel(badge,8)
   badge.amountBg=texture(badge,'ARTWORK',{.19,.46,.12,1}); badge.amountBg:SetPoint('TOPLEFT',5,-5); badge.amountBg:SetHeight(22)
   badge.amount=label(badge,11,-8,13,'',C.white); questFont(badge.amount,13)
   badge.name=label(badge,0,-8,13,'',C.white); questFont(badge.name,13)
   p.rewardBadges[i]=badge
  end
  badge.amount:SetText(v[1]); badge.name:SetText(v[2])
  local aw=math.ceil(badge.amount:GetStringWidth())+12
  local w=aw+math.ceil(badge.name:GetStringWidth())+24
  local isXP=v[3]=='xp'; local isMoney=v[3]=='money'
  paint(badge.fill,isXP and {.13,.27,.14,1} or isMoney and {.32,.23,.075,1} or {.12,.22,.34,1})
  paint(badge.amountBg,isXP and {.25,.48,.24,1} or {.23,.39,.58,1})
  badge.amountBg:SetShown(not isMoney)
  if badge.questRim then
   if isXP then badge.questRim:SetBackdropBorderColor(.32,.49,.30,.85)
   elseif isMoney then badge.questRim:SetBackdropBorderColor(.65,.50,.23,.85)
   else badge.questRim:SetBackdropBorderColor(.31,.44,.60,.85) end
  end
  if x+w>474 and x>8 then x=8; y=y+lineHeight end
  badge.amountBg:SetWidth(aw); badge.amountBg:ClearAllPoints(); badge.amountBg:SetPoint('LEFT',badge,'LEFT',5,0)
  badge.amount:ClearAllPoints(); badge.amount:SetPoint('LEFT',badge,'LEFT',11,0); badge.amount:SetJustifyV('MIDDLE')
  badge.name:ClearAllPoints(); badge.name:SetPoint('LEFT',badge,'LEFT',aw+13,0); badge.name:SetJustifyV('MIDDLE')
  badge:SetWidth(w); badge:ClearAllPoints(); badge:SetPoint('TOPLEFT',x,-y); badge:Show(); x=x+w+6
 end
 if #summary>0 then y=y+lineHeight+5 else y=y+10 end
 local fallback=D.PREREQ_REWARD_ITEMS_FALLBACK and D.PREREQ_REWARD_ITEMS_FALLBACK[q.id]
 local rewards=q.rewardItems
 if not rewards or #rewards==0 then rewards=fallback and fallback.items or {} end
 if #rewards>0 then
  p.rewardLabel:SetText((q.rewardChoice or (fallback and fallback.choice)) and L('选择奖励','Choose a reward') or L('物品奖励','Item rewards'))
  p.rewardLabel:ClearAllPoints(); p.rewardLabel:SetPoint('TOPLEFT',8,-y); p.rewardLabel:Show(); y=y+22
 else p.rewardLabel:Hide() end
 for i,v in ipairs(rewards) do
  local row=p.rewards[i]
  if not row then
   row=button(p.scroll.child,8,0,225,48,'',function() end); questBevel(row,12); row.fill:ClearAllPoints(); row.fill:SetPoint('TOPLEFT',3,-3); row.fill:SetPoint('BOTTOMRIGHT',-3,3)
   row.icon=texture(row,'ARTWORK'); row.icon:SetSize(40,40); row.icon:SetPoint('LEFT',5,0)
   row.txt=label(row,51,-15,13,'',C.white,166); questFont(row.txt,13)
   row:SetScript('OnEnter',function(self) if GameTooltip then GameTooltip:SetOwner(self,'ANCHOR_RIGHT'); GameTooltip:SetHyperlink('item:'..self.itemID); GameTooltip:Show() end end)
   row:SetScript('OnLeave',function() if GameTooltip then GameTooltip:Hide() end end); p.rewards[i]=row
  end
  row.itemID=v[1]; if C_Item and C_Item.RequestLoadItemDataByID then pcall(C_Item.RequestLoadItemDataByID,v[1]) end; local name,_,quality,_,_,_,_,_,_,icon
  if GetItemInfo then name,_,quality,_,_,_,_,_,_,icon=GetItemInfo(v[1]) end
  image(row.icon,icon or (C_Item and C_Item.GetItemIconByID and C_Item.GetItemIconByID(v[1])) or (GetItemIcon and GetItemIcon(v[1])),'Interface\\Icons\\INV_Misc_QuestionMark')
  row.icon:SetTexCoord(.08,.92,.08,.92)
  local color=ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[quality or v[3] or 1]
  if color then row.txt:SetTextColor(color.r,color.g,color.b) else tint(row.txt,C.white) end
  paint(row.fill,theme and theme.lootRow or C.panel); local rc=theme and theme.rowSelected or C.panel; if row.questRim then row.questRim:SetBackdropBorderColor(math.min(1,rc[1]+.38),math.min(1,rc[2]+.38),math.min(1,rc[3]+.38),1) end; row:ClearAllPoints(); row:SetPoint('TOPLEFT',8+((i-1)%2)*233,-y-math.floor((i-1)/2)*52); row.fallbackName=v[2]; row.fallbackQuality=v[3]; updateReward(row); row:Show()
 end
 p.scroll:resize(y+math.ceil(#rewards/2)*52,true)
end
local function showQuests(keep)
 local p=detail.questLeft; clear(p.rows); clear(detail.questRight.rewards)
 local qs={}
 for _,q in ipairs(selectedInstance.quests or {}) do if classMatches(q) and (not q.faction or q.faction=='Both' or q.faction==questFaction or q.faction=='Neutral') then qs[#qs+1]=q end end
 table.sort(qs,function(a,b) local x,y=tonumber(a.requires or a.level) or 0,tonumber(b.requires or b.level) or 0; if x==y then return tostring(a.name)<tostring(b.name) end return x<y end)
 if not keep then questSelected=qs[1]; questExpanded=nil end
 local done=0; for _,q in ipairs(qs) do if questDone(q) then done=done+1 end end
 p.status:SetText(done..' / '..#qs..L(' 个任务',' quests'))
 for side,b in pairs(p.factions) do
  local active=side==questFaction
  local c=theme and theme.rowSelected or {.38,.26,.105,1}
  paint(b.fill,active and c or (theme and theme.row or C.panel))
  if b.questRim then b.questRim:SetBackdropBorderColor(math.min(1,c[1]+.48),math.min(1,c[2]+.48),math.min(1,c[3]+.48),active and 1 or .65) end
 end
 local y,i=0,0; p.groups=p.groups or {}; clear(p.groups); p.steps=p.steps or {}; clear(p.steps); local stepIndex=0
 local function add(q,child,parent)
  i=i+1; local row=p.rows[i]
  if not row then
   row=button(p.scroll.child,0,0,277,54,'',function() end); questBevel(row,12); row.fill:ClearAllPoints(); row.fill:SetPoint('TOPLEFT',3,-3); row.fill:SetPoint('BOTTOMRIGHT',-3,3)
   row.chain=texture(row,'OVERLAY'); row.chain:SetSize(17,17); row.chain:SetPoint('LEFT',row, 'LEFT',200,0); row.chain:SetTexture(media..'QuestChain.tga'); row.icon=texture(row,'ARTWORK'); row.icon:SetSize(18,22); row.icon:SetPoint('LEFT',5,0); row.icon:SetTexture('Interface\\GossipFrame\\AvailableQuestIcon')
   row.txt=label(row,30,-9,13,'',C.gold,166); row.sub=label(row,34,-29,13,'',C.muted,166); row.check=checkTexture(row); row.check:SetPoint('RIGHT',-3,0); row.class=texture(row,'OVERLAY'); row.class:SetSize(18,18); row.class:SetPoint('RIGHT',-32,0); questFont(row.txt,13); questFont(row.sub,13)
   row:SetScript('OnClick',function(self) questSelected=self.quest; questExpanded=self.parentQuest or self.quest; showQuests(true) end); p.rows[i]=row
  end
  row.quest=q; row.parentQuest=parent; row.chain:SetShown(not child and D.QUEST_PREREQ_CHAINS and #(D.QUEST_PREREQ_CHAINS[q.id] or {})>0 or false); local completed=questDone(q)
  paint(row.fill,(q==questSelected or q==questExpanded or (questSelected and q.id==questSelected.id)) and (theme and theme.rowSelected or {.38,.26,.105,1}) or (theme and theme.row or C.panel))
  if row.questRim then row.questRim:SetBackdropBorderColor(completed and .38 or .57,completed and 1 or .40,completed and .30 or .22,1) end
  tint(row.txt,completed and {.35,.85,.3} or C.gold); row.check:SetShown(completed); classIcon(row.class,q)
  row:ClearAllPoints(); row:SetPoint('TOPLEFT',child and 14 or 0,-y); row:SetWidth(p.scroll.width-(child and 14 or 0))
  row.txt:SetText(questField(q,'name') or ''); row.sub:SetText(tostring(q.requires or q.level or '?')..L('级起可接','+ required'))
  row.chain:ClearAllPoints(); row.chain:SetPoint('RIGHT',row.class:IsShown() and -53 or -32,0)
  row:Show(); y=y+56
 end
 for _,q in ipairs(qs) do
  local top=y; add(q)
  local parentRow=p.rows[i]
  parentRow:SetHeight(54)
  local steps=D.QUEST_PREREQ_CHAINS and D.QUEST_PREREQ_CHAINS[q.id] or {}
  if questExpanded==q and #steps>0 then
   local base=y-2
   for n,step in ipairs(steps) do
    local child={}; for k,v in pairs(D.QUEST_PREREQ_DETAILS and D.QUEST_PREREQ_DETAILS[step.id] or {}) do child[k]=v end
    child.id=step.id; child.name=step.name
    if questSelected and questSelected.id==child.id then questSelected=child end
    stepIndex=stepIndex+1
    local row=p.steps[stepIndex]
    if not row then
     row=CreateFrame('Button',nil,p.scroll.child); row:SetHeight(20)
     row.fill=texture(row,'BACKGROUND'); row.fill:SetAllPoints()
     row.txt=label(row,5,-2,13,'',C.gold,205); questFont(row.txt,13)
     row.check=checkTexture(row); row.check:SetSize(16,16); row.check:SetPoint('RIGHT',-5,0)
     row:SetScript('OnClick',function(self) questSelected=self.quest; questExpanded=self.parentQuest; showQuests(true) end)
     p.steps[stepIndex]=row
    end
    row.quest=child; row.parentQuest=q; row:SetFrameLevel(parentRow:GetFrameLevel()+3)
    row:ClearAllPoints(); row:SetPoint('TOPLEFT',30,-base-(n-1)*20); row:SetWidth(p.scroll.width-42)
    paint(row.fill,(questSelected and questSelected.id==child.id) and (theme and theme.rowSelected or {.38,.26,.105,1}) or {.035,.045,.035,1})
    row.txt:SetText(n..'. '..(questField(child,'name') or '')); tint(row.txt,questDone(child) and {.35,.85,.3} or C.gold); row.check:SetShown(questDone(child)); row:Show()
   end
   parentRow:SetHeight(54+#steps*20+8)
   parentRow.icon:ClearAllPoints(); parentRow.icon:SetPoint('TOPLEFT',5,-16)
   parentRow.check:ClearAllPoints(); parentRow.check:SetPoint('TOPRIGHT',-3,-16)
   parentRow.class:ClearAllPoints(); parentRow.class:SetPoint('TOPRIGHT',-32,-18)
   parentRow.chain:ClearAllPoints(); parentRow.chain:SetPoint('TOPRIGHT',parentRow.class:IsShown() and -53 or -32,-18)
   y=top+parentRow:GetHeight()+2
  else
   parentRow.icon:ClearAllPoints(); parentRow.icon:SetPoint('LEFT',5,0)
   parentRow.check:ClearAllPoints(); parentRow.check:SetPoint('RIGHT',-3,0)
   parentRow.class:ClearAllPoints(); parentRow.class:SetPoint('RIGHT',-32,0)
  end
 end
 local overflow=y>p.scroll.height
 local inset=overflow and 17 or 10
 local width=310-2*inset
 p.scroll.frame:ClearAllPoints(); p.scroll.frame:SetPoint('TOPLEFT',p,inset,-60)
 p.scroll.frame:SetWidth(width); p.scroll.child:SetWidth(width); p.scroll.width=width
 for _,row in ipairs(p.rows) do if row:IsShown() then row:SetWidth(width) end end
 for _,row in ipairs(p.steps) do if row:IsShown() then row:SetWidth(width-42) end end
 p.scroll.bar:ClearAllPoints(); p.scroll.bar:SetPoint('TOPRIGHT',p,'TOPRIGHT',-5,-62)
 p.scroll:resize(y,not keep)
 if questSelected then questDetail(questSelected) else detail.questRight.title:SetText(L('暂无任务','No quests')); detail.questRight.body:SetText(''); detail.questRight.level:SetText(''); detail.questRight.summary:Hide(); clear(detail.questRight.rewardBadges or {}); detail.questRight.share:Disable(); detail.questRight.check:Hide(); detail.questRight.class:Hide(); for _,section in ipairs(detail.questRight.sections) do section.head:Hide(); section.body:Hide() end; detail.questRight.rewardLabel:Hide(); for _,b in ipairs(detail.questRight.locations) do b:Hide() end; detail.questRight.scroll:resize(0,true) end
end
local function showMap()
 local p=detail.mapPanel; local data=D.DUNGEON_MAPS and D.DUNGEON_MAPS[selectedInstance.name]
 local floors=data and data.floors or {}; clear(p.markers); clear(p.lines or {}); p.art:Hide()
 mapFloor=math.max(1,math.min(mapFloor,#floors)); local f=floors[mapFloor]
 p.status:SetText(f and (L('楼层 ','Floor ')..mapFloor..' / '..#floors..(f.label and '  '..f.label or '')) or L('暂无地图资源','No map available'))
 if not f then return end
 local asset=f.texture
 if not asset and f.tiles then
  local base=f.tiles:match('([^\\]+)_$')
  if base then asset=media..'Maps\\'..base..'.blp' end
 end
 if not asset then return end
 p.art:SetTexture(asset); p.art:SetTexCoord(0,f.texRight or (f.texture and 1 or 1002/1024),0,f.texBottom or 668/1024); p.art:Show()
 local byFaction=D.MAP_PATHS_FACTION and D.MAP_PATHS_FACTION[selectedInstance.name]
 local paths=(byFaction and byFaction[UnitFactionGroup('player')]) or (D.MAP_PATHS and D.MAP_PATHS[selectedInstance.name])
 p.lines=p.lines or {}
 if not p.routeLayer then p.routeLayer=CreateFrame('Frame',nil,p.holder); p.routeLayer:SetAllPoints(p.holder); p.routeLayer:SetFrameLevel(p.holder:GetFrameLevel()+20); p.routeLayer:EnableMouse(false) end
 local li=0
 if p.routeLayer.CreateLine then
  for _,leg in ipairs(paths and paths[mapFloor] or {}) do
   local pts=leg.pts or {}
   for j=1,#pts-3,2 do
    for pass=1,2 do
     li=li+1; local line=p.lines[li]
     if not line then
      line=p.routeLayer:CreateLine(nil,pass==1 and 'ARTWORK' or 'OVERLAY')
      line:SetThickness(pass==1 and 5 or 3)
      if pass==1 then line:SetColorTexture(0,0,0,1) else line:SetColorTexture(1,.82,.10,1) end
      p.lines[li]=line
     end
     line:SetStartPoint('TOPLEFT',p.holder,pts[j]*570,-pts[j+1]*380)
     line:SetEndPoint('TOPLEFT',p.holder,pts[j+2]*570,-pts[j+3]*380); line:Show()
    end
   end
  end
 end
 local n=0
 for _,m in ipairs(data.bosses or {}) do
  if (m.floor or 1)==mapFloor and m.x and m.y then
   local boss
   for _,v in ipairs(selectedInstance.bosses) do if v.name==m.name then boss=v; break end end
   if boss then
    n=n+1; local row=p.markers[n]
    if not row then row=CreateFrame('Button',nil,p.holder); row:SetSize(30,30); row.icon=texture(row,'ARTWORK'); row.icon:SetAllPoints(); row.dragon=texture(row,'OVERLAY'); row.dragon:SetSize(46.5,46.5); row.dragon:SetPoint('CENTER'); row.dragon:SetTexture('Interface\\Minimap\\MiniMap-TrackingBorder'); row.dragon:SetTexCoord(0,.6,0,.6); row:SetScript('OnEnter',function(self) if GameTooltip then GameTooltip:SetOwner(self,'ANCHOR_RIGHT'); GameTooltip:SetText(D.journal.name(self.boss)); GameTooltip:Show() end end); row:SetScript('OnLeave',function() if GameTooltip then GameTooltip:Hide() end end); p.markers[n]=row end
    row.boss=boss; portrait(row.icon,boss); row.dragon:SetVertexColor(1,1,1)
    row:ClearAllPoints(); row:SetPoint('CENTER',p.holder,'TOPLEFT',m.x*570,-m.y*380); row:Show()
   end
  end
 end
end
local function themeAccent()
 local c=theme and theme.rowSelected or {.39,.235,.075,1}
 local peak=math.max(c[1],c[2],c[3],.01)
 return { .22+.78*c[1]/peak,.22+.78*c[2]/peak,.22+.78*c[3]/peak,1 }
end
local function styleModeTab(b,active)
 b.active=active
 local accent=themeAccent()
 paint(b.fill,active and (theme and theme.rowSelected or {.39,.235,.075,1}) or (theme and theme.row or {.10,.085,.065,1}))
 paint(b.rim,accent); paint(b.bevelTop,accent)
 if b.glow.SetBackdropBorderColor then b.glow:SetBackdropBorderColor(accent[1],accent[2],accent[3],.8) end
 b.rim:SetAlpha(active and 1 or .42)
 b.glow:SetAlpha(active and .65 or 0)
 b.bevelTop:SetAlpha(active and .8 or .32)
 b.bevelBottom:SetAlpha(active and .9 or .65)
 b.caption:SetTextColor(active and 1 or .78,active and .88 or .67,active and .57 or .46)
 b.icon:SetAlpha(active and 1 or .83)
end
local function modeTab(parent,x,txt,kind)
 local b=CreateFrame('Button',nil,parent); b:SetSize(96,32); b:SetPoint('TOPLEFT',x,-21)
 solid(b,{.10,.085,.065,1})
 b.rim=texture(b,'BORDER',{.88,.65,.30,1}); b.rim:SetAllPoints()
 local inner=texture(b,'ARTWORK',{.10,.085,.065,1}); inner:SetPoint('TOPLEFT',1,-1); inner:SetPoint('BOTTOMRIGHT',-1,1); b.fill=inner
 local glow=CreateFrame('Frame',nil,b,BackdropTemplateMixin and 'BackdropTemplate' or nil)
 glow:SetPoint('TOPLEFT',-5,5); glow:SetPoint('BOTTOMRIGHT',5,-5)
 if glow.SetBackdrop then
  glow:SetBackdrop({edgeFile='Interface\\Tooltips\\UI-Tooltip-Border',edgeSize=12})
  glow:SetBackdropBorderColor(1,.68,.22,.8)
 else
  border(glow,{.8,.55,.2})
 end
 glow:EnableMouse(false); b.glow=glow
 b.bevelTop=texture(b,'ARTWORK',{.94,.72,.39,.65}); b.bevelTop:SetPoint('TOPLEFT',2,-2); b.bevelTop:SetPoint('TOPRIGHT',-2,-2); b.bevelTop:SetHeight(1)
 b.bevelBottom=texture(b,'ARTWORK',{.025,.018,.01,1}); b.bevelBottom:SetPoint('BOTTOMLEFT',2,1); b.bevelBottom:SetPoint('BOTTOMRIGHT',-2,1); b.bevelBottom:SetHeight(3)
 local sheen=texture(b,'ARTWORK',{1,.83,.52,.09}); sheen:SetPoint('TOPLEFT',2,-3); sheen:SetPoint('TOPRIGHT',-2,-3); sheen:SetHeight(12)
 b.icon=texture(b,'OVERLAY'); b.icon:SetSize(24,24); b.icon:SetPoint('LEFT',5,0)
 if kind=='map' then b.icon:SetTexture('Interface\\Icons\\Ability_Spy'); b.icon:SetTexCoord(.07,.93,.07,.93)
 elseif kind=='bosses' then b.icon:SetTexture('Interface\\TargetingFrame\\UI-RaidTargetingIcon_8')
 else b.icon:SetTexture('Interface\\GossipFrame\\AvailableQuestIcon'); if b.icon.SetAtlas then pcall(b.icon.SetAtlas,b.icon,'QuestNormal',false) end end
 b.caption=label(b,0,0,13,txt,C.gold); b.caption:ClearAllPoints(); b.caption:SetPoint('CENTER',10,0); b.caption:SetShadowColor(0,0,0,1); b.caption:SetShadowOffset(1,-1)
 local hl=texture(b,'HIGHLIGHT',{1,.76,.32,.16}); hl:SetAllPoints()
 b:SetScript('OnEnter',function(self) self.rim:SetAlpha(1); self.glow:SetAlpha(self.active and .85 or .35); self.bevelTop:SetAlpha(.9) end)
 b:SetScript('OnLeave',function(self) styleModeTab(self,self.active) end)
 b:SetScript('OnMouseDown',function(self) self.icon:SetPoint('LEFT',6,-1); self.caption:SetPoint('CENTER',11,-1) end)
 b:SetScript('OnMouseUp',function(self) self.icon:SetPoint('LEFT',5,0); self.caption:SetPoint('CENTER',10,0) end)
 styleModeTab(b,false); return b
end
local function switchMode(nextMode)
 mode=nextMode
 detail.left:SetShown(mode=='bosses'); detail.right:SetShown(mode=='bosses')
 detail.questLeft:SetShown(mode=='quests'); detail.questRight:SetShown(mode=='quests'); detail.mapPanel:SetShown(mode=='map')
 for k,b in pairs(detail.tabs) do styleModeTab(b,k==mode) end
 if mode=='quests' then showQuests() elseif mode=='map' then showMap() elseif selectedBoss then renderItems(false) end
end
openInstance=function(d)
 selectedInstance=d; selectedBoss=nil; mapFloor=1; theme=D.THEMES[d.name] or D.THEMES[d.key=='stratholme' and 'Stratholme: Living' or d.key=='stockade' and 'The Stockade' or d.key=='deadmines' and 'The Deadmines' or ''];
 paint(detail.left.fill,theme and theme.left or C.panel); paint(detail.right.fill,theme and theme.right or C.panel); paint(detail.banner.fill,theme and theme.header or C.panel); paint(detail.questLeft.fill,theme and theme.left or C.panel); paint(detail.questRight.fill,{.76,.63,.43,1}); paint(detail.mapPanel.fill,theme and theme.right or C.panel); home:Hide(); detail:Show(); full.back:Show(); full.crumb:SetText(D.journal.name(d)); detail.hero:SetShown(cover(detail.hero,d,true)); detail.title:SetText(D.journal.name(d)..'  ·  '..instanceLevels(d))
 local rows,err=D.journal.bosses(d); encounters=rows or {}; clear(bossRows); clear(lootRows); clear(lootHeaders); items={}; lootPane:resize(0,true)
 detail.bossStatus:SetText(err and reason(err) or string.format(L('%d 位首领','%d encounters'),#encounters)); detail.bossTitle:SetText(L('选择首领','Select an encounter')); detail.lootStatus:SetText(L('掉落物品','Loot')); detail.bossIcon:Hide(); detail.bossDragon:Hide(); detail.bossBadge:Hide(); detail.bossLevel:Hide()
 for i,b in ipairs(encounters) do local r=bossRow(i); r.data=b; paint(r.fill,theme and theme.row or {.105,.09,.075,1}); paint(r.sel,theme and theme.rowSelected or {.38,.26,.105,.8}); portrait(r.icon,b); r.name:SetText(D.journal.name(b)); r.sel:Hide()
  local levels=D.BOSS_LEVELS and D.BOSS_LEVELS[b.fdjDungeon or d.name]
  local level=levels and levels[b.name]
  r.badge:SetShown(level~=nil and not b.trash and not b.recipeTab)
  r.level:SetShown(level~=nil and not b.trash and not b.recipeTab); r.level:SetText(level or '')
  r.dragon:SetShown(not b.trash and not b.recipeTab)
  if b.rare then r.dragon:SetVertexColor(1,1,1) else r.dragon:SetVertexColor(1,.76,.32) end
  r.rare:SetText(b.rare and L('稀有','Rare') or ''); r.name:SetWidth(bossPane.width-(b.rare and 112 or 76))
  r:Show() end
 bossPane:resize(math.max(0,#encounters*77-3),true); switchMode('bosses'); if encounters[1] then openBoss(encounters[1]) end
end
function D.update()
 if not full then return end
 if mini:IsShown() then local r=D.current(); mini.body:SetText(summary(r)..'\n'..reps(r)) end
 -- Item rows refresh only on explicit selection or item cache events.
end
function D.itemCache(id,success)
 if not id then return end
 requestedItems[id]=nil
 if success==false then return end
 itemInfoCache[id]=nil
 if not (full and full:IsShown() and detail:IsShown() and mode=='bosses' and selectedBoss and visibleItems[id]) or redrawPending then return end
 local function redraw()
  redrawPending=false
  if full and full:IsShown() and detail:IsShown() and mode=='bosses' and selectedBoss then renderItems(false) end
 end
 if C_Timer and type(C_Timer.After)=='function' then redrawPending=true; C_Timer.After(.25,redraw) else redraw() end
end
function D.init()
 full=frame(866,593,'full'); mini=frame(300,260,'mini')
 local header=panel(full,12,-12,842,43); local logo=texture(header,'ARTWORK'); logo:SetSize(30,30); logo:SetPoint('LEFT',9,0); image(logo,'Interface\\AddOns\\DungeonLedger\\Media\\ForeverIcon.tga'); label(header,48,-10,19,'DungeonLedger',C.gold)
 full.back=button(header,244,-7,62,28,L('返回','Back'),function() renderHome(false,false) end); full.back:Hide(); full.crumb=label(header,320,-12,15,L('地下城','Dungeons'),C.muted,226); full.crumb:SetJustifyH('CENTER')
 local function windowControl(parent,x,kind,action)
  local b=CreateFrame('Button',nil,parent)
  b:SetSize(28,28); b:SetPoint('RIGHT',parent,'RIGHT',x,0)
  local bg=solid(b,{.15,.115,.075,1})
  bg:ClearAllPoints(); bg:SetPoint('TOPLEFT',2,-2); bg:SetPoint('BOTTOMRIGHT',-2,2)
  b.baseEdges=border(b); questBevel(b,10)
  local glyph={}
  local function pixel(x,y,w,h)
   local t=texture(b,'ARTWORK',{.92,.76,.40,1})
   t:SetSize(w,h); t:SetPoint('CENTER',b,'CENTER',x,y); glyph[#glyph+1]=t
  end
  if kind=='Close' then
   for i=-5,5 do pixel(i,i,2,2); if i~=0 then pixel(i,-i,2,2) end end
  else pixel(0,0,12,2) end
  local function style(hover,down)
   local c=hover and (kind=='Close' and {.42,.12,.09,1} or {.30,.22,.10,1}) or {.15,.115,.075,1}
   paint(bg,c)
   if b.questRim then
    if hover then b.questRim:SetBackdropBorderColor(1,.75,.40,1) else b.questRim:SetBackdropBorderColor(.67,.49,.27,1) end
   end
   for _,t in ipairs(glyph) do t:SetAlpha(down and .65 or 1) end
  end
  b:SetScript('OnEnter',function() style(true,false) end)
  b:SetScript('OnLeave',function() style(false,false) end)
  b:SetScript('OnMouseDown',function() style(true,true) end)
  b:SetScript('OnMouseUp',function(self) style(self:IsMouseOver(),false) end)
  b:SetScript('OnClick',action)
  return b
 end
 windowControl(header,-39,'Minimize',function() show(mini) end)
 windowControl(header,-7,'Close',function() full:Hide() end)
 home=CreateFrame('Frame',nil,full); home:SetPoint('TOPLEFT',12,-64); home:SetSize(842,517)
 button(home,4,0,96,28,L('地下城','Dungeons'),function() raid=false; catalogue={}; renderHome(true,true) end); button(home,106,0,96,28,L('团队副本','Raids'),function() raid=true; catalogue={}; renderHome(true,true) end)
 home.search=CreateFrame('EditBox',nil,home,'InputBoxTemplate'); home.search:SetSize(216,26); home.search:SetPoint('TOPLEFT',280,-1); home.search:SetAutoFocus(false); home.search:SetMaxLetters(80); home.search:SetScript('OnEscapePressed',function(self) self:ClearFocus() end); home.search:SetScript('OnTextChanged',function() if grid and home:IsShown() then renderHome(true,false) end end)
 label(home,238,-7,12,L('搜索','Find'),C.muted); home.count=label(home,667,-7,13,'',C.gold,170)
 local gallery=panel(home,0,-39,842,478)
 grid=scroll(gallery,0,-1,842,476)
 detail=CreateFrame('Frame',nil,full); detail:SetPoint('TOPLEFT',12,-64); detail:SetSize(842,517); detail:Hide()
 local banner=panel(detail,0,0,842,72); detail.banner=banner; detail.hero=texture(banner,'ARTWORK'); detail.hero:SetPoint('TOPLEFT',1,-1); detail.hero:SetPoint('BOTTOMRIGHT',-1,1); local dim=texture(banner,'ARTWORK',{.025,.02,.015,.48}); dim:SetAllPoints(detail.hero); detail.title=label(banner,20,-10,24,'',{1,.87,.55},800); local subtitle=label(banner,21,-43,13,L('地下城手册  /  首领与掉落','Instance journal  /  Encounters & loot'),{1,1,1},800); for _,fs in ipairs({detail.title,subtitle}) do local font,size=fs:GetFont(); if font then fs:SetFont(font,size,'OUTLINE') end; fs:SetShadowColor(0,0,0,1); fs:SetShadowOffset(1,-1) end
 local left=panel(detail,0,-80,252,437); detail.left=left; label(left,10,-10,15,L('首领列表','Encounters'),C.gold); detail.bossStatus=label(left,10,-31,11,'',C.muted,230); bossPane=scroll(left,13,-55,239,369)
 local right=panel(detail,262,-80,580,437); detail.right=right; detail.bossIcon=texture(right,'ARTWORK'); detail.bossIcon:SetSize(60,60); detail.bossIcon:SetPoint('TOPLEFT',16,-10); detail.bossDragon=texture(right,'OVERLAY'); detail.bossDragon:SetSize(77,77); detail.bossDragon:SetPoint('CENTER',detail.bossIcon); detail.bossDragon:SetTexture(media..'RarePortraitDragonFrame.tga'); detail.bossBadge=right:CreateTexture(nil,'OVERLAY',nil,6); detail.bossBadge:SetSize(30,30); detail.bossBadge:SetPoint('CENTER',detail.bossIcon,'BOTTOMLEFT',9,5); detail.bossBadge:SetTexture(media..'BossLevelBadge.tga'); detail.bossLevel=right:CreateFontString(nil,'OVERLAY','GameFontHighlightSmall'); detail.bossLevel:SetPoint('CENTER',detail.bossBadge); detail.bossLevel:SetTextColor(1,1,1); detail.bossTitle=label(right,94,-27,19,'',C.gold,460); detail.lootStatus=label(right,12,-89,15,L('掉落物品','Loot'),C.gold,552); label(right,15,-115,13,L('物品名称','Item'),C.muted); label(right,339,-115,13,L('类别','Category'),C.muted); label(right,462,-115,13,L('掉率','Drop Rate'),C.muted); lootPane=scroll(right,7,-135,565,298)
 detail.title:SetWidth(490); detail.tabs={}
 detail.tabs.map=modeTab(banner,518,L('地图','Map'),'map'); detail.tabs.map:SetScript('OnClick',function() switchMode('map') end)
 detail.tabs.bosses=modeTab(banner,622,L('首领','Bosses'),'bosses'); detail.tabs.bosses:SetScript('OnClick',function() switchMode('bosses') end)
 detail.tabs.quests=modeTab(banner,726,L('任务','Quests'),'quests'); detail.tabs.quests:SetScript('OnClick',function() switchMode('quests') end)
 local ql=panel(detail,0,-80,310,437); questBevel(ql,12); detail.questLeft=ql; ql.rows={}; label(ql,10,-10,15,L('任务列表','Quests'),C.gold); ql.status=label(ql,10,-31,12,'',C.muted); ql.scroll=scroll(ql,10,-60,290,367); ql.factions={}; for i,side in ipairs({'Alliance','Horde'}) do local b=button(ql,194+(i-1)*56,-7,50,38,'',function() questFaction=side; showQuests() end); questBevel(b,10); b.fill:ClearAllPoints(); b.fill:SetPoint('TOPLEFT',3,-3); b.fill:SetPoint('BOTTOMRIGHT',-3,3); local t=texture(b,'ARTWORK'); t:SetSize(31,31); t:SetPoint('CENTER'); t:SetTexture(media..side..'.tga'); t:SetTexCoord(.06,.94,.06,.94); ql.factions[side]=b end; ql:Hide()
 local qr=panel(detail,320,-80,522,437); questBevel(qr,12); qr.fill:ClearAllPoints(); qr.fill:SetPoint('TOPLEFT',4,-4); qr.fill:SetPoint('BOTTOMRIGHT',-4,4); detail.questRight=qr; qr.rewards={}; qr.title=label(qr,12,-12,18,'',C.gold,550); qr.scroll=scroll(qr,12,-60,498,365); qr.body=label(qr.scroll.child,8,-5,13,'',C.white,466); qr.body:SetWordWrap(true); tint(qr.body,ink); tint(qr.title,ink); questFont(qr.body,14); questFont(qr.title,18); tint(qr.title,{.94,.75,.29}); qr.title:SetShadowColor(.27,.15,.04,1); qr.title:SetShadowOffset(1,-1); qr.check=checkTexture(qr); qr.check:SetPoint('TOPRIGHT',-12,-10); qr.class=texture(qr,'OVERLAY'); qr.class:SetSize(22,22); qr.class:SetPoint('TOPLEFT',210,-29); qr.level=label(qr,16,-33,12,'',ink); questFont(qr.level,12); qr.share=button(qr,382,-10,90,26,L('共享','Share'),function() end); questBevel(qr.share,10); qr.share.fill:ClearAllPoints(); qr.share.fill:SetPoint('TOPLEFT',3,-3); qr.share.fill:SetPoint('BOTTOMRIGHT',-3,3); qr.share:SetScript('OnClick',function(self) local index=shareIndex(self.quest); if not index then return end; if C_QuestLog.SetSelectedQuest then C_QuestLog.SetSelectedQuest(self.quest.id) elseif SelectQuestLogEntry then SelectQuestLogEntry(index) else return end; if QuestLogPushQuest then QuestLogPushQuest() end end); local line=texture(qr,'ARTWORK',{.38,.24,.12,.32}); line:SetPoint('TOPLEFT',12,-53); line:SetSize(498,1); qr.rewardLabel=label(qr.scroll.child,8,0,17,'',C.gold); tint(qr.rewardLabel,{.94,.75,.29}); qr.rewardLabel:SetShadowColor(.27,.15,.04,1); qr.rewardLabel:SetShadowOffset(1,-1); qr.summary=label(qr.scroll.child,8,0,14,'',ink,466); questFont(qr.summary,14); qr.sections={}; for i=1,3 do local head=label(qr.scroll.child,8,0,14,'',{.52,.33,.11}); local body=label(qr.scroll.child,8,0,14,'',ink,466); body:SetWordWrap(true); questFont(head,14); questFont(body,14); qr.sections[i]={head=head,body=body} end; qr.locations={}; for i=1,2 do local b=CreateFrame('Button',nil,qr.scroll.child); b:SetSize(20,20); b:SetNormalTexture('Interface\\Minimap\\Tracking\\None'); b:SetHighlightTexture('Interface\\Buttons\\ButtonHilight-Square'); b:SetScript('OnClick',function(self) openQuestMap(self.spot) end); qr.locations[i]=b end; qr.title:SetWidth(350); local rewardEvents=CreateFrame('Frame'); rewardEvents:RegisterEvent('GET_ITEM_INFO_RECEIVED'); rewardEvents:SetScript('OnEvent',function(_,_,id,ok) if ok and qr:IsVisible() then for _,row in ipairs(qr.rewards) do if row:IsShown() and row.itemID==id then updateReward(row) end end end end); qr:Hide()
 local mp=panel(detail,0,-80,842,437); detail.mapPanel=mp; mp.markers={}; mp.status=label(mp,140,-12,14,'',C.gold,550); button(mp,12,-6,54,28,'<',function() mapFloor=mapFloor-1; showMap() end); button(mp,74,-6,54,28,'>',function() mapFloor=mapFloor+1; showMap() end)
 mp.holder=CreateFrame('Frame',nil,mp); mp.holder:SetSize(570,380); mp.holder:SetPoint('TOPLEFT',136,-46); mp.art=texture(mp.holder,'ARTWORK'); mp.art:SetAllPoints(); mp:Hide()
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
