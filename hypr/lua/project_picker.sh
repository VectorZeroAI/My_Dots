#!/usr/bin/env bash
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

selection=$(printf '%s\n' "${lines[@]}" | wofi -d -M fuzzy -p "Open Project: ") || exit 0
[[ -z "$selection" ]] && exit 0

path="${path_for[$selection]:-}"

# New project: wofi -d returns whatever was typed, so a miss means "create new"
if [[ -z "$path" ]]; then
    # Reject names that would escape WORK_DIR or be parsed as a git flag
    if [[ "$selection" == */* || "$selection" == -* ]]; then
        printf 'error: invalid project name: %q\n' "$selection" >&2
        exit 1
    fi

    target="$WORK_DIR/$selection"
    if [[ -e "$target" ]]; then
        printf 'error: %q exists but is not in the picker list\n' "$target" >&2
        exit 1
    fi

    # Free-text prompt: wofi -d with empty stdin shows just the input box
    remote=$(wofi -d -p "Git remote for '$selection' (empty = blank project): " </dev/null) || exit 0

    if [[ -n "$remote" ]]; then
        if ! git clone "$remote" "$target"; then
            printf 'error: git clone failed for %q\n' "$remote" >&2
            exit 1
        fi
    else
        mkdir -p "$target"
    fi
    path="$target"
fi

# (original tail unchanged from here)
export SKIP_FASTFETCH=1

if [[ -f "$path/.venv/bin/activate" ]]; then
    exec kitty --directory "$path" zsh -c 'source .venv/bin/activate; exec zsh'
else
    exec kitty --directory "$path"
fi
