# ~/.dotbashrc/bashrc
# This file gets symlinked to ~/.bashrc by install.sh.
# It just loads every module in bash/, then any machine-local overrides.

# Resolve the repo's real location through the symlink, so the repo can
# live anywhere — no hardcoded path to keep in sync with install.sh.
DOTBASHRC_DIR="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"

for f in "$DOTBASHRC_DIR/bash/"*.sh; do
    [ -r "$f" ] && source "$f"
done

# Machine-local overrides (work proxy, secrets, one-off aliases).
# This file is gitignored — it never leaves the machine it's created on.
[ -r "$HOME/.bashrc.local" ] && source "$HOME/.bashrc.local"

# Keep tmux's server PATH in sync with this shell's PATH (fixes tmux status-bar
# #() commands like gitmux not finding binaries only on the interactive PATH).
[ -n "$TMUX" ] && tmux setenv -g PATH "$PATH"
