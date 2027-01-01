alias mars="~/mars.sh"

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

# Added by Antigravity
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"
export PATH="$HOME/go/bin:$PATH"


# Added by Antigravity CLI installer
export PATH="$HOME/.local/bin:$PATH"

# Bun global binaries
export PATH="$HOME/.bun/bin:$PATH"

# Added by Antigravity IDE
export PATH="$HOME/.antigravity-ide/antigravity-ide/bin:$PATH"

# ==============================================================================
# Omarchy Matte Black Theme & Shell Enhancements
# ==============================================================================

# Aliases: eza & bat
if command -v eza >/dev/null 2>&1; then
  alias ls="eza --icons=always --group-directories-first"
  alias ll="eza -lh --icons=always --group-directories-first"
  alias la="eza -lah --icons=always --group-directories-first"
  alias tree="eza --tree --icons=always"
fi

if command -v bat >/dev/null 2>&1; then
  alias cat="bat --style=header,grid"
fi

# Zsh Plugins (Autosuggestions & Syntax Highlighting)
[ -f /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ] && source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
[ -f /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ] && source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Autosuggestion color: Catppuccin Mocha overlay0 (DevOps Toolbox look)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6c7086'

# SSH indicator: while an interactive ssh session is open, show the host name
# in color, use a themed text color and cursor color, and put the host in the
# tab title. All of it resets when ssh exits. The background does not change.
# Scripts and non-terminal use (pipes, scp, git) are not affected.
# Colors are Catppuccin Mocha; change them here.
# Each host gets its own color from this list (same host = same color).
SSH_HOST_COLORS=(
  '250;179;135'   # peach
  '148;226;213'   # teal
  '203;166;247'   # mauve
  '166;227;161'   # green
  '137;180;250'   # blue
  '245;194;231'   # pink
  '249;226;175'   # yellow
  '243;139;168'   # red
)
ssh() {
  if [[ ! -t 0 || ! -t 1 ]]; then
    command ssh "$@"
    return
  fi
  local host
  host=$(command ssh -G "$@" 2>/dev/null | awk '/^host /{print $2; exit}')
  local idx=$(( $(printf %s "${host:-ssh}" | cksum | cut -d' ' -f1) % ${#SSH_HOST_COLORS[@]} + 1 ))
  printf '\e]2;󰣀 %s\a' "${host:-ssh}"                          # tab title
  printf '\e[1;38;2;%sm󰣀 %s\e[0m\n' "${SSH_HOST_COLORS[idx]}" "${host:-ssh}"  # colored host name
  command ssh "$@"
  local rc=$?
  printf '\e]2;\a'                                            # reset the title
  return $rc
}

# eza listings from DevOps Toolbox (omerxx) dotfiles
if command -v eza >/dev/null 2>&1; then
  alias l="eza -l --icons --git -a"
  alias lt="eza --tree --level=2 --long --icons --git"
  alias ltree="eza --tree --level=2 --icons --git"
fi

# Starship Prompt Init
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

# Zoxide (Smart directory navigation - 'z')
if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh)"
  alias cd="z"
fi

# FZF (Fuzzy Finder keybindings & Omarchy Matte Black theme)
if command -v fzf >/dev/null 2>&1; then
  eval "$(fzf --zsh)"
  export FZF_DEFAULT_OPTS="
    --color=bg+:#313244,bg:-1,spinner:#f5e0dc,hl:#f38ba8
    --color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc
    --color=marker:#b4befe,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8
    --prompt='❯ ' --pointer='▶ ' --marker='✓ ' --layout=reverse --border=none
  "
fi

# Unity CLI
. "$HOME/.unity/env"


export PATH="/opt/homebrew/sbin:$PATH"
# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=($HOME/.docker/completions $fpath)
autoload -Uz compinit
(( ${+_comps[docker]} )) || compinit
# End of Docker CLI completions
