local _, D = ...
local J = {}
D.journal = J

function J.name(entry)
    return D.Locale.Name(entry)
end

function J.scan(raid)
    local entries = {}
    for _, entry in ipairs(D.Database.Pages()) do
        if (entry.raid == true) == raid then entries[#entries + 1] = entry end
    end
    return entries
end

function J.bosses(instance)
    local bosses = instance.bosses
    return bosses, #bosses == 0 and "empty" or nil
end

function J.loot(_, boss)
    local loot = boss.loot
    return loot, #loot == 0 and "empty" or nil
end
