-- ZD Development | Custom Booster Exclusive Script
local tvs, screens = {}, {}
local syncTime, syncTick = 0, 0
local function position(data)
    return math.max(0, (data.offset or 0) + syncTime - data.started + (GetGameTimer() - syncTick) / 1000)
end
local renderId = nil
local renderModel = nil
local renderName = nil
local function notify(message)
    lib.notify({ title = 'ZayDaDev TV', description = message, type = 'inform' })
end
RegisterNetEvent('zaydadev-tv:message', notify)

-- Map objects are usually not networked. A stable location/model key works for them.
local function tvKey(entity)
    local c = GetEntityCoords(entity)
    return ('%s:%.1f:%.1f:%.1f'):format(GetEntityModel(entity), c.x, c.y, c.z)
end
local function removeScreen(key)
    local screen = screens[key]
    if screen then
        if screen.dui then DestroyDui(screen.dui) end
        screens[key] = nil
    end
end
local function clearReplacements()
    for _, entry in ipairs(Config.TextureReplacements) do
        RemoveReplaceTexture(entry.originalDict, entry.originalName)
    end
end
-- GTA TV models can use a named render target rather than a replaceable texture.
-- Render the DUI into that target every frame while a nearby TV is playing.
local function setupRenderTarget(model)
    if renderId and renderModel == model then return renderId end
    renderId, renderModel, renderName = nil, nil, nil
    for _, name in ipairs(Config.RenderTargetNames) do
        if not IsNamedRendertargetRegistered(name) then RegisterNamedRendertarget(name, false) end
    end
    LinkNamedRendertarget(model)
    if IsNamedRendertargetLinked(model) then
        local name = Config.ModelRenderTargets[model] or 'tvscreen'
        local id = GetNamedRendertargetRenderId(name)
        if id and id > 0 and id ~= GetDefaultScriptRendertargetRenderId() then
            renderId, renderModel, renderName = id, model, name
            return id
        end
    end
    return nil
end

CreateThread(function()
    while true do
        local sleep = 500
        local ped = PlayerPedId()
        local pos = GetEntityCoords(ped)
        for key, screen in pairs(screens) do
            local data = tvs[key]
            if data and screen.dui and #(pos - vector3(data.x, data.y, data.z)) < Config.StreamDistance then
                if screen.model then
                    local rt = setupRenderTarget(screen.model)
                    if rt then
                        sleep = 0
                        SetTextRenderId(rt)
                        SetScriptGfxDrawOrder(4)
                        SetScriptGfxDrawBehindPausemenu(true)
                        DrawSprite(screen.txdName, 'screen', 0.5, 0.5, 1.0, 1.0, 0.0, 255, 255, 255, 255)
                        SetTextRenderId(GetDefaultScriptRendertargetRenderId())
                    end
                end
            end
        end
        Wait(sleep)
    end
end)

-- Encode URLs before placing them inside the DUI page query string.
-- Discord CDN links contain &, =, and ? which must stay inside value.
local function encodeURIComponent(value)
    return (tostring(value):gsub('([^%w%-%._~])', function(c)
        return ('%%%02X'):format(string.byte(c))
    end))
end

local function refreshScreens()
    -- AddReplaceTexture is GLOBAL for each texture name: one feed per texture mapping.
    -- We choose the closest active TV; multiple identical TVs cannot show separate feeds.
    local ped = PlayerPedId()
    local pos = GetEntityCoords(ped)
    local nearestKey, nearestDistance
    for key, data in pairs(tvs) do
        local coords = vector3(data.x, data.y, data.z)
        local dist = #(pos - coords)
        if dist <= Config.StreamDistance then
            if not nearestDistance or dist < nearestDistance then
                nearestKey, nearestDistance = key, dist
            end
        end
    end
    for key in pairs(screens) do
        if key ~= nearestKey then removeScreen(key) end
    end
    if not nearestKey then clearReplacements() return end
    local data = tvs[nearestKey]
    local s = screens[nearestKey]
    if not s or s.revision ~= data.revision or s.value ~= data.value or s.kind ~= data.kind then
        removeScreen(nearestKey)
        clearReplacements()
        local url = ('https://cfx-nui-%s/html/index.html?kind=%s&value=%s&start=%s&volume=%s&seekRevision=%s&revision=%s'):format(GetCurrentResourceName(), encodeURIComponent(data.kind), encodeURIComponent(data.value), position(data), (data.volume or 0)/100, data.seekRevision or 0, data.revision)
        local dui = CreateDui(url, 1280, 720)
        local deadline = GetGameTimer() + 10000
        while not IsDuiAvailable(dui) and GetGameTimer() < deadline do Wait(50) end
        if not IsDuiAvailable(dui) then
            DestroyDui(dui)
            print("[ZayDaDev TV] DUI initialization timed out")
            return
        end
        if tvs[nearestKey] ~= data then DestroyDui(dui) return end
        local txdName = 'zaydadev_tv_screen_' .. tostring(GetGameTimer())
        local txd = CreateRuntimeTxd(txdName)
        CreateRuntimeTextureFromDuiHandle(txd, 'screen', GetDuiHandle(dui))
        screens[nearestKey] = { dui = dui, kind = data.kind, value = data.value, revision = data.revision, txdName = txdName, model = data.model }
        print("[ZayDaDev TV] DUI ready: " .. data.kind .. " model " .. tostring(data.model))
        for _, entry in ipairs(Config.TextureReplacements) do
            AddReplaceTexture(entry.originalDict, entry.originalName, txdName, 'screen')
        end
    end
    local fade = Config.DistanceVolume and math.max(0, 1 - nearestDistance / Config.StreamDistance) or 1
    local volume = (data.volume or 0) * fade / 100
    SendDuiMessage(screens[nearestKey].dui, json.encode({ action = 'state', value = volume, position = position(data), seekRevision = data.seekRevision or 0 }))
end

RegisterNetEvent('zaydadev-tv:sync', function(state, serverTime)
    syncTime, syncTick = serverTime or 0, GetGameTimer()
    tvs = state or {}
    for key in pairs(screens) do
        if not tvs[key] then removeScreen(key) end
    end
end)

local selectedTV
RegisterNUICallback('mediaProgress', function(data, cb)
    local duration, current = tonumber(data.duration), tonumber(data.current)
    if duration and current and duration > 0 and duration <= 86400 and current >= 0 and current <= duration + 2 then
        for _, screen in pairs(screens) do
            if screen.revision == tonumber(data.revision) then
                screen.duration, screen.current, screen.progressTick = duration, current, GetGameTimer()
            end
        end
    end
    cb({ok=true})
end)
local function menuProgress()
    if not selectedTV or not DoesEntityExist(selectedTV) then return {active=false,position=0} end
    local key = tvKey(selectedTV)
    local data, screen = tvs[key], screens[key]
    local duration = screen and data and screen.revision == data.revision and screen.duration or 0
    local current = data and position(data) or 0
    if duration > 0 and screen.progressTick and GetGameTimer() - screen.progressTick < 2500 then current = screen.current end
    return {active=data ~= nil,position=current,duration=duration}
end
CreateThread(function()
    while true do
        Wait(500)
        if selectedTV then local progress = menuProgress(); progress.action = 'progress'; SendNUIMessage(progress) end
    end
end)
local function closeControl()
    selectedTV = nil
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
end
local function controlTV(entity)
    if not DoesEntityExist(entity) then return end
    selectedTV = entity
    local existing = tvs[tvKey(entity)]
    SetNuiFocus(true, true)
    local progress = menuProgress(); progress.action = 'open'; progress.volume = existing and existing.volume or Config.DefaultVolume; SendNUIMessage(progress)
end
RegisterNUICallback('close', function(_, cb) closeControl(); cb({ok=true}) end)
RegisterNUICallback('control', function(data, cb)
    local entity = selectedTV
    if not entity or not DoesEntityExist(entity) then closeControl(); cb({ok=false}); return end
    local c = GetEntityCoords(entity)
    if #(GetEntityCoords(PlayerPedId()) - c) > Config.TargetDistance + 1.0 then closeControl(); cb({ok=false}); return end
    local key, model = tvKey(entity), GetEntityModel(entity)
    if data.action == 'play' and type(data.url) == 'string' and #data.url <= Config.MaxUrlLength then
        TriggerServerEvent('zaydadev-tv:set', key, model, c.x, c.y, c.z, data.url, data.volume, data.position)
    elseif data.action == 'stop' then TriggerServerEvent('zaydadev-tv:stop', key)
    elseif data.action == 'volume' then TriggerServerEvent('zaydadev-tv:volume', key, data.volume)
    elseif data.action == 'seek' then TriggerServerEvent('zaydadev-tv:seek', key, data.position)
    elseif data.action == 'debug' then
        local target = setupRenderTarget(model)
        notify(('Model: %s | Render target: %s'):format(model, target and tostring(target) or 'NOT LINKED'))
    else cb({ok=false}); return end
    if data.action ~= 'volume' and data.action ~= 'seek' then closeControl() end
    cb({ok=true})
end)

CreateThread(function()
    exports.ox_target:addModel(Config.Models, {
        { name = 'zaydadev_tv_control', icon = 'fa-solid fa-tv', label = 'Control TV', distance = Config.TargetDistance,
          onSelect = function(data) controlTV(data.entity) end }
    })
    TriggerServerEvent('zaydadev-tv:requestSync')
    while true do
        Wait(500)
        refreshScreens()
    end
end)
AddEventHandler('onResourceStop', function(resource)
    if resource ~= GetCurrentResourceName() then return end
    closeControl()
    for key in pairs(screens) do removeScreen(key) end
    clearReplacements()
    exports.ox_target:removeModel(Config.Models, 'zaydadev_tv_control')
end)
