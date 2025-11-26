local QBCore = exports['qb-core']:GetCoreObject()

-- Get all resources
local function GetAllResources()
    local resources = {}
    local numResources = GetNumResources()
    
    for i = 0, numResources - 1 do
        local resourceName = GetResourceByFindIndex(i)
        if resourceName then
            local state = GetResourceState(resourceName)
            local metadata = GetResourceMetadata(resourceName, 'description', 0) or 'No description'
            local author = GetResourceMetadata(resourceName, 'author', 0) or 'Unknown'
            local version = GetResourceMetadata(resourceName, 'version', 0) or 'N/A'
            
            table.insert(resources, {
                name = resourceName,
                state = state,
                description = metadata,
                author = author,
                version = version,
                isStarted = state == 'started' or state == 'starting'
            })
        end
    end
    
    -- Sort alphabetically
    table.sort(resources, function(a, b)
        return a.name < b.name
    end)
    
    return resources
end

-- Check if player has permission
QBCore.Functions.CreateCallback('qb-scriptview:server:hasPermission', function(source, cb)
    if Config.UseAcePermissions then
        cb(IsPlayerAceAllowed(source, Config.AcePermission))
    else
        cb(true)
    end
end)

-- Get resources callback
QBCore.Functions.CreateCallback('qb-scriptview:server:getResources', function(source, cb)
    if Config.UseAcePermissions then
        if not IsPlayerAceAllowed(source, Config.AcePermission) then
            cb({})
            return
        end
    end
    
    local resources = GetAllResources()
    cb(resources)
end)

-- Restart resource
RegisterNetEvent('qb-scriptview:server:restartResource', function(resourceName)
    local src = source
    
    if Config.UseAcePermissions and not IsPlayerAceAllowed(src, Config.AcePermission) then
        TriggerClientEvent('QBCore:Notify', src, 'No permission', 'error')
        return
    end
    
    if GetResourceState(resourceName) ~= 'missing' then
        ExecuteCommand('restart ' .. resourceName)
        TriggerClientEvent('QBCore:Notify', src, 'Resource ' .. resourceName .. ' restarted', 'success')
        
        -- Log the action
        local Player = QBCore.Functions.GetPlayer(src)
        local playerName = Player and Player.PlayerData.name or GetPlayerName(src)
        print(('[qb-scriptview] %s (%s) restarted resource: %s'):format(playerName, src, resourceName))
    else
        TriggerClientEvent('QBCore:Notify', src, 'Resource not found', 'error')
    end
end)

-- Stop resource
RegisterNetEvent('qb-scriptview:server:stopResource', function(resourceName)
    local src = source
    
    if Config.UseAcePermissions and not IsPlayerAceAllowed(src, Config.AcePermission) then
        TriggerClientEvent('QBCore:Notify', src, 'No permission', 'error')
        return
    end
    
    if GetResourceState(resourceName) == 'started' then
        ExecuteCommand('stop ' .. resourceName)
        TriggerClientEvent('QBCore:Notify', src, 'Resource ' .. resourceName .. ' stopped', 'success')
        
        -- Log the action
        local Player = QBCore.Functions.GetPlayer(src)
        local playerName = Player and Player.PlayerData.name or GetPlayerName(src)
        print(('[qb-scriptview] %s (%s) stopped resource: %s'):format(playerName, src, resourceName))
    else
        TriggerClientEvent('QBCore:Notify', src, 'Resource is not running', 'error')
    end
end)

-- Start resource
RegisterNetEvent('qb-scriptview:server:startResource', function(resourceName)
    local src = source
    
    if Config.UseAcePermissions and not IsPlayerAceAllowed(src, Config.AcePermission) then
        TriggerClientEvent('QBCore:Notify', src, 'No permission', 'error')
        return
    end
    
    if GetResourceState(resourceName) == 'stopped' then
        ExecuteCommand('ensure ' .. resourceName)
        TriggerClientEvent('QBCore:Notify', src, 'Resource ' .. resourceName .. ' started', 'success')
        
        -- Log the action
        local Player = QBCore.Functions.GetPlayer(src)
        local playerName = Player and Player.PlayerData.name or GetPlayerName(src)
        print(('[qb-scriptview] %s (%s) started resource: %s'):format(playerName, src, resourceName))
    else
        TriggerClientEvent('QBCore:Notify', src, 'Resource is already running', 'error')
    end
end)
