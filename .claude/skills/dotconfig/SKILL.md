---
name: dotconfig
description: Manage dotfiles via bare git repo. Use when working with dotfiles, nvim config, or committing changes to ~/.config files.
---

# Dotfiles Management

Dotfiles are managed via a bare git repo.

## Commands
- Alias: `dotconfig` = `/usr/bin/git --git-dir=$HOME/.dotconfig/ --work-tree=$HOME`
- Use `dotconfig status`, `dotconfig diff`, `dotconfig add`, `dotconfig commit` etc.
- In scripts/CI, expand the alias: `/usr/bin/git --git-dir=$HOME/.dotconfig/ --work-tree=$HOME <command>`

## Important: Paths Must Be Relative
All paths tracked by dotconfig are relative to `$HOME` (the work tree root). When adding files, always use paths relative to `$HOME` — never absolute paths. This ensures files check out correctly on any machine.

## Important: Keep This Skill Updated
When adding new configs to dotconfig, update the tracked configs list below.

## Tracked Configs
- `~/.config/nvim/` — Neovim (lazy.nvim, Neovim 0.11+)
- `~/.config/worktrunk/config.toml` — worktrunk (`wt`) worktree paths, aliases, and hooks; install with `cargo install worktrunk --locked`
- `~/.config/systemd/user/rust_analyzer.slice` — shared memory cap for nvim's rust-analyzer instances
- `~/.tmux.conf` — tmux (TPM plugins)
- `~/.config/rex/init.lua` — Rex terminal multiplexer keybindings, mirroring `~/.tmux.conf`; run `rex config reload` after changes
- `~/.bashrc`, `~/.zshrc` — shell configs
- `~/.aerospace.toml` — aerospace window manager (macOS)
- `~/.ripgreprc` — ripgrep defaults
- `~/.gitignore_global` — global gitignore
- `~/.cursor/` — Cursor editor settings and keybindings
- `~/.vim/vimrc` — legacy vim config
- `~/.claude/skills/dotconfig/` — this skill
- `~/.claude/settings.json` — Claude Code user settings
- `~/.shellrc` — shared bash+zsh config (aliases, env, portable functions)
- `~/bin/dotfiles-bootstrap` — installs zsh plugins on a new machine
- `~/CLAUDE.md` — Claude Code home config
- `~/.agents/AGENTS.md` — canonical cross-tool agent instructions (source of truth for Claude + Codex)
- `~/.claude/CLAUDE.md` — Claude Code user-global memory; imports `@~/.agents/AGENTS.md`
- `~/.codex/AGENTS.md` — symlink to `~/.agents/AGENTS.md` (Codex global instructions)
