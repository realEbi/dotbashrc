# ~/.dotbashrc/bash/tools.sh
# Tool-specific config. Every block is guarded, so this file is safe to
# source on ANY machine — it silently skips whatever isn't installed.
# No manual per-machine editing needed when you add/remove a tool.

# --- PATH additions (only if the directory actually exists) ---
[ -d "/opt/nvim-linux-x86_64/bin" ] && export PATH="$PATH:/opt/nvim-linux-x86_64/bin"
[ -d "/usr/local/go/bin" ]         && export PATH="$PATH:/usr/local/go/bin"
[ -d "$HOME/.cargo/bin" ]          && export PATH="$PATH:$HOME/.cargo/bin"
[ -d "$HOME/go/bin" ]              && export PATH="$PATH:$HOME/go/bin"

# --- Neovim ---
if command -v nvim &>/dev/null; then
    export EDITOR="nvim"
    export VISUAL="nvim"
    alias vim="nvim"
    alias vi="nvim"
fi

# --- kubectl ---
if command -v kubectl &>/dev/null; then
    alias k="kubectl"
    # completion is a bit slow to load; comment out if it bugs you
    source <(kubectl completion bash)
fi

# --- Docker ---
if command -v docker &>/dev/null; then
    alias dps="docker ps"
    alias dc="docker compose"
fi

# --- uv (preferred Python manager) ---
if command -v uv &>/dev/null; then
    eval "$(uv generate-shell-completion bash)"
fi

# --- tmux ---
if command -v tmux &>/dev/null; then
    alias ta="tmux attach -t"
    alias tls="tmux ls"
    alias tn="tmux new -s"
fi

# --- fzf ---
if command -v fzf &>/dev/null; then
    source <(fzf --bash)
fi

# --- git ---
if command -v git &>/dev/null; then
    alias gs="git status"
    alias gp="git pull"
    alias gl="git log --oneline --graph --decorate -n 20"
fi
