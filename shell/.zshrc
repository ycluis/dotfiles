# ~/.zshrc

# --- Oh My Zsh ---------------------------------------------------------------
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""   # prompt is handled by Starship (below)

plugins=(
  git
  z
  zsh-autosuggestions
  zsh-syntax-highlighting   # must stay last
)

source $ZSH/oh-my-zsh.sh

# --- Aliases -----------------------------------------------------------------
alias grpo="git remote prune origin"
alias pn=pnpm

# --- Tools -------------------------------------------------------------------
source <(fzf --zsh)
source ~/.zsh/functions/change-dir.zsh
eval "$(~/.local/bin/mise activate zsh)"

# $TTY is set by zsh itself; $(tty) can return "not a tty" during startup
# and break GPG commit signing.
export GPG_TTY=$TTY

# --- Android SDK -------------------------------------------------------------
export ANDROID_HOME=$HOME/Library/Android/sdk
export PATH=$PATH:$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools

# --- Prompt ------------------------------------------------------------------
eval "$(starship init zsh)"

# --- SDKMAN (must stay at the end of the file) -------------------------------
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
