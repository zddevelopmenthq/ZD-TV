-- ZayDaDev Development | Booster Exclusive
Config = {}
Config.TargetDistance = 3.0
Config.StreamDistance = 35.0
Config.DefaultVolume = 35
Config.DistanceVolume = false -- true enables gradual volume fade with distance
Config.MaxUrlLength = 600
Config.Models = {
    `prop_tv_flat_01`, `prop_tv_flat_02`, `prop_tv_flat_03`, `prop_tv_flat_michael`,
    `prop_tv_01`, `prop_tv_02`, `prop_tv_03`, `prop_tv_04`, `prop_tv_05`,
    `prop_trev_tv_01`, `prop_cs_tv_stand`, `prop_tv_test`,
    `des_tvsmash_start`, `prop_tv_flat_01_screen`
}
-- Model texture names vary. Add your MLO-specific texture dictionary/name pairs here.
Config.TextureReplacements = {
    { originalDict = 'prop_tv_flat_01', originalName = 'prop_tv_flat_01_screen' },
    { originalDict = 'prop_tv_flat_02', originalName = 'prop_tv_flat_02_screen' },
    { originalDict = 'prop_tv_flat_03', originalName = 'prop_tv_flat_03_screen' },
}

-- GTA built-in TV screen render targets; diagnostics reports whether one links.
Config.RenderTargetNames = { 'tvscreen', 'tvscreen_2' }

Config.ModelRenderTargets = {} -- Override individual model hashes here if needed.
Config.TextureReplacements[#Config.TextureReplacements + 1] = { originalDict = 'prop_tv_flat_01', originalName = 'script_rt_tvscreen' }
Config.TextureReplacements[#Config.TextureReplacements + 1] = { originalDict = 'prop_tv_flat_02', originalName = 'script_rt_tvscreen' }
