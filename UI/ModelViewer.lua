local _,D=...
local UI=D.UI
local V={}; D.ModelViewer=V
local f,model,owner
local zh=GetLocale()=="zhCN" or GetLocale()=="zhTW"
local function L(a,b) return zh and a or b end
local function place()
 if not f or not owner then return end
 local scale=owner:GetEffectiveScale()/UIParent:GetEffectiveScale()
 local left,right=owner:GetLeft(),owner:GetRight()
 if not left or not right then return end
 local roomR=UIParent:GetWidth()-right*scale-8
 local roomL=left*scale-8
 local side=roomR>=300*scale or roomR>=roomL
 local room=side and roomR or roomL
 f:SetWidth(math.max(120,math.min(300,room/scale-22)))
 f:SetHeight(owner:GetHeight())
 f:ClearAllPoints()
 if side then f:SetPoint("TOPLEFT",owner,"TOPRIGHT",14,0)
 else f:SetPoint("TOPRIGHT",owner,"TOPLEFT",-14,0) end
end
function V.Hide()
 if not f then return end
 f:Hide()
end
local function create(parent)
 owner=parent
 f=CreateFrame("Frame",nil,parent)
 f:SetSize(300,parent:GetHeight()); f:SetClampedToScreen(true)
 f:SetFrameLevel(parent:GetFrameLevel()+10); f:EnableMouse(true)
 UI.solid(f,{.052,.045,.04,.98}); UI.windowBorder(f)
 local close=UI.button(f,0,0,26,26,"X",V.Hide)
 close:ClearAllPoints(); close:SetPoint("TOPRIGHT",-7,-7)
 f.name=UI.label(f,12,-12,16,"",UI.colors.gold)
 f.name:SetPoint("RIGHT",f,"RIGHT",-40,0)
 f.level=UI.label(f,12,-38,12,"",UI.colors.muted)
 local viewport=CreateFrame("Frame",nil,f)
 viewport:SetPoint("TOPLEFT",8,-62); viewport:SetPoint("BOTTOMRIGHT",-8,45)
 UI.solid(viewport,{.018,.016,.014,1}); UI.border(viewport)
 f.status=viewport:CreateFontString(nil,"OVERLAY","GameFontNormal")
 f.status:SetPoint("LEFT",12,0); f.status:SetPoint("RIGHT",-12,0)
 f.status:SetJustifyH("CENTER")
 local ok,m=pcall(CreateFrame,"PlayerModel",nil,viewport)
 if ok and m then
  model=m; model:SetAllPoints(viewport); model:EnableMouse(true); model:EnableMouseWheel(true)
  model:SetScript("OnMouseDown",function(self,button)
   if button~="LeftButton" or not self.SetFacing then return end
   self.dragX,self.dragY=GetCursorPosition(); self.dragFacing=self.facing or 0; self.dragZ=self.panZ or 0; self.dragAxis=nil
   self:SetScript("OnUpdate",function(s)
    local x,y=GetCursorPosition()
    local dx,dy=x-s.dragX,y-s.dragY
    local scale=s:GetEffectiveScale()
    if not s.dragAxis then
     if math.max(math.abs(dx),math.abs(dy))<5*scale then return end
     s.dragAxis=math.abs(dx)>=math.abs(dy) and "horizontal" or "vertical"
    end
    if s.dragAxis=="horizontal" then
     s.facing=s.dragFacing+dx*.008
     s:SetFacing(s.facing)
    elseif s.SetPosition then
     local z=math.max(-3,math.min(3,s.dragZ+dy/scale*.006))
     local ok=pcall(s.SetPosition,s,0,0,z)
     if ok then s.panZ=z end
    end
   end)
  end)
  local function stop(self) self:SetScript("OnUpdate",nil); self.dragX=nil; self.dragY=nil; self.dragAxis=nil end
  model:SetScript("OnMouseUp",stop)
  model:SetScript("OnHide",stop)
  model:SetScript("OnMouseWheel",function(self,delta)
   if not self.SetModelScale then return end
   self.zoom=math.max(.45,math.min(2.5,(self.zoom or 1)*(delta>0 and 1.12 or 1/1.12)))
   self:SetModelScale(self.zoom)
  end)
 end
 local hint=UI.label(f,0,0,11,L("拖动旋转/移动 · 滚轮缩放","Drag to rotate/pan · Scroll to zoom"),UI.colors.muted)
 hint:ClearAllPoints(); hint:SetPoint("BOTTOM",0,14)
 f:SetScript("OnHide",function()
  if model then model:SetScript("OnUpdate",nil); model:Hide(); pcall(model.ClearModel,model) end
 end)
 parent:HookScript("OnHide",V.Hide)
 parent:HookScript("OnDragStop",place)
 parent:HookScript("OnSizeChanged",place)
 f:Hide()
end
function V.Show(parent,boss,level)
 if not boss or boss.trash or boss.recipeTab then V.Hide(); return end
 if not f then create(parent) end
 place()
 f.name:SetText(D.journal.name(boss))
 f.level:SetText(level and (L("等级 ","Level ")..level) or "")
 f.status:SetText(L("暂无可用模型","Model unavailable"))
 f.status:Show()
 if model then
  model:Hide()
  local id=tonumber(boss.displayID)
  local ok,loaded=pcall(function()
   model:ClearModel()
   if not id or id<=0 then return false end
   if model:SetDisplayInfo(id)==false then return false end
   if model.SetPortraitZoom then model:SetPortraitZoom(0) end
   if model.SetModelScale then model:SetModelScale(1) end
   if model.SetFacing then model:SetFacing(0) end
   if model.SetPosition then pcall(model.SetPosition,model,0,0,0) end
   model.facing=0; model.zoom=1; model.panZ=0
   return true
  end)
  if ok and loaded then f.status:Hide(); model:Show() end
 end
 f:Show()
end
