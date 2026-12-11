# dotfiles

Portable Copilot CLI writing standards, skills, and Linux developer terminal configuration.
Clone this repository on any machine and run `./install.sh` to symlink every config into place.

## What is included

| Component | Source path | Target path | Purpose |
| :--- | :--- | :--- | :--- |
| **Always-on writing rules** | `copilot/copilot-instructions.md` | `~/.copilot/copilot-instructions.md` | Enforces ISO 24495-1, ASD-STE100, Google, and MDN clarity rules in every Copilot CLI session |
| **Technical writing skill** | `copilot/skills/tech-writing/` | `~/.copilot/skills/tech-writing/` | On-demand `/tech-writing` workflow (`SKILL.md`) plus ranked standard traceability ([`STANDARDS.md`](copilot/skills/tech-writing/STANDARDS.md)) |
| **Shell environment** | `shell/env.sh`, `shell/aliases.sh`, `shell/inputrc` | `~/.config/shell/`, `~/.inputrc` | Shared Bash/Zsh `PATH`, `fzf`, `bat`, `eza`, and Git aliases |
| **Terminal UI & tools** | `config/` | `~/.tmux.conf`, `~/.config/*` | Tokyo Night config for `tmux`, `starship`, `bat`, `lazygit`, `btop`, `nvim`, and fontconfig |
| **Git defaults** | `git/gitconfig` | `~/.gitconfig` | `delta` diffs, `zdiff3` merges, `histogram` diffs, and helper aliases |

## Install on a new machine

Prerequisites: `git` and `bash`.

1. Clone this repository:
   ```bash
   git clone https://github.com/pKalaga/dotfiles.git ~/dev/dotfiles
   cd ~/dev/dotfiles
   ```
2. Link all configs (or pass `--copilot-only` to link only Copilot instructions and skills):
   ```bash
   ./install.sh
   ```
3. Verify Copilot CLI discovers both the personal instructions and the `/tech-writing` skill:
   ```bash
   copilot instruction list
   copilot skill list
   ```
4. If you use GitHub CLI for HTTPS pushes, bind Git credentials on the new machine:
   ```bash
   gh auth setup-git
   ```

## Writing standards summary

Both `copilot/copilot-instructions.md` and `copilot/skills/tech-writing/SKILL.md` combine five recognized standards:
- **ISO 24495-1:2023** (Plain Language: relevant, findable, understandable, usable)
- **ISO/IEC/IEEE 26514:2022** (Software user documentation structure)
- **ASD-STE100 Issue 9** (Short sentences and one term per concept)
- **Google Developer Documentation Style Guide** (Active voice, second person, condition-first steps, code/UI formatting)
- **MDN Web Docs Writing Style Guide** (Scannable hierarchy, inclusive terminology, layout-independent references)

Because `~/.copilot/copilot-instructions.md` and `~/.copilot/skills/tech-writing/SKILL.md` are symlinks to this repository, every edit you commit here stays active across sessions and carries cleanly to other machines.
