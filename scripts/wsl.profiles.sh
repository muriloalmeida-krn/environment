#!/bin/bash

#source .env

rm -rf ~/git && ln -s "/mnt/c/Users/Murilo\ Almeida/git" ~/git

# --- .bashrc content ---
[[ ! -f ~/.bashrc ]] && cat <<EOF > ~/.bashrc
# Custom Aliases
alias dps="docker ps --format 'table {{.ID}}\t{{.Names}}\t{{.Status}}\t{{.Ports}}'"
alias dpsa="docker ps -a --format 'table {{.ID}}\t{{.Names}}\t{{.Status}}\t{{.Ports}}'"
alias cls="clear"
alias dev="cd /mnt/c/Users/Murilo\ Almeida/git"
EOF

echo "Profile files created successfully."