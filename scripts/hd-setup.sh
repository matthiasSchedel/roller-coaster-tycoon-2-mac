#!/usr/bin/env bash
set -euo pipefail

CONFIG="${CONFIG:-$HOME/Library/Application Support/OpenRCT2/config.ini}"
mkdir -p "$(dirname "$CONFIG")"
touch "$CONFIG"
grep -q '^\[general\]' "$CONFIG" || printf '[general]\n' > "$CONFIG"

set_ini() {
  local key="$1"
  local value="$2"
  if grep -q "^$key =" "$CONFIG"; then
    perl -0pi -e "s/^\\Q$key\\E = .*/$key = $value/m" "$CONFIG"
  else
    KEY="$key" VALUE="$value" perl -0pi -e 's/^\[general\]\n/[general]\n$ENV{KEY} = $ENV{VALUE}\n/m' "$CONFIG"
  fi
}

set_ini fullscreen_mode 2
set_ini fullscreen_width -1
set_ini fullscreen_height -1
set_ini drawing_engine SOFTWARE_HWD
set_ini window_scale "${WINDOW_SCALE:-2.000000}"
set_ini infer_display_dpi true
set_ini uncap_fps true
set_ini use_vsync true
set_ini transparent_screenshot true

echo "Updated $CONFIG for Retina/4K OpenRCT2 output"
