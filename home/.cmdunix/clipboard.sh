# shellcheck shell=sh
# A remote session may have display variables inherited or forwarded over SSH.
clipboard_backend() {
    if [ -n "${TMUX:-}" ]; then
        echo tmux
    elif [ -n "${SSH_CONNECTION:-}${SSH_CLIENT:-}${SSH_TTY:-}" ]; then
        echo osc52
    elif command -v pbcopy >/dev/null && command -v pbpaste >/dev/null; then
        echo macos
    elif [ -n "${WAYLAND_DISPLAY:-}" ] && command -v wl-copy >/dev/null && command -v wl-paste >/dev/null; then
        echo wayland
    elif [ -n "${DISPLAY:-}" ] && command -v xclip >/dev/null; then
        echo x11
    else
        # A terminal without a desktop clipboard can still accept OSC 52.
        echo osc52
    fi
}
