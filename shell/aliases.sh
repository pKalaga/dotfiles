# Shared developer aliases and helper functions for Bash and Zsh

# Modern coreutils replacements
if command -v eza >/dev/null 2>&1; then
  alias ls='eza --icons=auto --group-directories-first'
  alias ll='eza -alF --icons=auto --git --group-directories-first'
  alias la='eza -a --icons=auto --group-directories-first'
  alias lt='eza --tree --level=2 --icons=auto --git-ignore'
  alias lta='eza --tree --level=3 --icons=auto -a'
fi

if command -v bat >/dev/null 2>&1; then
  alias cat='bat --paging=never'
  alias catp='bat --plain --paging=never'
fi

if command -v nvim >/dev/null 2>&1; then
  alias vi='nvim'
  alias vim='nvim'
fi

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Git & GitHub OSS workflow shortcuts
alias g='git'
alias gs='git status -sb'
alias gd='git diff'
alias gds='git diff --staged'
alias gl='git lg'
alias gp='git push'
alias gpl='git pull --rebase'
alias gco='git checkout'
alias gcb='git checkout -b'
alias lg='lazygit'

alias ghpr='gh pr list'
alias ghco='gh pr checkout'
alias ghv='gh pr view --web'
alias ghr='gh repo view --web'

# tmux shortcuts
alias t='tmux'
alias ta='tmux attach -t'
alias tl='tmux list-sessions'
alias tn='tmux new -s'

# System & utilities
alias top='btop'
alias http='xh'
alias md='glow'
alias reload='exec "$SHELL" -l'

# Helper functions
mkcd() {
  mkdir -p "$1" && cd "$1"
}

# Fuzzy-find and open a file in Neovim
vf() {
  local file
  file=$(fzf --preview 'bat --color=always --line-range :300 {}') && "${EDITOR:-nvim}" "$file"
}

# Fuzzy-search code with ripgrep + fzf and jump to line in Neovim
rgf() {
  local selection file line
  selection=$(rg --column --line-number --no-heading --color=always --smart-case "${*:-}" |
    fzf --ansi --delimiter : \
      --preview 'bat --color=always {1} --highlight-line {2}' \
      --preview-window 'up,60%,border-bottom,+{2}+3/3,~3') || return
  file=$(echo "$selection" | cut -d: -f1)
  line=$(echo "$selection" | cut -d: -f2)
  "${EDITOR:-nvim}" "+${line}" "$file"
}

# Fuzzy-kill a running process
fkill() {
  local pid
  pid=$(ps -ef | sed 1d | fzf -m --header='[kill process]' | awk '{print $2}')
  if [ -n "$pid" ]; then
    echo "$pid" | xargs kill -"${1:-9}"
  fi
}

# Quick extract for common archive formats
extract() {
  if [ ! -f "$1" ]; then
    echo "'$1' is not a valid file"
    return 1
  fi
  case "$1" in
    *.tar.bz2|*.tbz|*.tbz2) tar xjf "$1" ;;
    *.tar.gz|*.tgz)         tar xzf "$1" ;;
    *.tar.xz|*.txz)         tar xJf "$1" ;;
    *.tar)                  tar xf "$1" ;;
    *.bz2)                  bunzip2 "$1" ;;
    *.gz)                   gunzip "$1" ;;
    *.zip)                  unzip "$1" ;;
    *.Z)                    uncompress "$1" ;;
    *)                      echo "Cannot extract '$1'" ;;
  esac
}
