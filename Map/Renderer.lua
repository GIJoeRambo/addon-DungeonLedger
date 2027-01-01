local _,D=...
local M={}; D.MapRenderer=M
function M.Clear(p)
 for _,t in ipairs(p.nativeTiles or {}) do t:Hide() end
end
function M.Draw(p,f)
 M.Clear(p)
 if not f or not f.tiles then return false end
 p.nativeTiles=p.nativeTiles or {}
 local w,h=p.holder:GetWidth(),p.holder:GetHeight()
 local valid=true
 for i,v in ipairs(f.tiles) do
  local t=p.nativeTiles[i]
  if not t then t=p.holder:CreateTexture(nil,'BACKGROUND'); p.nativeTiles[i]=t end
  local ok,result=pcall(t.SetTexture,t,v[1],'CLAMPTOBLACKADDITIVE','CLAMPTOBLACKADDITIVE','TRILINEAR')
  if not ok or result==false then valid=false; break end
  t:SetTexCoord(0,1,1,1,0,0,1,0)
  t:SetDrawLayer('BACKGROUND',v[6])
  t:SetSize(v[4]*w/1002,v[5]*h/668)
  t:ClearAllPoints(); t:SetPoint('TOPLEFT',p.holder,'TOPLEFT',v[2]*w/1002,-v[3]*h/668); t:Show()
 end
 if not valid then M.Clear(p) end
 return valid
end
