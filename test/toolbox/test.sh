#!/bin/bash
set -e

echo "Testing toolbox template..."

# Test all expected tools are installed
devcontainer exec --workspace-folder . zsh -c "
  which git && echo '✓ git' || exit 1
  which gh && echo '✓ gh' || exit 1
  which tmux && echo '✓ tmux' || exit 1
  which glow && echo '✓ glow' || exit 1
  which difi && echo '✓ difi' || exit 1
  which just && echo '✓ just' || exit 1
  which starship && echo '✓ starship' || exit 1
  echo '✓ All tools found'
"

# Test tmux session is created
devcontainer exec --workspace-folder . tmux has-session -t dev && echo "✓ tmux session exists" || exit 1

echo "✓ All tests passed"
