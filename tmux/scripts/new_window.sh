#!/usr/bin/env bash
# ~/.tmux/scripts/new-window-smart.sh
# Usage: new-window-smart.sh [pane-id]

set -u

pane_id="${1:-${TMUX_PANE:-}}"
[[ -n "$pane_id" ]] || { echo "no tmux pane id" >&2; exit 101; }

# Prefer Neovim's advertised cwd; fall back to the pane's own cwd.
target="$(tmux display-message -p -t "$pane_id" '#{@nvim_cwd}' 2>/dev/null)"
if [[ -z "$target" || ! -d "$target" ]]; then
    target="$(tmux display-message -p -t "$pane_id" '#{pane_current_path}')"
fi
[[ -d "$target" ]] || { echo "bad cwd: $target" >&2; exit 102; }

# Walk upward for a virtualenv, stopping at $HOME or /.
dir="$target"
activate=""
while :; do
    for name in .venv venv env; do
        if [[ -f "$dir/$name/bin/activate" ]]; then
            activate="$dir/$name/bin/activate"
            break 2
        fi
    done
    [[ "$dir" == "${HOME:-}" || "$dir" == "/" ]] && break
    parent="$(dirname "$dir")"
    [[ "$parent" == "$dir" ]] && break
    dir="$parent"
done

window_name="$(basename "$target")"
[[ -n "$window_name" ]] || window_name="window"

if [[ -n "$activate" ]]; then
    # Source in bash, then hand off to the user's shell so it stays activated.
    cmd="source $(printf '%q' "$activate"); exec $(printf '%q' "${SHELL:-bash}") -i"
    tmux new-window -c "$target" -n "$window_name" \
        "bash -c $(printf '%q' "$cmd")"
else
    tmux new-window -c "$target" -n "$window_name"
fi
