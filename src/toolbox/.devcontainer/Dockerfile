FROM ubuntu:24.04

# Prevent interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive
ENV TERM=xterm-256color

# Install system dependencies
RUN apt-get update && apt-get install -y \
    curl \
    wget \
    git \
    tmux \
    zsh \
    nano \
    sudo \
    ca-certificates \
    gnupg \
    build-essential \
    unzip \
    locales \
    && rm -rf /var/lib/apt/lists/*

# Set up locale
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US:en
ENV LC_ALL=en_US.UTF-8

# Install GitHub CLI
RUN curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg && \
    sudo chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg && \
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null && \
    apt-get update && \
    apt-get install -y gh && \
    rm -rf /var/lib/apt/lists/*

# Create a dev user with sudo privileges
RUN useradd -m -s /bin/zsh -G sudo dev && \
    echo "dev ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

USER dev
WORKDIR /home/dev

# Install Node.js (for Claude Code and other CLIs)
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash - && \
    sudo apt-get install -y nodejs && \
    sudo rm -rf /var/lib/apt/lists/*

# Install Rust (needed for difi)
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
ENV PATH="/home/dev/.cargo/bin:${PATH}"

# Install Starship prompt
RUN curl -sS https://starship.rs/install.sh | sh -s -- -y

# Install chezmoi
RUN sh -c "$(curl -fsLS get.chezmoi.io)" -- -b /home/dev/.local/bin
ENV PATH="/home/dev/.local/bin:${PATH}"

# Initialize and apply dotfiles from friggeri/dotfiles
RUN /home/dev/.local/bin/chezmoi init --apply friggeri

# Install difi (diff viewer)
RUN git clone https://github.com/oug-t/difi.git /tmp/difi && \
    cd /tmp/difi && \
    cargo install --path . && \
    rm -rf /tmp/difi

# Install just (command runner)
RUN cargo install just

# Install Claude Code globally
RUN sudo npm install -g @anthropic-ai/claude-code

# Install GitHub Copilot CLI
RUN sudo npm install -g @githubnext/github-copilot-cli

# Install Omnara
RUN curl -fsSL https://omnara.com/install.sh | bash

# Install Glow (markdown renderer)
RUN sudo mkdir -p /etc/apt/keyrings && \
    curl -fsSL https://repo.charm.sh/apt/gpg.key | sudo gpg --dearmor -o /etc/apt/keyrings/charm.gpg && \
    echo "deb [signed-by=/etc/apt/keyrings/charm.gpg] https://repo.charm.sh/apt/ * *" | sudo tee /etc/apt/sources.list.d/charm.list && \
    sudo apt-get update && \
    sudo apt-get install -y glow && \
    sudo rm -rf /var/lib/apt/lists/*

# Ensure PATH includes all installed binaries
ENV PATH="/home/dev/.local/bin:/home/dev/.cargo/bin:/home/dev/bin:${PATH}"

# Initialize starship for zsh
RUN echo 'eval "$(starship init zsh)"' >> /home/dev/.zshrc

WORKDIR /workspace
