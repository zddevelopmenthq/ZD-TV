![ZD-TV Banner](./banner.png)

<div align="center">

# ZD-TV

Modern FiveM Television Script | Free & Open Source

![Version](https://img.shields.io/badge/Version-1.2-8B22DD?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

![ESX](https://img.shields.io/badge/ESX-Compatible-success?style=for-the-badge)
![QBCore](https://img.shields.io/badge/QBCore-Compatible-success?style=for-the-badge)
![Qbox](https://img.shields.io/badge/Qbox-Compatible-success?style=for-the-badge)
![Standalone](https://img.shields.io/badge/Standalone-Yes-8B22DD?style=for-the-badge)

[![Discord](https://img.shields.io/badge/Join-Discord-5865F2?style=for-the-badge&logo=discord)](https://discord.gg/3QkmWJbVJv)
[![Website](https://img.shields.io/badge/Visit-Website-8B22DD?style=for-the-badge)](https://zddevelopment.dpdns.org)
[![Download](https://img.shields.io/badge/Download-ZD--TV-white?style=for-the-badge&logo=github)](https://github.com/zddevelopmenthq/ZD-TV/releases)

</div>

---

## About ZD-TV

ZD-TV brings interactive televisions to your FiveM server, allowing players to watch videos and listen to media through a modern, customizable interface.

Designed to provide an immersive entertainment experience while remaining independent of server frameworks.

Created by ZayDaDev and published by ZD Development.

## Features

- YouTube, direct MP4 and MP3 support
- Synchronized playback
- Interactive playback timeline
- Current and total playback time display
- Custom playback timestamps
- Adjustable volume for nearby viewers
- Optional distance-based volume fading
- ox_target integration
- Customizable television models
- Built-in diagnostics
- Modern and customizable UI
- ESX, QBCore, and Qbox compatibility
- Framework-independent resource
- No SQL database required
- Free and open-source

## Framework Compatibility

| Framework | Compatibility |
|-----------|---------------|
| ESX | ✅ Compatible |
| QBCore | ✅ Compatible |
| Qbox | ✅ Compatible |
| Standalone | ✅ Compatible |

ZD-TV does not require any specific FiveM framework.

Compatibility is based on its standalone architecture. Live testing across every framework has not been completed.

All required dependencies must be installed regardless of your framework.

## Requirements

- FiveM server
- OneSync enabled
- [ox_lib](https://github.com/overextended/ox_lib)
- [ox_target](https://github.com/overextended/ox_target)

No SQL database or framework-specific dependencies are required.

**QBCore users:** ox_target is required even if your server already uses qb-target.

## Installation

1. Download the latest release.
2. Extract the resource into your server's resources folder.
3. Make sure the resource folder is named `ZayDaDev-TV`.
4. Remove any previous version of the resource.
5. Add the following to your server.cfg:

```cfg
ensure ox_lib
ensure ox_target
ensure ZayDaDev-TV
```

6. Restart your server.
7. Approach a supported television and test the resource.

## How to Use

1. Approach a supported television.
2. Use ox_target and select **Control TV**.
3. Enter a supported media URL.
4. Adjust the volume.
5. Select **Play Media**.

Reopen the interface to adjust volume, seek through playback, or stop the television.

Press Escape to close the interface.

## Playback Controls

Enter a timestamp such as `2:30` to start playback at two minutes and thirty seconds.

Once the media duration loads, drag the playback slider and release it to seek to another position.

Live streams or media without a known duration use manual timestamp controls.

## Supported Media

| Media Type | Support |
|------------|---------|
| YouTube Videos | ✅ Supported |
| Direct MP4 URLs | ✅ Supported |
| Direct MP3 URLs | ✅ Supported |

Some media providers may restrict embedded playback.

## Customization

| File | Purpose |
|------|---------|
| `config.lua` | TV models, texture mappings, range and default volume |
| `html/control.css` | Interface colors and styling |
| `html/logo.webp` | Custom branding |

To enable distance-based volume fading:

```lua
Config.DistanceVolume = true
```

Server owners can customize the interface and supported television models to match their community's branding.

## Troubleshooting

- Ensure ox_lib and ox_target start before ZD-TV.
- Verify that OneSync is enabled.
- Test a direct HTTPS MP4 link first.
- Some YouTube videos may block embedded playback.
- Expired media URLs may not work.
- Custom MLO televisions may require additional texture mappings.
- Use Diagnostics to inspect television models and render targets.
- GTA texture replacements are global, so the nearest active TV is used.
- Browser autoplay restrictions may affect playback or audio.
- Check the F8 console and server console for errors.

Test the resource in FiveM before using it on a live server.

## Changelog

### Version 1.2

- Interactive playback slider
- Current and total playback time display
- Improved playback controls

### Version 1.1

- Custom playback timestamps
- Jump-to-time functionality
- Shared playback and seek state
- Adjustable volume for nearby viewers
- Optional distance-based volume fading

## Support & Community

Need assistance, found a bug, or have a suggestion?

Join the official ZD Development community.

- Website: https://zddevelopment.dpdns.org
- Discord: https://discord.gg/3QkmWJbVJv

ZD Development offers custom FiveM scripts, modern interfaces, server development, MLO installations, websites, bug fixes, and more.

Found a bug? Open an issue on this repository.

## License

Released under the MIT License.

See the `LICENSE` file for more information.

## Credits

**Developed by:** ZayDaDev

**Published by:** ZD Development

---

<div align="center">

### ZD Development

Custom FiveM Resources, Websites & Server Development

If you enjoy this resource, consider starring the repository!

[![GitHub Stars](https://img.shields.io/github/stars/zddevelopmenthq/ZD-TV?style=for-the-badge&color=8B22DD)](https://github.com/zddevelopmenthq/ZD-TV)

</div>
