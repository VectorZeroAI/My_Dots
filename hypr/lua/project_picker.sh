#!/usr/bin/env bash
set -euo pipefail

WORK_DIR="$HOME/work"

selection=$(find "$WORK_DIR" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' \
    | sort \
    | wofi -d -p "Move to: ") || exit 0

# wofi exits 0 even on cancel, with empty stdout, so test the value.
[[ -z "$selection" ]] && exit 0

path="$WORK_DIR/$selection"

if [[ -f "$path/.venv/bin/activate" ]]; then
    exec kitty --directory "$path" bash -c 'source .venv/bin/activate; exec bash'
else
    exec kitty --directory "$path"
fi
