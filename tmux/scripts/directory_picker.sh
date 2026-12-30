#!/usr/env zsh
set -euo pipefail

WORK_DIR="$HOME/work"

# Extras: "Display Name=/absolute/path"
EXTRA_LOCATIONS=(
    "My dots=$HOME/My_dots"
    "nvim config=$HOME/.config/nvim"
    "hypr config =$HOME/My_dots/hypr"
)

declare -A path_for
lines=()

# WORK_DIR subdirs: display = bare name, path = $WORK_DIR/name
while IFS= read -r name; do
    lines+=("$name")
    path_for["$name"]="$WORK_DIR/$name"
done < <(find "$WORK_DIR" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' | sort)

# Extras: display = label, path = the real location
for entry in "${EXTRA_LOCATIONS[@]}"; do
    label="${entry%%=*}"
    loc="${entry#*=}"
    if [[ -d "$loc" ]]; then
        lines+=("$label")
        path_for["$label"]="$loc"
    else
        printf 'warning: skipping missing extra: %s\n' "$loc" >&2
    fi
done

selection=$(printf '%s\n' "${lines[@]}" | fzf -p "Open Project: ") || exit 0
[[ -z "$selection" ]] && exit 0

path="${path_for[$selection]:-}"
printf $PATH
