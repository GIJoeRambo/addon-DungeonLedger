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
local function questFont(t,size)
 local font=GameFontHighlight:GetFont()
 if font then t:SetFont(font,size,'') end
 t:SetShadowOffset(0,0)
end
local function checkTexture(parent)
 local t=texture(parent,'OVERLAY'); t:SetTexture('Interface\\Buttons\\UI-CheckBox-Check'); t:SetVertexColor(.3,1,.25); t:SetSize(22,22); return t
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
