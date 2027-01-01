local _,D=...
local R=D.Resources
local native={
 book='Interface\\Icons\\INV_Misc_Book_09',
 unknown='Interface\\Icons\\INV_Misc_QuestionMark',
 check='Interface\\Buttons\\UI-CheckBox-Check',
 map='Interface\\Icons\\Ability_Spy',
 skull='Interface\\TargetingFrame\\UI-RaidTargetingIcon_8',
 quest='Interface\\GossipFrame\\AvailableQuestIcon',
 classes='Interface\\GLUES\\CHARACTERCREATE\\UI-CHARACTERCREATE-CLASSES',
 portraitMask='Interface\\CharacterFrame\\TempPortraitAlphaMask',
 trackingBorder='Interface\\Minimap\\MiniMap-TrackingBorder',
}
local bundled={dragon='RarePortraitDragonFrame.tga',levelBadge='BossLevelBadge.tga',questChain='QuestChain.tga',trash='LootBags.tga',raid='RaidSkullIcon.tga',logo='ForeverIcon.tga',Alliance='Alliance.tga',Horde='Horde.tga'}
function R.Texture(key)
 return native[key] or (bundled[key] and R.Local(bundled[key]))
end
function R.Icon(id,fallback)
 local icon
 if C_Item and C_Item.GetItemIconByID then icon=C_Item.GetItemIconByID(id) end
 if not icon and GetItemIcon then icon=GetItemIcon(id) end
 return icon or fallback or R.Texture('unknown')
end
function R.Portrait(boss)
 if boss.trash then return R.Texture('trash') end
 if boss.customIcon then return R.Normalize(boss.customIcon) end
 return R.Texture('unknown')
end
function R.Cover(instance,file)
 local aliases={deadmines='The Deadmines',stockade='The Stockade',stratholme='Stratholme: Living'}
 local name=aliases[instance.key] or instance.name
 local art=D.DUNGEON_HOME_ART and D.DUNGEON_HOME_ART[name]
 local coords=D.DUNGEON_HOME_TEXCOORD and D.DUNGEON_HOME_TEXCOORD[name]
 return file and R.Local(file),R.Normalize(art or instance.cover or (instance.raid and R.Texture('raid'))),coords
end
function R.Map(f)
 if f.texture then return R.Normalize(f.texture) end
 if type(f.tiles)=='string' then
  local base=f.tiles:match('([^\\]+)_$')
  if base then return R.Local('Maps\\'..base..'.blp') end
 end
end

-- Model frames are owned by their UI row and reused on subsequent selections.
local models=setmetatable({}, {__mode='k'})
function R.HidePortraitModel(texture)
 local model=models[texture]
 if model then model.dlReady=false; model:Hide(); if model.dlMask then model.dlMask:Hide() end end
 texture:SetAlpha(1)
end
function R.ShowPortraitModel(texture,boss)
 R.HidePortraitModel(texture)
 local id=tonumber(boss.displayID)
 if not id or id<=0 or boss.trash or boss.recipeTab or boss.customIcon then return false end
 local parent=texture:GetParent()
 if not parent then return false end
 local model=models[texture]
 if not model then
  local ok,value=pcall(CreateFrame,'PlayerModel',nil,parent)
  if not ok or not value then return false end
  model=value; models[texture]=model
  model:SetPoint('CENTER',texture,'CENTER')
  model:SetFrameLevel(parent:GetFrameLevel()+3)
  model:EnableMouse(false)
 end
 model.dlReady=false
 model:SetFrameLevel(parent:GetFrameLevel()+3)
 model:SetSize(texture:GetWidth()*1.15,texture:GetHeight()*1.15)
 local ok,result=pcall(function()
  model:ClearModel()
  local loaded=model:SetDisplayInfo(id)
  if loaded==false then return false end
  if model.SetPortraitZoom then model:SetPortraitZoom(1) end
  if model.SetFacing then model:SetFacing(0) end
  return true
 end)
 if not ok or not result then model:Hide(); return false end
 model.dlReady=true
 texture:SetAlpha(0)
 if texture:IsShown() then model:Show() end
 if texture.dlPortraitBackground then R.PortraitBackground(texture,texture.dlPortraitBackground) end
 return true
end

-- Opaque scanline corners simulate a circular viewport on solid card backgrounds.
function R.PortraitBackground(texture,color)
 texture.dlPortraitBackground=color
 local model=models[texture]
 if not model or not model.dlReady or not color then return end
 local mask=model.dlMask
 if not mask then
  mask=CreateFrame('Frame',nil,model:GetParent())
  mask:EnableMouse(false); mask:SetAllPoints(model); mask.parts={}
  model.dlMask=mask
 end
 mask:SetFrameLevel(model:GetFrameLevel()+1)
 local w,h=model:GetWidth(),model:GetHeight()
 local radius=math.min(texture:GetWidth(),texture:GetHeight())*.43
 -- Sample at approximately one physical pixel per strip.
 local scale=mask:GetEffectiveScale()
 local physicalHeight=768
 if GetPhysicalScreenSize then local _,ph=GetPhysicalScreenSize(); physicalHeight=ph or physicalHeight end
 local n=math.max(40,math.min(160,math.ceil(h*scale*physicalHeight/768)))
 for i=1,n do
  local y=(i-.5)*h/n-h/2
  local cut=math.max(0,w/2-math.sqrt(math.max(0,radius*radius-y*y)))
  for side=1,2 do
   local j=(i-1)*2+side
   local t=mask.parts[j]
   if not t then t=mask:CreateTexture(nil,'ARTWORK'); mask.parts[j]=t end
   t:SetColorTexture(color[1],color[2],color[3],1)
   t:ClearAllPoints()
   t:SetPoint(side==1 and 'TOPLEFT' or 'TOPRIGHT',mask,side==1 and 'TOPLEFT' or 'TOPRIGHT',0,-(i-1)*h/n)
   t:SetSize(cut,h/n+.02); t:SetShown(cut>0)
  end
 end
 for j=n*2+1,#mask.parts do mask.parts[j]:Hide() end
 mask:Show()
end

-- Prefer the client's generated 2D portrait; keep bundled art on explicit failure.
function R.ApplyPortrait(texture,boss)
 R.HidePortraitModel(texture)
 R.Image(texture,R.Portrait(boss),R.Texture('unknown'))
 local id=tonumber(boss.displayID)
 if not id or id<=0 or boss.trash or boss.customIcon or boss.recipeTab then return false end
 if type(SetPortraitTextureFromCreatureDisplayID)~='function' then return false end
 local ok,result=pcall(SetPortraitTextureFromCreatureDisplayID,texture,id)
 if not ok or result==false then
  R.Image(texture,R.Portrait(boss),R.Texture('unknown'))
  return false
 end
 return true
end
