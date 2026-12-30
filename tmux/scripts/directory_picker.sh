#!/usr/bin/env bash
# Requires: fzf 0.46+ (with --tmux), tmux 3.3+
set -euo pipefail

if [[ -z "${TMUX:-}" ]]; then
    printf 'error: must be run inside a tmux session (fzf --tmux requires it)\n' >&2
    exit 1
fi

WORK_DIR="$HOME/work"

# Extras: "Display Name=/absolute/path"
EXTRA_LOCATIONS=(
    "My dots=$HOME/My_dots"
    "nvim config=$HOME/.config/nvim"
    "hypr config=$HOME/My_dots/hypr"
    "tmux config=$HOME/My_dots/tmux"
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

# Main picker. --print-query makes fzf print:
#   line 1 = the query (whatever was typed)
#   line 2 = the selected item, if any (empty otherwise)
# This mirrors wofi -d: a hit selects the match; a miss uses the typed text.
if ! picker_output=$(printf '%s\n' "${lines[@]}" | fzf --reverse --tmux --print-query --prompt "Open Project: "); then
    exit 0
fi
query=$(printf '%s\n' "$picker_output" | sed -n 1p)
picked=$(printf '%s\n' "$picker_output" | sed -n 2p)

if [[ -n "$picked" ]]; then
    selection="$picked"
else
    selection="$query"
fi
[[ -z "$selection" ]] && exit 0

path="${path_for[$selection]:-}"

# New project: not in the list, so the typed text is the desired name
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

    # Free-text prompt: empty stdin + --print-query shows just the input field;
    # the typed text comes back as line 1 of the output (no selection line).
    if ! remote_output=$(fzf --reverse --tmux --print-query \
        --header "Git remote for '$selection' (empty = blank project)" \
        --prompt "Remote: " \
        </dev/null); then
        exit 0
    fi
    remote=$(printf '%s\n' "$remote_output" | sed -n 1p)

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

export SKIP_FASTFETCH=1

# Walk up from $1 looking for a .venv/bin/activate, stopping at $HOME or /.
# Prints the activate path of the innermost (closest) venv, or nothing.
find_venv_activate() {
    local dir="$1"
    while :; do
        if [[ -f "$dir/.venv/bin/activate" ]]; then
            printf '%s\n' "$dir/.venv/bin/activate"
            return 0
        fi
        [[ "$dir" == "$HOME" || "$dir" == "/" ]] && return 1
        dir="$(dirname -- "$dir")"
    done
}

venv_activate="$(find_venv_activate "$path" || true)"

# Open a new tmux window at the project directory
if [[ -n "$venv_activate" ]]; then
    # Pass the activate path through the environment so it survives intact
    # even if it contains spaces or quotes.
    tmux new-window -c "$path" -e "VENV_ACTIVATE=$venv_activate" \
        "zsh -c 'source \"\$VENV_ACTIVATE\"; exec zsh'"
else
    tmux new-window -c "$path"
fi
