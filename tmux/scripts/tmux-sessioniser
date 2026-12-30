# tmux-sessioniser [SLOT]
#   no arg : fuzzy-open a project as a tmux session
#   SLOT   : jump to session SLOT if it exists, else pick and pin the result to SLOT
# Requires: fzf 0.46+ (--tmux), tmux 3.2+ (-e)
set -euo pipefail

if [[ -z "${TMUX:-}" ]]; then
    printf 'error: must be run inside a tmux session\n' >&2
    exit 1
fi

SLOT="${1:-}"

if [[ -n "$SLOT" ]] && tmux has-session -t "=$SLOT" 2>/dev/null; then
    tmux switch-client -t "=$SLOT"
    exit 0
fi

WORK_DIR="$HOME/work"

EXTRA_LOCATIONS=(
    "My dots=$HOME/My_dots"
    "nvim config=$HOME/.config/nvim"
    "hypr config=$HOME/My_dots/hypr"
    "tmux config=$HOME/My_dots/tmux"
)

declare -A path_for
lines=()

if [[ -d "$WORK_DIR" ]]; then
    while IFS= read -r name; do
        lines+=("$name")
        path_for["$name"]="$WORK_DIR/$name"
    done < <(find "$WORK_DIR" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' | sort)
fi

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

if [[ ${#lines[@]} -eq 0 ]]; then
    printf 'error: no projects or extras found\n' >&2
    exit 1
fi

if ! picker_output=$(printf '%s\n' "${lines[@]}" \
        | fzf --reverse --tmux --print-query --prompt "Open Project: "); then
    exit 0
fi
query=$(printf '%s\n' "$picker_output" | sed -n 1p)
picked=$(printf '%s\n' "$picker_output" | sed -n 2p)
selection="${picked:-$query}"
[[ -z "$selection" ]] && exit 0

path="${path_for[$selection]:-}"

if [[ -z "$path" ]]; then
    if [[ "$selection" == */* || "$selection" == -* ]]; then
        printf 'error: invalid project name: %q\n' "$selection" >&2
        exit 1
    fi
    target="$WORK_DIR/$selection"
    if [[ -e "$target" ]]; then
        printf 'error: %q exists but is not in the picker list\n' "$target" >&2
        exit 1
    fi

    if ! remote_output=$(fzf --reverse --tmux --print-query \
            --header "Git remote for '$selection' (empty = blank project)" \
            --prompt "Remote: " </dev/null); then
        exit 0
    fi
    remote=$(printf '%s\n' "$remote_output" | sed -n 1p)

    if [[ -n "$remote" ]]; then
        git clone "$remote" "$target" || { printf 'error: git clone failed\n' >&2; exit 1; }
    else
        mkdir -p "$target"
    fi
    path="$target"
fi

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

base_name="$(basename "$path" | tr '.:' '__')"

if [[ -n "$SLOT" ]]; then
    session_name="$SLOT"
    if [[ "$base_name" != "$SLOT" ]] && tmux has-session -t "=$base_name" 2>/dev/null; then
        tmux rename-session -t "=$base_name" "$SLOT"
        tmux switch-client -t "=$SLOT"
        exit 0
    fi
else
    session_name="$base_name"
fi

if tmux has-session -t "=$session_name" 2>/dev/null; then
    tmux switch-client -t "=$session_name"
    exit 0
fi

if [[ -n "$venv_activate" ]]; then
    tmux new-session -d -s "$session_name" -c "$path" \
        -e "VENV_ACTIVATE=$venv_activate" \
        -e "SKIP_FASTFETCH=1" \
        "zsh -c 'source \"\$VENV_ACTIVATE\"; exec zsh'"
else
    tmux new-session -d -s "$session_name" -c "$path" -e "SKIP_FASTFETCH=1"
fi
tmux switch-client -t "=$session_name"
