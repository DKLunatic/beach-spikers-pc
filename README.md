# Beach Spikers on PC (static recomp)

Play **Beach Spikers: Virtua Beach Volleyball** (GameCube, USA) natively on Windows.

## ⬇️ [Download for Windows](https://github.com/DKLunatic/beach-spikers-pc/releases/latest/download/BeachSpikers-PC.zip)

> **The game itself is not included.** You need your own copy of
> *Beach Spikers - Virtua Beach Volleyball (USA)* as a `.rvz` or `.iso` file.

## Install

1. **Download** the zip above, right-click it and choose **Extract All...**.
   Pick a folder you'll keep, for example `C:\Games\BeachSpikers`.
2. Open the `BeachSpikers-Windows` folder and double-click **`Play Beach Spikers.bat`**.
   - ⚠️ Always use the `.bat` file, **not** `Beach Spikers.exe`. Otherwise the
     first-time setup fails with `failed to launch command: Windows error 2`.
   - The first time, Windows may ask for permission to make changes. Click **Yes**.
     This turns on Windows *long path* support, which the module build needs because
     it creates paths longer than 260 characters. You're only asked once.
   - Tip: right-click the `.bat` file and choose **Send to > Desktop (create shortcut)**.
3. Click **Choose disc image...** and pick your `.rvz` / `.iso`.
   If your game file is inside a `.zip`, unzip it first.
4. Wait for the one-time build (about **15-30 minutes**). After that the game starts in seconds.
5. Press **Play**.

## Tips

| What | How |
|---|---|
| Settings menu | **F1** (Esc or F1 closes it) |
| Controller | F1 > Input, put your controller on **Port 1**, then **Save config** |
| Fullscreen | F1 > Display > Fullscreen. Wait a few seconds before pressing F1 again |
| Saving settings | Use **Save config**, not *Save && restart* (restart just closes the game on Windows) |
| Crash message when quitting | Known harmless bug in this build. Your save is already written |
| Play online | Launcher > **Play online...** Host forwards port **2626**, or both players use Tailscale / ZeroTier / Radmin VPN |

Full guide: [`INSTALL GUIDE.txt`](INSTALL%20GUIDE.txt)

## Troubleshooting

**"The module build failed"**: start with `Play Beach Spikers.bat` (not the `.exe`) and click
**Yes** on the permission prompt. Running the `.bat` again clears the failed build and retries.

Still stuck? Send the log files:

- Build problems: `%LOCALAPPDATA%\moderngekko\Logs\module-build.log`
- Game problems: `%LOCALAPPDATA%\moderngekko\Logs\ModernGekko.log`

## What's in this repo

- `Play Beach Spikers.bat` is a launcher wrapper that fixes two module-build failures in the
  original package:
  1. The build creates paths longer than 260 characters, which Windows blocks by default.
     The script turns on `LongPathsEnabled` after a one-time permission prompt.
  2. The launcher calls `cmake` without its full path. The script puts the bundled toolchain on `PATH`.

  It also deletes half-finished builds from earlier failures, then starts `Beach Spikers.exe`.
- The release zip is the Windows recomp package with this fix and the guide added.
  It contains **no game data**. The game module is built on your PC from your own disc.

## Credits

Built on the GameCube static-recompilation ecosystem: Dolphin, RecompCore / GXRuntime,
[DolRecomp](https://github.com/aharonahdoot/DolRecomp), ModernGekko, and Aurora.
GPL-licensed components keep their licenses and notices (see `share/dolphin` inside the package).
Beach Spikers is © SEGA. This project is not affiliated with SEGA.
