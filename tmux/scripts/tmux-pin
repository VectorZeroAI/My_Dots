# tmux-pin SLOT : rename the current session to SLOT
set -euo pipefail

if [[ -z "${TMUX:-}" ]]; then
    printf 'error: must be run inside a tmux session\n' >&2
    exit 1
fi

slot="${1:?usage: tmux-pin SLOT}"
current="$(tmux display-message -p '#{session_name}')"

[[ "$current" == "$slot" ]] && exit 0

if tmux has-session -t "=$slot" 2>/dev/null; then
    printf 'error: session %q already exists (rename or kill it first)\n' "$slot" >&2
    exit 1
fi

tmux rename-session -t "=$current" "$slot"
