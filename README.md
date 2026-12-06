[![ZD-TV Banner](banner.png)](https://discord.gg/3QkmWJbVJv)

<div align="center">

# ZD-TV

Modern FiveM Television Script | Free & Open Source

![Version](https://img.shields.io/badge/Version-1.2-8B22DD?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

[![Discord](https://img.shields.io/badge/Join-Discord-5865F2?style=for-the-badge&logo=discord)](https://discord.gg/3QkmWJbVJv)
[![Website](https://img.shields.io/badge/Visit-Website-8B22DD?style=for-the-badge)](https://zddevelopment.dpdns.org)
[![Download](https://img.shields.io/badge/Download-ZD--TV-white?style=for-the-badge&logo=github)](https://github.com/zddevelopmenthq/ZD-TV/releases)

</div>

## About ZD-TV

ZD-TV brings interactive televisions to your FiveM server, allowing players to watch videos and listen to media through a modern, customizable interface.

Created by ZayDaDev and published by ZD Development.

## Features

- YouTube, direct MP4 and MP3 support
- Synchronized playback
- Interactive playback timeline
- Custom playback timestamps
- Adjustable volume for nearby viewers
- Optional distance-based volume fading
- ox_target integration
- Customizable television models
- Built-in diagnostics
- Modern and customizable UI
- Free and open-source

## Requirements

- OneSync enabled
- [ox_lib](https://github.com/overextended/ox_lib)
- [ox_target](https://github.com/overextended/ox_target)

## Installation

1. Download the latest release.
2. Extract the resource into your server's resources folder.
3. Make sure the resource folder is named ZayDaDev-TV.
4. Remove any previous version of the resource.
5. Add the following to your server.cfg:

```cfg
ensure ox_lib
ensure ox_target
ensure ZayDaDev-TV
```

6. Restart your server.

## How to Use

1. Approach a supported television.
2. Use ox_target and select Control TV.
3. Enter a supported media URL.
4. Adjust the volume.
5. Select Play media.

Reopen the interface to adjust volume, seek through playback or stop the television.

Press Escape to close the interface.

## Playback Controls

Enter a timestamp such as 2:30 to start playback at two minutes and thirty seconds.

Once the media duration loads, drag the playback slider and release it to seek to another position.

Live streams or media without a known duration use manual timestamp controls.

## Customization

| File | Purpose |
|------|---------|
| config.lua | TV models, texture mappings, range and default volume |
| html/control.css | Interface colors and styling |
| html/logo.webp | Custom branding |

To enable distance-based volume fading:

```lua
Config.DistanceVolume = true
```

## Troubleshooting

- Test a direct HTTPS MP4 link first.
- Some YouTube videos may block embedded playback.
- Expired media URLs may not work.
- Custom MLO televisions may require additional texture mappings.
- Use Diagnostics to inspect television models and render targets.
- GTA texture replacements are global, so the nearest active TV is used.
- Browser autoplay restrictions may affect playback or audio.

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

Looking for custom FiveM development?

ZD Development offers custom scripts, modern interfaces, server setups, MLO installations, bug fixes and more.

- Website: https://zddevelopment.dpdns.org
- Discord: https://discord.gg/3QkmWJbVJv

Found a bug? Open an issue on this repository.

## License

Released under the MIT License.

## Credits

Developer: ZayDaDev

Publisher: ZD Development

---

<div align="center">

Made by ZD Development

If you enjoy this resource, consider starring the repository!

</div>
