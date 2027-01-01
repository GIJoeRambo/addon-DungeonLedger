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
 local file=D.portraits and D.portraits[boss.displayID or 0]
 return file and R.Local(file) or R.Texture('unknown')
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
