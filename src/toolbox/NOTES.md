## Usage

Once the devcontainer is built, connect to tmux:

```bash
devcontainer exec --workspace-folder . tmux attach -t dev
```

## tmux Basics

- **Prefix**: `Ctrl+B`
- **New window**: `Prefix + C`
- **Navigate**: `Prefix + N/P`
- **Split**: `Prefix + %` or `Prefix + "`
- **Detach**: `Prefix + D`

## What's Included

- **Shell**: zsh with Starship prompt
- **Version Control**: git + GitHub CLI
- **AI Assistants**: Claude Code + GitHub Copilot CLI
- **Tools**: tmux, difi, glow, just, nano, chezmoi, omnara
- **Dotfiles**: Automatically initialized from friggeri/dotfiles

## Philosophy

This template is designed for **agentic coding** - a terminal-first workflow optimized for AI assistants. The persistent tmux session ensures your development environment survives container restarts, while the integrated AI tools provide seamless assistance.
