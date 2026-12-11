# KONSTRUKT / SHELL CONFIGURATION
# =================================

export EDITOR=nano
export VISUAL=nano

# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000

setopt HIST_IGNORE_DUPS
setopt SHARE_HISTORY
setopt AUTO_CD
setopt INTERACTIVE_COMMENTS

# Completion
autoload -Uz compinit
compinit

# Prompt
PROMPT=$'\n%K{red}%F{white}%B %n@%m %b%f%k %F{white}%~%f\n%F{red}%B❯%b%f '

# Aliases
alias ls='eza --group-directories-first'
alias ll='eza -lah --group-directories-first'
alias tree='eza --tree'
alias cat='bat --paging=never'
alias grep='rg'
alias update='sudo pacman -Syu'
alias ff='fastfetch'
alias c='clear'

# Plugins
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'

source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
