-- ZayDaDev Development | Booster Exclusive
local televisions = {}
local revision = 0
local function sync(target)
    TriggerClientEvent('zaydadev-tv:sync', target, televisions, os.time())
end
local function seconds(value)
    local n = tonumber(value)
    if not n or n ~= n or n < 0 or n > 86400 then return nil end
    return math.floor(n)
end
local allowedModels = {}
local function hash32(model) return math.floor(model) & 0xffffffff end
for _, model in ipairs(Config.Models) do allowedModels[hash32(model)] = true end
local function validUrl(url)
    if type(url) ~= 'string' or #url > Config.MaxUrlLength then return end
    url = url:match('^%s*(.-)%s*$')
    if not url:match('^https?://') then return end
    local id = url:match('^https?://[%w%.%-]*youtube%.com/watch%?[^%s]*[?&]v=([%w_%-]+)')
        or url:match('^https?://[%w%.%-]*youtube%.com/watch%?v=([%w_%-]+)')
        or url:match('^https?://youtu%.be/([%w_%-]+)')
        or url:match('^https?://[%w%.%-]*youtube%.com/shorts/([%w_%-]+)')
        or url:match('^https?://[%w%.%-]*youtube%.com/embed/([%w_%-]+)')
    if id and #id == 11 then return 'youtube', id end
    if url:lower():match('%.mp3$') or url:lower():match('%.mp3[?&#]') then return 'mp3', url end
    if url:lower():match('%.mp4$') or url:lower():match('%.mp4[?&#]') then return 'mp4', url end
end
local function near(source, x, y, z)
    local ped = GetPlayerPed(source)
    if ped == 0 then return false end
    return #(GetEntityCoords(ped) - vector3(x, y, z)) <= Config.TargetDistance + 3.0
end
local function validKey(key, model, x, y, z)
    if type(key) ~= 'string' or #key > 100 then return false end
    if model % 1 ~= 0 or math.abs(model) > 4294967295 then return false end
    if not allowedModels[hash32(model)] then return false end
    local km, kx, ky, kz = key:match('^(-?%d+):(-?%d+%.%d):(-?%d+%.%d):(-?%d+%.%d)$')
    if not km or hash32(tonumber(km)) ~= hash32(model) then return false end
    return math.abs(tonumber(kx)-x) <= 0.11 and math.abs(tonumber(ky)-y) <= 0.11 and math.abs(tonumber(kz)-z) <= 0.11
end
RegisterNetEvent('zaydadev-tv:requestSync', function()
    sync(source)
end)
RegisterNetEvent('zaydadev-tv:set', function(key, model, x, y, z, url, volume, offset)
    local src = source
    model, x, y, z = tonumber(model), tonumber(x), tonumber(y), tonumber(z)
    if not (model and x and y and z) then return end
    if not validKey(key, model, x, y, z) then
        print(('[ZayDaDev TV] Rejected model/key: %s / %s'):format(model, tostring(key)))
        TriggerClientEvent('zaydadev-tv:message', src, 'TV model or location key rejected. Check server console.')
        return
    end
    if not near(src, x, y, z) then
        TriggerClientEvent('zaydadev-tv:message', src, 'TV distance check failed. Move closer and try again.')
        return
    end
    local kind, value = validUrl(url)
    if not kind then
        TriggerClientEvent('zaydadev-tv:message', src, 'Paste a valid YouTube, MP4, or MP3 link.')
        return
    end
    TriggerClientEvent('zaydadev-tv:message', src, 'TV URL accepted. Loading media...')
    revision = revision + 1
    televisions[key] = { revision = revision, seekRevision = 0, offset = seconds(offset) or 0, kind = kind, value = value, volume = math.floor(math.max(0, math.min(100, tonumber(volume) or Config.DefaultVolume))), started = os.time(), model = model, x = x, y = y, z = z }
    sync(-1)
end)
RegisterNetEvent('zaydadev-tv:stop', function(key)
    local tv = televisions[key]
    if not tv or not near(source, tv.x, tv.y, tv.z) then return end
    televisions[key] = nil
    sync(-1)
end)
RegisterNetEvent('zaydadev-tv:volume', function(key, volume)
    local tv = televisions[key]
    if not tv or not near(source, tv.x, tv.y, tv.z) then return end
    tv.volume = math.floor(math.max(0, math.min(100, tonumber(volume) or 0)))
    sync(-1)
end)

RegisterNetEvent('zaydadev-tv:seek', function(key, value)
    local tv = televisions[key]
    local offset = seconds(value)
    if not tv or not offset or not near(source, tv.x, tv.y, tv.z) then return end
    tv.offset, tv.started = offset, os.time()
    tv.seekRevision = tv.seekRevision + 1
    sync(-1)
end)
