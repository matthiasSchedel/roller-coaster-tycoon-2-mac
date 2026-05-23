#!/usr/bin/env bash
set -euo pipefail

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew is required: https://brew.sh" >&2
  exit 1
fi

brew install --cask openrct2

if [[ $# -gt 0 ]]; then
  src="$1"
  dest="$HOME/Library/Application Support/OpenRCT2/rct2"
  if [[ ! -d "$src" ]]; then
    echo "Asset directory not found: $src" >&2
    exit 1
  fi
  mkdir -p "$dest"
  rsync -a "$src"/ "$dest"/
  echo "Copied RCT2 assets to $dest"
else
  echo "OpenRCT2 installed."
  echo "Provide RCT2 TTP assets, then launch with: open -a OpenRCT2"
  echo "r7 used archive.org identifier: RollerCoasterTycoon2TTPEN"
fi
