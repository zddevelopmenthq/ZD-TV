ZayDaDev TV | Custom Booster Exclusive Script
By ZD Development

REQUIREMENTS: OneSync, ox_lib and ox_target.
1. Extract ZayDaDev-TV into resources. Remove the old TV resource.
2. Add to server.cfg in this order:
ensure ox_lib
ensure ox_target
ensure ZayDaDev-TV
3. Restart the server. Use ox_target on a supported television and select Control TV.
4. Paste a direct MP4/MP3 or YouTube link, select volume and click Play media.
5. Open the menu again to change volume or stop playback. Escape closes the menu.

CUSTOMIZATION: config.lua controls models, texture mappings, range and default volume. html/control.css controls colors; html/logo.webp is the logo.
TROUBLESHOOTING: Try a direct HTTPS MP4 first. YouTube embeds may be blocked and signed CDN links expire. Custom MLO screens may require texture mappings; use Diagnostics for model/render target information. The nearest active TV is used because GTA texture replacements are global. Live FiveM testing is required.

VERSION 1.1
Enter 2:30 in Playback time to start at 2 minutes 30 seconds. For an active TV, click Jump to time to seek without reloading. Apply volume changes the active TV volume for nearby viewers. Volume no longer fades by default; set Config.DistanceVolume = true to enable fading. Playback and seek state are shared. Browser autoplay restrictions and unsupported/expired URLs can still prevent sound or playback. Test direct MP4 and YouTube separately in FiveM.

VERSION 1.2
Open Control TV while media plays. Once duration loads, drag the Playback slider and release to seek. The current and total times appear above it. Live streams or media without duration use manual timestamp controls only. Volume is still adjusted with Apply volume. Test the timeline with a direct MP4 and YouTube in FiveM.
