#!/usr/bin/env bash
set -euo pipefail

detect_display_size() {
  system_profiler SPDisplaysDataType 2>/dev/null |
    awk '/Resolution:/{print $2, $4; exit}'
}

set_ini_key() {
  local file="$1"
  local section="$2"
  local key="$3"
  local value="$4"
  local tmp
  tmp="$(mktemp)"

  if ! grep -q "^[[:space:]]*\\[$section\\]" "$file"; then
    printf '\n[%s]\n%s = %s\n' "$section" "$key" "$value" >> "$file"
    return
  fi

  if awk -v section="$section" -v key="$key" '
    $0 ~ "^[[:space:]]*\\[" {
      in_section = ($0 ~ "^[[:space:]]*\\[" section "\\]")
    }
    in_section && $0 ~ "^[[:space:]]*" key "[[:space:]]*=" { found = 1 }
    END { exit found ? 0 : 1 }
  ' "$file"; then
    awk -v section="$section" -v key="$key" -v value="$value" '
      $0 ~ "^[[:space:]]*\\[" {
        in_section = ($0 ~ "^[[:space:]]*\\[" section "\\]")
      }
      in_section && $0 ~ "^[[:space:]]*" key "[[:space:]]*=" {
        print key " = " value
        next
      }
      { print }
    ' "$file" > "$tmp"
  else
    awk -v section="$section" -v key="$key" -v value="$value" '
      $0 ~ "^[[:space:]]*\\[" && in_section && ! inserted {
        print key " = " value
        inserted = 1
      }
      { print }
      $0 ~ "^[[:space:]]*\\[" {
        in_section = ($0 ~ "^[[:space:]]*\\[" section "\\]")
      }
      END {
        if (in_section && ! inserted) print key " = " value
      }
    ' "$file" > "$tmp"
  fi

  mv "$tmp" "$file"
}

DISPLAY_SIZE="$(detect_display_size || true)"
read -r DETECTED_WIDTH DETECTED_HEIGHT <<< "$DISPLAY_SIZE"
WIDTH="${FULLSCREEN_WIDTH:-${DETECTED_WIDTH:-1920}}"
HEIGHT="${FULLSCREEN_HEIGHT:-${DETECTED_HEIGHT:-1080}}"
CONFIG_DIR="${OPENRCT2_CONFIG_DIR:-$HOME/Library/Application Support/OpenRCT2}"
CONFIG_FILE="${OPENRCT2_CONFIG:-$CONFIG_DIR/config.ini}"

mkdir -p "$CONFIG_DIR"
touch "$CONFIG_FILE"

set_ini_key "$CONFIG_FILE" general fullscreen_mode 1
set_ini_key "$CONFIG_FILE" general fullscreen_width "$WIDTH"
set_ini_key "$CONFIG_FILE" general fullscreen_height "$HEIGHT"

echo "Configured OpenRCT2 fullscreen: ${WIDTH}x${HEIGHT}"
echo "Config: $CONFIG_FILE"
