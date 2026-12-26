#!/usr/bin/env bash
set -euo pipefail

WORK_DIR="$HOME/work"

# Extra locations you want in addition to WORK_DIR's subdirectories.
# Use absolute paths.
EXTRA_LOCATIONS=(
    "$HOME/My_Dots/hypr"
    "$HOME/My_Dots"
    "$HOME/.config/nvim"
)

# --- Build the candidate list -------------------------------------------
lines=()

# Subdirectories of WORK_DIR, as bare names
while IFS= read -r name; do
    lines+=("$name")
done < <(find "$WORK_DIR" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' | sort)

# Extra locations, as absolute paths (only if they exist)
for loc in "${EXTRA_LOCATIONS[@]}"; do
    [[ -d "$loc" ]] && lines+=("$loc")
done

# --- Prompt -------------------------------------------------------------
selection=$(printf '%s\n' "${lines[@]}" | wofi -d -p "Move to: ") || exit 0
[[ -z "$selection" ]] && exit 0

# --- Resolve selection to a real path -----------------------------------
if [[ "$selection" == /* ]]; then
    path="$selection"                  # absolute path → use as-is
else
    path="$WORK_DIR/$selection"        # bare name → relative to WORK_DIR
fi

# Skip fastfetch
export SKIP_FASTFETCH=1
# --- Launch -------------------------------------------------------------
if [[ -f "$path/.venv/bin/activate" ]]; then
    exec kitty --directory "$path" zsh -c 'source .venv/bin/activate; exec zsh'
else
    exec kitty --directory "$path"
fi
