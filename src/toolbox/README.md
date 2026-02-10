# Toolbox - Agentic Coding Environment

A devcontainer template optimized for agentic coding workflows.

## What's Included

- tmux (auto-starts)
- zsh + Starship prompt
- git + GitHub CLI
- Claude Code + GitHub Copilot CLI
- Tools: difi, glow, just, nano, chezmoi, omnara
- Dotfiles: friggeri/dotfiles

## Usage

Once initialized, connect to tmux:

```bash
devcontainer exec --workspace-folder . tmux attach -t dev
```

Or open in VS Code and use the integrated terminal.

## tmux Quick Reference

- **Prefix**: `Ctrl+B`
- **New window**: `Prefix + C`
- **Navigate**: `Prefix + N/P`
- **Split**: `Prefix + %` or `Prefix + "`
- **Detach**: `Prefix + D`
