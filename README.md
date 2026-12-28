# Fable II Recomp — PS5

**A native PS5 homebrew port of [himdo's Fable 2 Recomp](https://github.com/himdo/Fable-2-Recomp)**, the static recompilation of Fable II (Xbox 360, title ID `4D5307F1`), for a jailbroken PS5. Title ID `PPSA99214`.

The game's PowerPC code is recompiled to native code with the [ReXGlue SDK](https://github.com/rexglue/rexglue-sdk). On the PS5 it runs on the [ReXGlue SDK PS5 port](https://github.com/dragonscales123/rexglue-sdk-PS5) (branch `fable2-ps5`), which emulates the Xbox 360 GPU on Vulkan through Mesa's RADV driver built into the title.

This repository is the PS5 port only. For the Windows version, use [the original project](https://github.com/himdo/Fable-2-Recomp).

> [!IMPORTANT]
> **You need your own copy of Fable II Game of the Year edition for Xbox 360** (a USA/Europe or German GOTY disc image). Nothing from the game is in this repository or its releases. **This project does not condone piracy.**

---

## 📥 Download and install

Get the latest build from the [Releases](https://github.com/dragonscales123/Fable-2-RecompPS5/releases) page (currently version **1.007.006**, tag `v1.007.006`). Its release notes have the full steps; in short:

1. Extract your Fable II GOTY `.iso` with **extract-xiso** (or the **Xisogui** front end).
2. Unzip the release (a `PPSA99214` folder) and copy everything from the extracted game into it, next to `eboot.bin`.
3. Copy the folder over FTP to **`/data/homebrew/PPSA99214/`**, register it with your homebrew loader, and launch **Fable II** from the home screen.

You need a PS5 that runs homebrew, FTP access to it, and about 7 GB of free space.

---

## ✨ Features

- **Plays on the PS5** with a DualSense: in game, with saves, controller input and rumble.
- **Up to 60 fps:** held at the 60 fps cap in most of the game; the busiest areas run in the low-to-mid 50s at 2x (see [Performance](#-performance)).
- **2x internal resolution by default** (2560x1440), output at 4K.
- **In-game graphics menu:** click the **touchpad** and press **Options** together.
- **Difficulty settings** (Easy, Medium, Hard, Hardcore) from upstream, chosen when you start a new game.
- **Optional frame generation** with your own copy of Lossless Scaling (30 fps shown as about 60).
- **The PS5's on-screen keyboard** whenever the game asks you to type (naming your dog, for instance).
- **Shader cache** kept between runs, so effects don't hitch the first time they appear.
- **Home screen icon and background art.**
- **Performance overlay** (L3 + R3): frame rate, render and output resolution, thread loads, GPU uploads, memory.

### 🎛️ Graphics menu

Click the **touchpad** and press **Options** at the same time. Use the **D-pad** to choose and change a setting, and **Circle** to close. While the menu is open, the game ignores the controller.

| Setting | Options | Notes |
|:--|:--|:--|
| Quick preset | Performance, Balanced, Quality | Sets the rows below in one go |
| Internal resolution | 1x (1280x720), 2x (2560x1440) | Applies after restarting the game |
| Texture filtering | Game default, Off, 2x–16x anisotropic | Applies immediately |
| Anti-aliasing | Off, FXAA, FXAA Extreme | Applies immediately |
| Frame rate cap | 30, 60, Uncapped | Applies immediately |
| Frame generation | Off, Lossless Quality, Lossless (30 -> 60) | Needs your own `Lossless.dll`; Quality shimmers less |
| Frame gen detail | Full, Half | Half is faster |
| Accurate depth | On, Off | Off (default) is faster; the glowing trail now shows either way. Applies after a restart |

Your choices are saved to `ps5-graphics.txt` next to `eboot.bin` and kept between launches. Delete that file to go back to the defaults.

### 🎞️ Frame generation (optional)

If you own **Lossless Scaling** (a paid app on Steam), the game can generate a frame between every two real ones: it runs at 30 fps and shows close to 60. The frame generation shaders come from your own copy of `Lossless.dll`; **nothing of Lossless Scaling is included** in this repository or its releases.

1. Copy `Lossless.dll` from your Lossless Scaling folder (usually `C:\Program Files (x86)\Steam\steamapps\common\Lossless Scaling\`; version 3.2.2.0 is the one tested) to `/data/homebrew/PPSA99214/`.
2. In the graphics menu, set **Frame generation** to **Lossless Quality (30 -> 60)** (less shimmer) or **Lossless**. The frame rate cap switches to 30 fps automatically. **Frame gen detail: Half** saves GPU time.

The game still responds like a 30 fps game, with a little more input lag, and there can be a slight shimmer around your character when moving.

---

## 📈 Performance

Benchmark: the busiest view of Bowerstone Market, walking toward the crowd in the square.

| Build | 1x (1280x720) | 2x (2560x1440) |
|:--|:--:|:--:|
| First playable builds | ~22 fps | — |
| Build from 2026-11-14 | ~32 fps | — |
| Public Beta 1 | ~49 fps | ~43 fps |
| Public Beta 2 and 3 | ~50 fps | ~47–48 fps |
| 1.005.004, accurate depth on (default) | — | ~42 fps |
| 1.005.004, accurate depth off | — | ~47 fps |
| 1.007.005, accurate depth on (default) | — | ~42 fps (unchanged) |
| 1.007.006, accurate depth off (default) | — | ~53–55 fps |
| With frame generation | — | 30 fps, shown as ~60 |

Quieter views reach the 60 fps cap.

---

## 📝 Release history

### Version numbers

Since 1.005.004, releases are numbered **`1.MMM.BBB`**: the [upstream Fable 2 Recomp](https://github.com/himdo/Fable-2-Recomp) version the port is based on (1.5 → `1.005`, 1.7 → `1.007`) and the PS5 build number (`004`, `005`, …). The first is **`1.005.004`**, after Public Betas 1–3 (builds 1–3). The PS5 and the Recomp Store see it as the game's version, so updates are detected properly; the debug overlay and the log show it too. Releases are tagged `v1.005.004` and so on. [docs/PS5.md](docs/PS5.md#version-numbers) has the details.

### 1.007.006 (2026-12-27)

- **Much faster in busy areas:** the busiest view of Bowerstone Market went from about 42 to about 53–55 fps at 2x. The main changes:
  - **Occlusion queries work.** The game asks the GPU which objects are hidden behind others and skips drawing them; on the PS5 those answers never arrived, so it drew everything. About 40% of what it checks in Bowerstone turns out to be hidden.
  - **Accurate depth is now off by default.** The glowing trail stays visible without it (shader-written depth is now scaled the way the Xbox 360 expects, a fix from upstream), so the slower mode is no longer needed. If you had changed this setting before, it goes back to Off once.
  - **Fewer needless copies between render targets** with different layouts (from upstream).
  - **Less waiting between the GPU emulation threads,** and two pieces of data that the threads kept fighting over moved apart.
- Diagnostics for performance work stay off unless asked for (`REX_GPU_DIAG_LOG=true` in `ps5-env.txt`).

### 1.007.005 (2026-12-23)

- **Updated to upstream Fable 2 Recomp 1.7.0.** The game side of about 210 upstream changes, among them:
  - **Difficulty settings:** Easy, Medium, Hard or Hardcore, chosen when you start a new game.
  - **Fortune's Tower** no longer draws "Adjust Bet" under "Take Offer".
  - **Translated text** for the recomp's own menus and messages (`locales.txt`).
  - Fixes for texture morphing during zone loads, GUI bank loading and many smaller issues.

  The PS5 keeps its own graphics pipeline: upstream's new Steam Deck and Linux renderer isn't included.
- **Startup errors on screen.** If the game can't start, it now shows why and waits for Cross or Circle instead of closing without a word. The most common cause is a `default.xex` that isn't a supported Game of the Year one (an original 2008 disc, or an XEX changed with xextool or a title update).
- **The graphics menu no longer opens the pause menu.** Touchpad + Options opens only the graphics menu; Options alone still opens the pause menu.

### 1.005.004 (2026-12-04)

- **The glowing trail stays visible.** It used to vanish whenever the camera looked straight along the path. The trail is drawn flat on the ground, and the PS5 now stores depth the way the Xbox 360 does, so the ground no longer hides it. A new **Accurate depth** switch in the graphics menu turns this off for a few more frames per second in busy scenes (the trail then misbehaves again).
- **Lossless Quality frame generation:** LSFG 3.1's quality mode, with less shimmer around moving characters. It's the first choice when you turn frame generation on; plain Lossless is still there.
- **Frame gen detail:** Full or Half (half-resolution motion, less GPU time).
- **Version numbers:** releases are now numbered `1.MMM.BBB` (see above), so the PS5 and the Recomp Store detect updates.
- **Shadow fix from upstream:** depth offsets are applied the way the Xbox 360 does, which upstream found fixes flickering false shadows on roads.

### Public Beta 3 (2026-11-30)

- **Frame generation (optional)** with your own Lossless Scaling `Lossless.dll`: 30 fps shown as about 60, from a new **Frame generation** row in the graphics menu.
- **PS5 on-screen keyboard** for the game's text entry (naming your dog, for instance). Before, there was no way to type.
- **Readable pop-ups:** the game's message boxes are sized for a TV and centred.
- The build includes GPL-3.0 code (the frame generation backend), so it is distributed under the GPL-3.0 as a whole; see [License and credits](#-license-and-credits).

### Public Beta 2 (2026-11-23)

- **In-game graphics menu** (touchpad + Options): quick presets, internal resolution, texture filtering, anti-aliasing and frame rate cap, saved between launches.
- **2x internal resolution by default** (2560x1440).
- **Faster at 2x:** resolution scaling work moved onto the GPU encoding thread, and more per-draw work cached.
- **No more dark scenes at startup:** memory the game expects to be empty is now cleared.
- **Terrain and character skinning fixes** from the upstream Fable II recompilation.
- **Debug overlay** shows the build and the render and output resolutions.

### Public Beta 1 (2026-11-22)

- **GPU emulation on three threads:** command stream parsing, draw preparation and Vulkan command encoding run side by side, and the encoding thread submits work to the GPU itself.
- **Fewer GPU stalls:** the glowing trail's GPU data is read back two draws late, which removes most waits on the GPU.
- **Faster game code:** direct function calls (small code model), and more of the recompiler's register optimizations in effect.
- **Home screen art:** a background image for the PS5 home screen.

---

## ⚙️ Settings and files

Everything the game writes goes next to `eboot.bin` in `/data/homebrew/PPSA99214/`:

| File | What it is |
|:--|:--|
| `saves/` | Your save games. Back it up before updating. |
| `ps5-graphics.txt` | The graphics menu's settings. |
| `ps5-env.txt` | Optional advanced settings: copy `ps5-env.example.txt` to this name and edit it. The menu's settings win over this file. |
| `fable2_config.toml` | The game's own configuration. |
| `logs/` | A log for each launch, useful in bug reports. |
| `cache/` | The shader and pipeline cache. |

`REX_SHOW_DEBUG_OVERLAY=true` in `ps5-env.txt` shows the performance overlay at startup; **L3 + R3** toggles it in game.

### Updating to a newer build

Replace `eboot.bin`, `sce_sys/`, `sce_module/`, `data/scripts/recomp/`, `assets/`, `locales.txt` and the other text files from the release. Keep your game files, `saves/` and `ps5-graphics.txt`.

---

## 🐞 Known issues

- The busiest areas still run below 60 fps without frame generation.
- Upstream's **cloth interpolation** (smoother capes and skirts) is off on the PS5: there it threw large stretched triangles around characters.
- **Photo mode** from upstream can't be opened with a controller on the PS5 (its shortcut is the PS button), and its colour filters have no effect there.
- The **pub games** keep their original controller prompts (upstream's keyboard versions don't apply).
- With frame generation on, there can be a slight shimmer around your character when moving.

**Working on next:** a locked 60 fps in the heaviest areas at 2x.

---

## 🛠️ Building from source

The build runs on Ubuntu 24.04 (WSL works) with clang/lld 20 and mihawk-99's PS5 toolchain (the payload SDK, and PS5_Vulkan with its RADV release archive). Full instructions are in **[docs/PS5.md](docs/PS5.md)**. In short:

```sh
git clone -b ps5-port https://github.com/dragonscales123/Fable-2-RecompPS5.git
cd Fable-2-RecompPS5
git submodule update --init thirdparty/rexglue-sdk
# put default.xex, data/ and nxeart from your own disc in game/
ps5/build.sh
```

The finished title folder is written to `out/build/ps5/dist/PPSA99214/`.

- `ps5/build.sh` looks for the toolchain in `toolchain/` in the checkout first (`ps5/tools/copy-toolchain.sh` copies it there from a shared `~/bluedragon-ps5` folder), then next to the checkout, then in `~/bluedragon-ps5`. `--sdk` and `--vulkan`, or `ps5/build.local.sh`, point it elsewhere.
- The first build takes a long time: it builds the SDK's code generator for the host, generates the recompiled code and compiles it.

### Repository layout

| Branch | What it is |
|:--|:--|
| `ps5-port` (default) | The PS5 port |
| `master` | himdo's upstream Windows project |

The SDK is the submodule `thirdparty/rexglue-sdk`: [dragonscales123/rexglue-sdk-PS5](https://github.com/dragonscales123/rexglue-sdk-PS5), branch `fable2-ps5`.

---

## 📜 License and credits

- **Fable 2 Recomp** by himdo ([original project](https://github.com/himdo/Fable-2-Recomp)), MIT license ([LICENSE](LICENSE)).
- **ReXGlue SDK** by Tom Clay, BSD-style license, with portions from the Xenia project.
- **PS5 toolchain and Vulkan driver** (payload SDK, PS5_Vulkan with Mesa's RADV) by mihawk-99 and contributors.
- **Frame generation backend** from **lsfg-vk** and the **Eden Emulator Project**, by way of [Swordpdf/ps5-mvfg](https://github.com/Swordpdf/ps5-mvfg): GPL-3.0-or-later. Builds that include it (Public Beta 3 onward) are distributed under the GPL-3.0 as a whole; the release zips carry `THIRD_PARTY_NOTICES.txt` and `LICENSE-GPL-3.0.txt`. Lossless Scaling is a separate paid app, and none of it is included.
- **zlib-ng** (zlib license) for the game's compressed data, and the **Google Sans** font (SIL Open Font License, `assets/fonts/Google Sans/OFL.txt`), as in upstream.
- **PS5 port** by Dragonscales.

Fable II is a trademark of Microsoft. This project is not affiliated with Microsoft, Lionhead or Sony.
