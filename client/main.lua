local QBCore = exports['qb-core']:GetCoreObject()
local isUIOpen = false
local resourceList = {}

-- Toggle UI
local function ToggleUI()
    isUIOpen = not isUIOpen
    SetNuiFocus(isUIOpen, isUIOpen)
    SendNUIMessage({
        action = 'toggleUI',
        show = isUIOpen
    })
    
    if isUIOpen then
        RefreshResourceList()
    end
end

-- Request resource list from server
function RefreshResourceList()
    QBCore.Functions.TriggerCallback('qb-scriptview:server:getResources', function(resources)
        resourceList = resources
        SendNUIMessage({
            action = 'updateResources',
            resources = resources
        })
    end)
end

-- Command to toggle script viewer
RegisterCommand('scriptview', function()
    if Config.UseAcePermissions then
        QBCore.Functions.TriggerCallback('qb-scriptview:server:hasPermission', function(hasPermission)
            if hasPermission then
                ToggleUI()
            else
                QBCore.Functions.Notify('You do not have permission to use this command', 'error')
            end
        end)
    else
        ToggleUI()
    end
end, false)

RegisterCommand('scripts', function()
    if Config.UseAcePermissions then
        QBCore.Functions.TriggerCallback('qb-scriptview:server:hasPermission', function(hasPermission)
            if hasPermission then
                ToggleUI()
            else
                QBCore.Functions.Notify('You do not have permission to use this command', 'error')
            end
        end)
    else
        ToggleUI()
    end
end, false)

-- NUI Callbacks
RegisterNUICallback('close', function(data, cb)
    isUIOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({
        action = 'toggleUI',
        show = false
    })
    cb('ok')
end)

RegisterNUICallback('refresh', function(data, cb)
    RefreshResourceList()
    cb('ok')
end)

RegisterNUICallback('restartResource', function(data, cb)
    if data.resource then
        TriggerServerEvent('qb-scriptview:server:restartResource', data.resource)
    end
    cb('ok')
end)

RegisterNUICallback('stopResource', function(data, cb)
    if data.resource then
        TriggerServerEvent('qb-scriptview:server:stopResource', data.resource)
    end
    cb('ok')
end)

RegisterNUICallback('startResource', function(data, cb)
    if data.resource then
        TriggerServerEvent('qb-scriptview:server:startResource', data.resource)
    end
    cb('ok')
end)

-- Auto refresh if enabled
if Config.RefreshInterval > 0 then
    CreateThread(function()
        while true do
            Wait(Config.RefreshInterval)
            if isUIOpen then
                RefreshResourceList()
            end
        end
    end)
end
