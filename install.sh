#!/usr/bin/env bash
set -euo pipefail

# Idempotent symlink installer for Copilot CLI instructions/skills and terminal dotfiles.
# Backs up any existing non-symlink target before linking.
#
# Usage:
#   ./install.sh                # Link Copilot configs + terminal dotfiles
#   ./install.sh --copilot-only # Link only ~/.copilot instructions and skills

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
COPILOT_ONLY=false

if [[ "${1:-}" == "--copilot-only" ]]; then
  COPILOT_ONLY=true
fi

backup_created=false

link_file() {
  local src="$1"
  local dst="$2"

  mkdir -p "$(dirname "$dst")"

  if [[ -L "$dst" && "$(readlink -f "$dst")" == "$(readlink -f "$src")" ]]; then
    printf '[ok]      %s -> %s\n' "$dst" "$src"
    return
  fi

  if [[ -e "$dst" || -L "$dst" ]]; then
    mkdir -p "$BACKUP_DIR"
    backup_created=true
    mv "$dst" "$BACKUP_DIR/$(basename "$dst").$(date +%s%N)"
    printf '[backup]  moved existing %s to %s\n' "$dst" "$BACKUP_DIR"
  fi

  ln -s "$src" "$dst"
  printf '[linked]  %s -> %s\n' "$dst" "$src"
}

# 1. Copilot CLI personal always-on instructions and skills (cross-repo, cross-session)
link_file "$DOTFILES_DIR/copilot/copilot-instructions.md" \
  "$HOME/.copilot/copilot-instructions.md"
link_file "$DOTFILES_DIR/copilot/skills/tech-writing" \
  "$HOME/.copilot/skills/tech-writing"

if [[ "$COPILOT_ONLY" == true ]]; then
  printf '\nCopilot CLI instructions and skills linked.\n'
  exit 0
fi

# 2. Shell, Git, and terminal tooling configs
link_file "$DOTFILES_DIR/shell/env.sh" "$HOME/.config/shell/env.sh"
link_file "$DOTFILES_DIR/shell/aliases.sh" "$HOME/.config/shell/aliases.sh"
link_file "$DOTFILES_DIR/shell/inputrc" "$HOME/.inputrc"
link_file "$DOTFILES_DIR/git/gitconfig" "$HOME/.gitconfig"
link_file "$DOTFILES_DIR/config/tmux.conf" "$HOME/.tmux.conf"
link_file "$DOTFILES_DIR/config/starship.toml" "$HOME/.config/starship.toml"
link_file "$DOTFILES_DIR/config/bat/config" "$HOME/.config/bat/config"
link_file "$DOTFILES_DIR/config/lazygit/config.yml" "$HOME/.config/lazygit/config.yml"
link_file "$DOTFILES_DIR/config/btop/btop.conf" "$HOME/.config/btop/btop.conf"
link_file "$DOTFILES_DIR/config/nvim/init.lua" "$HOME/.config/nvim/init.lua"
link_file "$DOTFILES_DIR/config/fontconfig/10-nerd-font-fallback.conf" \
  "$HOME/.config/fontconfig/conf.d/10-nerd-font-fallback.conf"

printf '\nDone.'
if [[ "$backup_created" == true ]]; then
  printf ' Previous files saved in %s.' "$BACKUP_DIR"
fi
printf '\nTip: Run "gh auth setup-git" on a new machine to wire GitHub CLI credentials.\n'
