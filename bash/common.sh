# ~/.dotbashrc/bash/common.sh
# Config identical on every machine. No conditionals needed here.

# --- History ---
HISTSIZE=20000
HISTFILESIZE=200000

# Search history with up/down arrow (matches partially typed command)
if [[ $- == *i* ]]
then
    bind '"\e[A": history-search-backward'
    bind '"\e[B": history-search-forward'
fi

# --- Prompt ---
PS1='☯  \[\e[0;31m\]\t \u@\h:\W$ \[\e[0;32m\]'

# --- Timezone ---
export TZ='Europe/Berlin'

# --- Base PATH ---
export PATH="$HOME/.local/bin:$PATH"
