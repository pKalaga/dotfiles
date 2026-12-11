# Shared environment configuration for Bash and Zsh

# Prepend ~/.local/bin, mise shims, and ~/go/bin cleanly without duplicates
for dir in "$HOME/go/bin" "$HOME/.local/share/mise/shims" "$HOME/.local/bin"; do
  case ":$PATH:" in
    *":$dir:"*) ;;
    *) export PATH="$dir:$PATH" ;;
  esac
done

export EDITOR="nvim"
export VISUAL="nvim"
export PAGER="less -FRX"
export BAT_THEME="tokyonight_night"
export COLORTERM="truecolor"

# Colored man pages via bat
if command -v bat >/dev/null 2>&1; then
  export MANPAGER="sh -c 'col -bx | bat -l man -p'"
  export MANROFFOPT="-c"
fi

# fzf — Tokyo Night palette + fd/bat/eza previews
export FZF_DEFAULT_COMMAND='fd --hidden --strip-cwd-prefix --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='fd --type=d --hidden --strip-cwd-prefix --exclude .git'
export FZF_DEFAULT_OPTS="\
  --height=60% --layout=reverse --border=rounded --info=inline-right \
  --highlight-line --ansi \
  --color=bg+:#283457,bg:#16161e,border:#27a1b9,fg:#c0caf5,gutter:#16161e \
  --color=header:#ff9e64,hl+:#2ac3de,hl:#2ac3de,info:#545c7e,marker:#ff007c \
  --color=pointer:#ff007c,prompt:#2ac3de,query:#c0caf5:regular \
  --color=scrollbar:#27a1b9,separator:#ff9e64,spinner:#ff007c"

export FZF_CTRL_T_OPTS="--preview 'bat --color=always --line-range :300 {} 2>/dev/null || eza --tree --color=always {} | head -200'"
export FZF_ALT_C_OPTS="--preview 'eza --tree --level=2 --color=always {} | head -200'"
