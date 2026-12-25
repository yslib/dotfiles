export ZDOTDIR="$HOME/.config/zsh"

# Environment shared by login, interactive, and non-interactive zsh.
typeset -gU path PATH
path=(
  "$HOME/.cmd"
  "$HOME/.scripts"
  "$HOME/.local/bin"
  "$HOME/.cargo/bin"
  $path
)
export PATH
export EDITOR=nvim

# An existing macOS config takes precedence over ~/.config in lazygit.
# Keep its settings and layer the managed clipboard commands on top.
if [[ $OSTYPE == darwin* && -z ${LG_CONFIG_FILE-} && -z ${CONFIG_DIR-} &&
      -r "$HOME/Library/Application Support/lazygit/config.yml" &&
      -r "$HOME/.config/lazygit/config.yml" ]]; then
  export LG_CONFIG_FILE="$HOME/Library/Application Support/lazygit/config.yml,$HOME/.config/lazygit/config.yml"
fi
