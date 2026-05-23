# RollerCoaster Tycoon 2 on Apple Silicon Mac

Notes and helper script for running **RollerCoaster Tycoon 2** through OpenRCT2
on an Apple Silicon Mac.

This is not a fully-playable park claim. The verified result is the main menu
rendered in a real macOS window during the r7 orchestrator run.

Tested 2026-05-23 on macOS 15.6.1 Sequoia, M-series Mac, Homebrew OpenRCT2
cask. Do not assume the same result on macOS 16+, Intel Macs, or future
OpenRCT2 builds.

![OpenRCT2 main menu on macOS](screenshots/main-menu.png)

## Status

| Aspect | State |
|---|---|
| Native arm64 app | Working |
| Main menu rendered | Working |
| RCT2 TTP asset detection | Working in r7 |
| Park load | Not proven |
| Original assets | Not included |

## TL;DR

```sh
brew install --cask openrct2

# Provide RollerCoaster Tycoon 2 Triple Thrill Pack assets.
# r7 used archive.org identifier: RollerCoasterTycoon2TTPEN

open -a OpenRCT2
```

Or run:

```sh
./scripts/setup.sh /path/to/RCT2
```

## Prerequisites

1. Apple Silicon Mac.
2. Homebrew.
3. RollerCoaster Tycoon 2 Triple Thrill Pack assets from a copy you are allowed
   to use. The r7 proof used archive.org identifier `RollerCoasterTycoon2TTPEN`.

No game assets are included in this repository.

## Install

```sh
./scripts/setup.sh /path/to/RollerCoasterTycoon2TTP
```

The script installs OpenRCT2. If you pass an asset directory, it also copies the
assets into OpenRCT2's standard macOS data directory:

```text
~/Library/Application Support/OpenRCT2/rct2
```

## HD / Modern Resolution Path

OpenRCT2 is already the modern engine. Keep the v1 install, then tune display
settings for Retina/4K:

| Setting | Value to try | Why |
|---|---|---|
| `fullscreen_mode` | `2` | Borderless fullscreen at desktop resolution. |
| `drawing_engine` | `SOFTWARE_HWD` | Uses hardware display output for scaling while keeping the software renderer. |
| `window_scale` | `2.000000` on 4K/Retina | Keeps UI readable at high resolution. |
| `infer_display_dpi` | `true` | Lets OpenRCT2 adapt scale from display DPI. |
| `transparent_screenshot` | `true` | Better high-res park screenshots. |

OpenRCT2 documents these in its display/options docs:
<https://docs.openrct2.io/en/latest/setup/options.html>.

Apply the config:

```sh
./scripts/hd-setup.sh
```

Optional HD/community content: OpenRCT2 supports asset packs and plugins, but
this repo does not install packs automatically because licensing and art style
choices are pack-specific.

## Known caveats

| Caveat | Current state |
|---|---|
| Gameplay | Not proven beyond the menu in this repo |
| Asset rights | Bring your own copy and verify rights yourself |
| Engine version drift | Homebrew may update OpenRCT2 after this test |

## Repo layout

```text
.
|-- LICENSE
|-- README.md
|-- screenshots/
|   `-- main-menu.png
`-- scripts/
    |-- hd-setup.sh
    `-- setup.sh
```

## License

MIT for the script and documentation. This repo does not redistribute
RollerCoaster Tycoon 2 assets or OpenRCT2.
