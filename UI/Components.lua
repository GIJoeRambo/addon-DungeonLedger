local _,D=...
-- Shared native UI primitives. No events or background updates.
local UI={}
D.UI=UI
local function paint(t,c) if t and c then t:SetColorTexture(unpack(c)) end end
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
function UI.windowBorder(f)
 if BackdropTemplateMixin then
  local edge=CreateFrame('Frame',nil,f,'BackdropTemplate'); edge:SetPoint('TOPLEFT',-7,7); edge:SetPoint('BOTTOMRIGHT',7,-7); edge:SetBackdrop({edgeFile='Interface\\DialogFrame\\UI-DialogBox-Border',edgeSize=24}); edge:SetBackdropBorderColor(.82,.69,.46,1)
 else border(f,C.gold) end
end
local function frame(w,h,key)
 local f=CreateFrame('Frame',nil,UIParent); f:SetSize(w,h); f:SetPoint(key=='mini' and 'TOPRIGHT' or 'CENTER',key=='mini' and -180 or 0,key=='mini' and -170 or 0); f:SetClampedToScreen(true); f:SetMovable(true); f:EnableMouse(true); f:RegisterForDrag('LeftButton'); f:SetFrameStrata('DIALOG')
 local bg=solid(f,{.052,.045,.04,.98}); local p=D.db.ui[key]; if p then f:ClearAllPoints(); f:SetPoint(p[1],UIParent,p[2],p[3],p[4]) end
 if key=='full' then local scale=math.min(1,(UIParent:GetWidth()-30)/w,(UIParent:GetHeight()-30)/h); if scale>0 then f:SetScale(scale) end end
 UI.windowBorder(f)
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
 D.Resources.Image(t,asset,fallback)
end
local function questBevel(f,edgeSize)
 for _,e in ipairs(f.baseEdges or {}) do e:Hide() end
 if not BackdropTemplateMixin then return end
 local rim=CreateFrame('Frame',nil,f,'BackdropTemplate')
 rim:SetAllPoints(); rim:SetFrameLevel(f:GetFrameLevel()+1); rim:SetBackdrop({edgeFile='Interface\\Tooltips\\UI-Tooltip-Border',edgeSize=edgeSize or 10})
 rim:SetBackdropBorderColor(.67,.49,.27,1); rim:EnableMouse(false); f.questRim=rim
end
-- Shared card style: physical pixels for the outline and radius.
UI.Style={card={borderWidth=1,borderRadius=4,borderColor={.43,.33,.21,1},background={.105,.09,.075,1},hoverColor={.9,.7,.3,.14},padding=3,gap=3}}
local function encounterCard(f,options)
 options=options or {}
 local style=UI.Style.card
 if f.fill then f.fill:Hide() end
 for _,e in ipairs(f.baseEdges or {}) do e:Hide() end
 local function pixel()
  local h
  if GetPhysicalScreenSize then local _,ph=GetPhysicalScreenSize(); h=ph end
  if not h or h<=0 then h=768 end
  local scale=f:GetEffectiveScale()
  return 768/h/(scale>0 and scale or 1)
 end
 local radius=math.max(0,math.floor(options.borderRadius or style.borderRadius))
 local width=math.max(0,math.floor(options.borderWidth or style.borderWidth))
 local layouts={}
 -- Each scanline is partitioned into disjoint border and interior spans.
 -- Straight edges are single rectangles; corners use fixed pixel cells.
 local function shape(layer,color,sub,isBorder)
  local parts={}
  local function add()
   local t=texture(f,layer,color)
   if sub then t:SetDrawLayer(layer,sub) end
   if t.SetSnapToPixelGrid then t:SetSnapToPixelGrid(true) end
   if t.SetTexelSnappingBias then t:SetTexelSnappingBias(0) end
   parts[#parts+1]=t; return t
  end
  local rows=math.max(radius,width)
  local middle={add(),add()}
  local top,bottom={},{}
  for i=1,rows do top[i]={add(),add()}; bottom[i]={add(),add()} end
  local visible=true
  local function cut(r,y)
   if r<=0 or y>=r then return 0 end
   return math.max(0,math.ceil(r-math.sqrt(math.max(0,r*r-(r-y-.5)^2))-.5))
  end
  local function layout()
   local p=pixel()
   local left,bottomEdge,right,topEdge=f:GetLeft(),f:GetBottom(),f:GetRight(),f:GetTop()
   local dx,dy,w,h=0,0,f:GetWidth(),f:GetHeight()
   if left and bottomEdge and right and topEdge then
    local function snap(v) return math.floor(v/p+.5)*p end
    dx=snap(left)-left; dy=snap(topEdge)-topEdge
    w=snap(right)-snap(left); h=snap(topEdge)-snap(bottomEdge)
   end
   local function rect(t,x,y,r,z)
    t:ClearAllPoints()
    if visible and r>x and z>y then
     t:SetPoint('TOPLEFT',f,'TOPLEFT',dx+x*p,dy-y*p)
     t:SetPoint('BOTTOMRIGHT',f,'TOPLEFT',dx+r*p,dy-z*p)
     t:Show()
    else t:Hide() end
   end
   w=math.floor(w/p+.5); h=math.floor(h/p+.5)
   local function span(pair,y,z,outer,inner,hasInterior)
    if isBorder then
     if hasInterior then rect(pair[1],outer,y,inner,z); rect(pair[2],w-inner,y,w-outer,z)
     else rect(pair[1],outer,y,w-outer,z); pair[2]:Hide() end
    else
     if hasInterior then rect(pair[1],inner,y,w-inner,z) else pair[1]:Hide() end
     pair[2]:Hide()
    end
   end
   span(middle,rows,h-rows,0,width,true)
   for i=1,rows do
    local y=i-1
    local outer=cut(radius,y)
    local inner=width+cut(math.max(0,radius-width),y-width)
    span(top[i],y,y+1,outer,inner,y>=width)
    span(bottom[i],h-y-1,h-y,outer,inner,y>=width)
   end
  end
  layouts[#layouts+1]=layout; layout()
  return {SetColorTexture=function(_,...) for _,t in ipairs(parts) do t:SetColorTexture(...) end end,
   Show=function() visible=true; layout() end,
   Hide=function() visible=false; layout() end}
 end
 local rim=shape('BACKGROUND',options.borderColor or style.borderColor,nil,true)
 f.questRim={SetBackdropBorderColor=function(_,...) rim:SetColorTexture(...) end}
 local function inner(layer,color,sub) return shape(layer,color,sub,false) end
 f.fill=inner('ARTWORK',options.background or style.background,0)
 f.cardInner=inner
 local function refresh() for _,layout in ipairs(layouts) do layout() end end
 f:HookScript('OnShow',refresh)
 f:HookScript('OnSizeChanged',refresh)
 return f
end
function UI.Card(parent,w,h,options)
 options=options or {}
 local f=CreateFrame(options.frameType or 'Button',nil,parent)
 f:SetSize(w,h)
 encounterCard(f,options)
 if options.hover~=false and options.frameType~='Frame' then f.cardInner('HIGHLIGHT',options.hoverColor or UI.Style.card.hoverColor) end
 return f
end
local function questFont(t,size)
 local font=GameFontHighlight:GetFont()
 if font then t:SetFont(font,size,'') end
 t:SetShadowOffset(0,0)
end
local function checkTexture(parent)
 local t=texture(parent,'OVERLAY'); t:SetTexture(D.Resources.Texture('check')); t:SetVertexColor(.3,1,.25); t:SetSize(22,22); return t
end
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
local function clear(rows) for _,r in ipairs(rows) do r:Hide() end end

UI.colors=C
UI.paint=paint
UI.tint=tint
UI.texture=texture
UI.solid=solid
UI.border=border
UI.label=label
UI.button=button
UI.panel=panel
UI.frame=frame
UI.scroll=scroll
UI.image=image
UI.questBevel=questBevel
UI.encounterCard=encounterCard
UI.questFont=questFont
UI.checkTexture=checkTexture
UI.windowControl=windowControl
UI.clear=clear

-- Reusable composite widgets and layout helpers.
local media='Interface\\AddOns\\DungeonLedger\\Media\\'
local function themeAccent(theme)
 local c=theme and theme.rowSelected or {.39,.235,.075,1}
 local peak=math.max(c[1],c[2],c[3],.01)
 return { .22+.78*c[1]/peak,.22+.78*c[2]/peak,.22+.78*c[3]/peak,1 }
end
local function styleModeTab(b,active,theme)
 b.active=active; b.uiTheme=theme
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
local function modeTab(parent,x,txt,kind,theme)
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
 if kind=='map' then b.icon:SetTexture(D.Resources.Texture('map')); b.icon:SetTexCoord(.07,.93,.07,.93)
 elseif kind=='bosses' then b.icon:SetTexture(D.Resources.Texture('skull'))
 else b.icon:SetTexture(D.Resources.Texture('quest')); if b.icon.SetAtlas then pcall(b.icon.SetAtlas,b.icon,'QuestNormal',false) end end
 b.caption=label(b,0,0,13,txt,C.gold); b.caption:ClearAllPoints(); b.caption:SetPoint('CENTER',10,0); b.caption:SetShadowColor(0,0,0,1); b.caption:SetShadowOffset(1,-1)
 local hl=texture(b,'HIGHLIGHT',{1,.76,.32,.16}); hl:SetAllPoints()
 b:SetScript('OnEnter',function(self) self.rim:SetAlpha(1); self.glow:SetAlpha(self.active and .85 or .35); self.bevelTop:SetAlpha(.9) end)
 b:SetScript('OnLeave',function(self) styleModeTab(self,self.active,self.uiTheme) end)
 b:SetScript('OnMouseDown',function(self) self.icon:SetPoint('LEFT',6,-1); self.caption:SetPoint('CENTER',11,-1) end)
 b:SetScript('OnMouseUp',function(self) self.icon:SetPoint('LEFT',5,0); self.caption:SetPoint('CENTER',10,0) end)
 styleModeTab(b,false,theme); return b
end

UI.modeTab=modeTab
UI.styleModeTab=styleModeTab
function UI.rewardBadge(parent)
 local badge
   badge=UI.Card(parent,80,32,{frameType='Frame',background={.075,.15,.065,1}})
   badge.amountBg=texture(badge,'ARTWORK',{.19,.46,.12,1}); badge.amountBg:SetPoint('TOPLEFT',5,-5); badge.amountBg:SetHeight(22)
   badge.amount=label(badge,11,-8,13,'',C.white); questFont(badge.amount,13)
   badge.name=label(badge,0,-8,13,'',C.white); questFont(badge.name,13)
 return badge
end
function UI.setRewardBadge(badge,v)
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
  badge.amountBg:SetWidth(aw); badge.amountBg:ClearAllPoints(); badge.amountBg:SetPoint('LEFT',badge,'LEFT',5,0)
  badge.amount:ClearAllPoints(); badge.amount:SetPoint('LEFT',badge,'LEFT',11,0); badge.amount:SetJustifyV('MIDDLE')
  badge.name:ClearAllPoints(); badge.name:SetPoint('LEFT',badge,'LEFT',aw+13,0); badge.name:SetJustifyV('MIDDLE')
 badge:SetWidth(w); return w
end
function UI.galleryCard(parent,width,height,onClick)
 local b=UI.Card(parent,width,height,{background={.10,.075,.05,1},hoverColor={.85,.65,.25,.17}})
 b.art=texture(b,'ARTWORK'); b.art:SetPoint('TOPLEFT',3,-3); b.art:SetPoint('BOTTOMRIGHT',-3,3)
 local top=texture(b,'OVERLAY',{.025,.02,.017,.68})
 top:SetPoint('TOPLEFT',3,-3); top:SetPoint('TOPRIGHT',-3,-3); top:SetHeight(27)
 b.title=label(b,11,-6,16,'',C.gold,width-26); b.title:SetWordWrap(false)
 b.level=label(b,0,0,13,'',C.white)
 b.level:ClearAllPoints(); b.level:SetPoint('BOTTOMLEFT',11,6); local font,size=b.level:GetFont(); if font then b.level:SetFont(font,size,'OUTLINE') end; b.level:SetShadowColor(0,0,0,1); b.level:SetShadowOffset(1,-1)
 b:SetScript('OnClick',onClick)
 return b
end
function UI.bossCard(parent,width,height,onClick)
 local b=UI.Card(parent,width,height,{hover=false})
 b.sel=b.cardInner('ARTWORK',{.38,.26,.105,.8},1); b.sel:Hide()
 b.icon=texture(b,'OVERLAY'); b.icon:SetSize(50,50); b.icon:SetPoint('LEFT',9,0); b.name=label(b,68,-27,13,'',C.white,width-76); b.name:SetWordWrap(false)
 local rim=CreateFrame('Frame',nil,b); rim:SetAllPoints(b); rim:SetFrameLevel(b:GetFrameLevel()+5); rim:EnableMouse(false)
 b.dragon=texture(rim,'OVERLAY'); b.dragon:SetSize(64,64); b.dragon:SetPoint('CENTER',b.icon); b.dragon:SetTexture(D.Resources.Texture('dragon'))
 b.badge=rim:CreateTexture(nil,'OVERLAY',nil,6); b.badge:SetSize(26,26); b.badge:SetPoint('CENTER',b.icon,'BOTTOMLEFT',8,5); b.badge:SetTexture(D.Resources.Texture('levelBadge'))
 b.level=rim:CreateFontString(nil,'OVERLAY','GameFontHighlightSmall'); b.level:SetPoint('CENTER',b.badge); b.level:SetTextColor(1,1,1)
 b.rare=label(b,width-40,-27,12,'',C.gold,34)
 local hl=b.cardInner('HIGHLIGHT',{.9,.7,.3,.14}); b:SetScript('OnClick',onClick); return b
end
function UI.lootCard(parent,width,height,onClick)
 local b=UI.Card(parent,width,height,{hover=false})
 b.icon=texture(b,'OVERLAY'); b.icon:SetSize(32,32); b.icon:SetPoint('LEFT',6,0); b.name=label(b,48,-12,13,'',C.white,275); b.name:SetWordWrap(false); b.category=label(b,330,-13,13,'',C.muted,118); b.category:SetWordWrap(false); b.sub=label(b,width-96,-13,13,'',C.muted,92)
 local hl=b.cardInner('HIGHLIGHT',{.8,.6,.25,.12})
 b:SetScript('OnEnter',function(self) if self.data and GameTooltip then GameTooltip:SetOwner(self,'ANCHOR_RIGHT'); GameTooltip:SetHyperlink('item:'..self.data.id); GameTooltip:Show() end end); b:SetScript('OnLeave',function() if GameTooltip then GameTooltip:Hide() end end)
 return b
end
function UI.rewardItem(parent)
 local row
   row=UI.Card(parent,225,48); row:SetPoint('TOPLEFT',8,0)
   row.icon=texture(row,'ARTWORK'); row.icon:SetSize(40,40); row.icon:SetPoint('LEFT',5,0)
   row.txt=label(row,51,-15,13,'',C.white,166); questFont(row.txt,13)
 return row
end
function UI.questCard(parent)
 local row
   row=UI.Card(parent,277,54); row:SetPoint('TOPLEFT',0,0)
   row.chain=texture(row,'OVERLAY'); row.chain:SetSize(17,17); row.chain:SetPoint('LEFT',row, 'LEFT',200,0); row.chain:SetTexture(D.Resources.Texture('questChain')); row.icon=texture(row,'ARTWORK'); row.icon:SetSize(18,22); row.icon:SetPoint('LEFT',5,0); row.icon:SetTexture(D.Resources.Texture('quest'))
   row.txt=label(row,30,-9,13,'',C.gold,166); row.sub=label(row,34,-29,13,'',C.muted,166); row.check=checkTexture(row); row.check:SetPoint('RIGHT',-3,0); row.class=texture(row,'OVERLAY'); row.class:SetSize(18,18); row.class:SetPoint('RIGHT',-32,0); questFont(row.txt,13); questFont(row.sub,13)
 return row
end
function UI.questStep(parent)
 local row
     row=UI.Card(parent,235,20,{background={.035,.045,.035,1}})
     row.txt=label(row,5,-2,13,'',C.gold,205); questFont(row.txt,13)
     row.check=checkTexture(row); row.check:SetSize(16,16); row.check:SetPoint('RIGHT',-5,0)
 return row
end
function UI.container(parent,x,y,w,h)
 local f=CreateFrame('Frame',nil,parent); f:SetSize(w,h); f:SetPoint('TOPLEFT',x,y); return f
end
function UI.input(parent,x,y,w,h,maxLetters,onChange)
 local f=CreateFrame('EditBox',nil,parent,'InputBoxTemplate'); f:SetSize(w,h); f:SetPoint('TOPLEFT',x,y); f:SetAutoFocus(false); f:SetMaxLetters(maxLetters); f:SetScript('OnEscapePressed',function(self) self:ClearFocus() end); f:SetScript('OnTextChanged',onChange); return f
end
function UI.gridPosition(index,columns,w,h,gapX,gapY,padX,padY)
 return padX+((index-1)%columns)*(w+gapX),-padY-math.floor((index-1)/columns)*(h+gapY)
end
function UI.placeGrid(f,parent,index,columns,w,h,gapX,gapY,padX,padY)
 local x,y=UI.gridPosition(index,columns,w,h,gapX,gapY,padX,padY)
 f:ClearAllPoints(); f:SetPoint('TOPLEFT',parent,'TOPLEFT',x,y)
end
function UI.inset(t,p)
 t:ClearAllPoints(); t:SetPoint('TOPLEFT',p,-p); t:SetPoint('BOTTOMRIGHT',-p,p)
end
function UI.icon(parent,size,asset,layer)
 local t=texture(parent,layer or 'ARTWORK'); t:SetSize(size,size); if asset then image(t,asset) end; return t
end

function UI.detailPortrait(parent,target)
 local rim=CreateFrame('Frame',nil,parent); rim:SetAllPoints(parent); rim:SetFrameLevel(parent:GetFrameLevel()+5); rim:EnableMouse(false)
 target.bossIcon=texture(parent,'ARTWORK'); target.bossIcon:SetSize(72,72); target.bossIcon:SetPoint('TOPLEFT',10,-4); target.bossDragon=texture(rim,'OVERLAY'); target.bossDragon:SetSize(90,90); target.bossDragon:SetPoint('CENTER',target.bossIcon); target.bossDragon:SetTexture(D.Resources.Texture('dragon')); target.bossBadge=rim:CreateTexture(nil,'OVERLAY',nil,6); target.bossBadge:SetSize(30,30); target.bossBadge:SetPoint('CENTER',target.bossIcon,'BOTTOMLEFT',9,5); target.bossBadge:SetTexture(D.Resources.Texture('levelBadge')); target.bossLevel=rim:CreateFontString(nil,'OVERLAY','GameFontHighlightSmall'); target.bossLevel:SetPoint('CENTER',target.bossBadge); target.bossLevel:SetTextColor(1,1,1); 
end

function UI.mapMarker(parent)
 local row
 row=CreateFrame('Button',nil,parent); row:SetSize(30,30); row.icon=texture(row,'ARTWORK'); row.icon:SetAllPoints(); row.dragon=texture(row,'OVERLAY'); row.dragon:SetSize(46.5,46.5); row.dragon:SetPoint('CENTER'); row.dragon:SetTexture(D.Resources.Texture('trackingBorder')); row.dragon:SetTexCoord(0,.6,0,.6); 
 return row
end

function UI.locationButton(parent)
 local b=CreateFrame('Button',nil,parent); b:SetSize(20,20); b:SetNormalTexture('Interface\\Minimap\\Tracking\\None'); b:SetHighlightTexture('Interface\\Buttons\\ButtonHilight-Square'); 
 return b
end

function UI.minimapButton(parent)
 local b=CreateFrame('Button',nil,parent); b:SetSize(30,30); b:SetPoint('BOTTOMLEFT',-5,0); b:SetNormalTexture(D.Resources.Texture('book')); b:RegisterForClicks('LeftButtonUp','RightButtonUp'); 
 return b
end

function UI.overlay(parent,level)
 local f=CreateFrame('Frame',nil,parent); f:SetAllPoints(parent); f:SetFrameLevel(parent:GetFrameLevel()+level); f:EnableMouse(false); return f
end
