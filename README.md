# Toolbox - Devcontainer Template

A self-contained devcontainer template for agentic coding with tmux, Claude Code, and essential tools.

## What's Included

- **Shell**: zsh + Starship prompt
- **Multiplexer**: tmux (auto-starts on container start)
- **Version Control**: git + GitHub CLI
- **AI Assistants**: Claude Code + GitHub Copilot CLI
- **Tools**: difi, glow, just, nano, chezmoi, omnara
- **Dotfiles**: Automatically initialized from friggeri/dotfiles

---

## Using in Your Projects

### Option 1: VS Code

1. Open Command Palette → **"Add Dev Container Configuration Files..."**
2. Search for **"friggeri"** or **"toolbox"**
3. Select the template and build

### Option 2: CLI

```bash
devcontainer templates apply -t ghcr.io/friggeri/devcontainers/toolbox
devcontainer up --workspace-folder .
```

### Option 3: Manual

Copy `src/toolbox/.devcontainer/` to your project's `.devcontainer/` directory.

---

## Using the Devcontainer

```bash
# Start the container
devcontainer up --workspace-folder .

# Attach to tmux session
devcontainer exec --workspace-folder . tmux attach -t dev
```

Or in VS Code: **"Reopen in Container"**

---

## tmux Basics

- **Prefix**: `Ctrl+B`
- **New window**: `Prefix + C`
- **Navigate**: `Prefix + N/P`
- **Split**: `Prefix + %` or `Prefix + "`
- **Detach**: `Prefix + D`

---

## Development

### Repository Structure

```
Toolbox/
├── .devcontainer/              # Devcontainer for developing this template
├── .github/
│   ├── actions/
│   │   └── smoke-test/         # Test infrastructure
│   └── workflows/
│       ├── release.yaml        # Publish templates to GHCR
│       └── test-pr.yaml        # Test templates on PRs
├── src/
│   └── toolbox/
│       ├── devcontainer-template.json
│       ├── NOTES.md
│       └── .devcontainer/
│           ├── devcontainer.json
│           └── Dockerfile      # Self-contained build
├── test/
│   └── toolbox/
│       └── test.sh             # Smoke tests
└── README.md
```

### Testing Locally

```bash
cd src/toolbox
devcontainer up --workspace-folder .
devcontainer exec --workspace-folder . tmux attach -t dev
# Verify all tools are present
```

### Publishing

The template is published to GitHub Container Registry (GHCR) via GitHub Actions:

1. Push changes to the `main` branch
2. Go to **Actions** → **"Release Dev Container Templates"**
3. Click **"Run workflow"**

The template will be published to: `ghcr.io/friggeri/devcontainers/toolbox`

### Running Tests

Tests run automatically on pull requests via the `test-pr.yaml` workflow. The smoke tests verify:
- All expected tools are installed
- tmux session is created on startup
- Basic functionality works

---

## Architecture

This template follows the official devcontainer template pattern from [devcontainers/template-starter](https://github.com/devcontainers/template-starter):

- **Self-contained**: Dockerfile is included in the template itself
- **No external dependencies**: No Docker Hub image required
- **Standard publishing**: Uses official `devcontainers/action` for publishing
- **Auto-generated docs**: README is generated from template metadata

The template builds from scratch when applied, ensuring users always get the latest configuration without external image dependencies.

---

## Philosophy

Built for **agentic coding** - a terminal-first workflow optimized for AI assistants. The persistent tmux session ensures your development environment survives container restarts, while the integrated AI tools (Claude Code, Copilot CLI) provide seamless assistance.

---

## License

MIT - see [LICENSE](LICENSE)
