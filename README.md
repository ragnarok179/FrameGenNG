# FrameGenNG

FrameGenNG adds **Frame Generation** to **Options → Graphics** in BeamNG.drive. Your selected upscaler determines which Frame Generation technology is available.

## Compatibility

| BeamNG upscaler | Frame Generation | Multiplier | DX12 | Vulkan | HDR | Status |
| --- | --- | --- | :---: | :---: | :---: | --- |
| DLSS | NVIDIA DLSS-G | 2×, 3×, 4× | Yes | No | Yes | |
| XeSS | Intel XeSS-FG | 2× | Yes | No | Yes | |
| FSR 3 | AMD FSR Frame Generation | 2× | Yes | Yes | Yes | Experimental |
| FSR 4 | AMD FSR Frame Generation | 2× | Yes | No | Yes | Experimental |

- **DLSS** supports GeForce RTX 20–50 series and corresponding professional RTX models. RTX 20 and 30 use a compatibility layer. Start with **2×**, especially on RTX 40, where higher multipliers may cause uneven frame pacing.
- **XeSS** requires a GPU and driver that support XeSS-FG. XeSS upscaling alone does not guarantee support.
- **FSR** requires a GPU that supports FSR Frame Generation. Use FSR 3 or FSR 4 if available in BeamNG. **FSR 3 (Custom)** is unsupported. Some ghosting may remain around moving objects, wheels and shadows.

Almost all NVIDIA RTX graphics cards have been officially tested.
No AMD or Intel cards have been officially tested yet.

## Requirements

- Windows 10 version 2004 or later, or Windows 11 (64-bit)
- BeamNG.drive running in DirectX 12 or Vulkan (FSR 3 Frame Generation only)
- An up-to-date GPU driver and enough free VRAM
- Hardware-accelerated GPU scheduling enabled for DLSS-G

## Using Frame Generation

Frame Generation inserts images between frames rendered by the game. With 2×, 60 FPS can reach 120 displayed FPS. With 3×, 30 FPS can reach 90. A low base rate still feels sluggish, even at 4×.

You can switch upscalers while playing. **Restart BeamNG to switch Frame Generation technologies.** Frame Generation pauses when you leave the upscaler selected at launch and can resume if you switch back.

BeamNG's FPS counter shows the base frame rate. On NVIDIA GPUs, press **Alt+R** to check displayed FPS and GPU usage in the NVIDIA App overlay. For steadier performance, cap your base FPS to keep GPU usage around 80–90%.

I still recommend a baseline of at least 30 fps while playing. The higher your base frame rate, the better the quality of the frame generation will be. If you are using a steering wheel, it is preferable to have at least 60 fps (as recommended by BeamNG), because the game does not calculate force feedback based on the generated frames—only on the base frames.

## Quick installation

1. Close BeamNG.drive and download the ZIP from the [latest release](https://github.com/ragnarok179/FrameGenNG/releases/latest). (not the SHA-256).
2. Extract the `FrameGenNG` folder directly into the BeamNG root folder. (You can find it through Steam: Library → Right-click BeamNG.drive → Manage → Browse local files.)
3. Open `FrameGenNG Manager.vbs`.
4. Select **Install**.
5. Start BeamNG in **DirectX 12** or **Vulkan** and open **Options → Graphics**.
6. Select a compatible upscaler from the table above. Restart BeamNG if prompted, then enable **Frame Generation** below the upscaling settings.

BeamNG will warn about `dxgi.dll` and, on RTX 20/30, `d3d12.dll`. This is expected: these proxy libraries load the FrameGenNG graphics layer. Select **Cancel** in that warning if you do not want BeamNG to show it again.

Other graphics injectors or wrappers that install their own `dxgi.dll` or `d3d12.dll` next to the BeamNG executable may conflict with FrameGenNG. Remove or disable the other injector before installing FrameGenNG.

The Steam Overlay remains available for Steam Input and Steam Controller support. Other known third-party overlays stay blocked by the Frame Generation renderer for stability.

## Safe removal and recovery

Close BeamNG and select **Uninstall → Uninstall** in the manager. After removal succeeds, you can delete the `FrameGenNG` folder from the game directory. Leaving it there is harmless.

The manager backs up existing user overrides and creates restore points before major changes. Use **Restore Points** to create a backup or restore a compatible version. Keep `FrameGenNG\backups` in your BeamNG user folder until removal is complete.

## Diagnostics and repairs

In the event of an issue, the best course of action is to send me the advanced diagnostic report. **If the problem persists, uninstall the mod using its manager** to restore the game files to their original state.

Open **Diagnostics** to check your installation, enable advanced logging, reproduce the issue, close BeamNG and select **Export diagnostic bundle**. Review the ZIP in `FrameGenNG\diagnostics\exports` before sharing it, as logs may contain local paths.

## After a BeamNG update or file modifications

Close the game and select **Uninstall → Reinstall after BeamNG update**. This rebuilds the interface and HDR integration from the updated game files while keeping your Frame Generation settings. If the manager reports a conflicting DLL, leave the replacement file in place and check for a compatible FrameGenNG release.

## Automatic updates

The manager checks for stable releases when it opens. Select **Update to v…** to download, verify and install the update automatically. Open **Details** to see progress.

If BeamNG runs into issues later on, or if frame generation stops working, it is highly likely that you will need to wait for an update to the mod. You could also try performing a fresh installation from the GitHub repository.

If updating fails, select **Uninstall → Uninstall**.

## License and credits

FrameGenNG source code and scripts are Copyright (C) 2026 `ragnarok179` and are released under the [GNU General Public License v3.0 or later](LICENSE). Redistributions and derivative works that include FrameGenNG-authored material must preserve the author attribution and original repository link stated in [NOTICE](NOTICE).

FrameGenNG includes a modified GPLv3 build of [OptiScaler](https://github.com/optiscaler/OptiScaler) and an RTX 20/30 compatibility path based on [dlssg_for_sm86](https://github.com/sdli1995/dlssg_for_sm86) by `sdli1995`, including the RTX 20/SM75 adaptation credited upstream to `Coldwood1026`. NVIDIA, Streamline, NGX, and other bundled third-party components remain under their own terms. See [NOTICE](NOTICE) and [Third-party notices](THIRD_PARTY_NOTICES.md).

## ❤️ Support the project ❤️

FrameGenNG is free and open-source. If you enjoy using the mod and would like to support its continued development, maintenance and compatibility with future BeamNG updates, you can support me on [Ko-fi](https://ko-fi.com/ragnarok179).

Donations are entirely optional and greatly appreciated.

[![Support me on Ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/ragnarok179)
