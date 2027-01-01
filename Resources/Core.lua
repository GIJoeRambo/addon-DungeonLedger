local _,D=...
local R={}; D.Resources=R
local root='Interface\\AddOns\\DungeonLedger\\Media\\'
function R.Local(file) return root..file:gsub('/','\\') end
function R.Normalize(asset)
 if type(asset)=='string' then return (asset:gsub('Interface\\AddOns\\ForeverDungeonJournal\\','Interface\\AddOns\\DungeonLedger\\')) end
 return asset
end
function R.Apply(t,asset,...)
 if not asset then return false end
 local ok,result=pcall(t.SetTexture,t,R.Normalize(asset),...)
 return ok and result~=false and t:GetTexture()~=nil
end
function R.Image(t,asset,fallback)
 if not R.Apply(t,asset) and not R.Apply(t,fallback) then R.Apply(t,R.Texture('book')) end
 t:SetTexCoord(0,1,0,1)
end
function R.Font(fs,size,flags)
 local font=fs:GetFont()
 if font then fs:SetFont(font,size,flags or '') end
end
