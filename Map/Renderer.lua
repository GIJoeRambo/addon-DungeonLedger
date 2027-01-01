local _,D=...
local M={}; D.MapRenderer=M
function M.Clear(p)
 for _,t in ipairs(p.nativeTiles or {}) do t:Hide() end
end
function M.Draw(p,f,paper)
 M.Clear(p)
 if not f then return false end
 local tiles=f.tiles
 if paper then
  if not f.paper then return false end
  tiles={}
  for i,id in ipairs(f.paper) do local x=((i-1)%4)*256; local y=math.floor((i-1)/4)*256; local w,h=math.min(256,1002-x),math.min(256,668-y); if w>0 and h>0 then tiles[#tiles+1]={id,x,y,w,h,0,0,0,h/256,w/256,0,w/256,h/256,0} end end
 end
 if not tiles or #tiles==0 then return false end
 p.nativeTiles=p.nativeTiles or {}
 local w,h=p.holder:GetWidth(),p.holder:GetHeight()
 local valid=true
 for i,v in ipairs(tiles) do
  local t=p.nativeTiles[i]
  if not t then t=p.holder:CreateTexture(nil,'BACKGROUND'); p.nativeTiles[i]=t end
  if type(v[1])~='number' or v[1]<=0 then valid=false; break end
  local ok=D.Resources.Apply(t,v[1],'CLAMPTOBLACKADDITIVE','CLAMPTOBLACKADDITIVE','TRILINEAR')
  if not ok then valid=false; break end
  t:SetTexCoord(v[6],v[7],v[8],v[9],v[10],v[11],v[12],v[13])
  t:SetDrawLayer('BACKGROUND',math.max(-8,math.min(7,v[14] or 0)))
  t:SetSize(v[4]*w/1002,v[5]*h/668)
  t:ClearAllPoints(); t:SetPoint('TOPLEFT',p.holder,'TOPLEFT',v[2]*w/1002,-v[3]*h/668); t:Show()
 end
 if not valid then M.Clear(p) end
 return valid
end
