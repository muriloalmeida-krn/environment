#!/bin/bash

source .env

# --- Generate SSH Key if not exists ---
SSH_KEY="$HOME/.ssh/id_ed25519"
if [ ! -f "$SSH_KEY" ]; then
    echo "Generating new SSH key (ed25519)..."
    mkdir -p ~/.ssh
    ssh-keygen -t ed25519 -f "$SSH_KEY" -C "git"
fi

AGE_KEY="$HOME/.config/sops/age/keys.txt"
if [ ! -f "$AGE_KEY" ]; then
    echo "Generating age private key..."
    mkdir -p ~/.config/sops/age
    age-keygen -o ~/.config/sops/age/keys.txt
fi

# --- .bashrc content ---
[[ ! -f ~/.bashrc ]] && cat <<EOF > ~/.bashrc
alias vs='/c/Program Files/Microsoft Visual Studio/2022/Professional/Common7/IDE/devenv.exe *.sln &'
alias gits='git status'
alias gita='git add .'
alias gitka='gitk --all &'
alias dps="wsl docker ps --format 'table {{.ID}}\t{{.Names}}\t{{.Status}}\t{{.Ports}}'"
alias dpsa="wsl docker ps -a --format 'table {{.ID}}\t{{.Names}}\t{{.Status}}\t{{.Ports}}'"
alias pn="pnpm"
alias cls="clear"
alias dev="cd $GIT_ROOT"

# SSH Agent Automation
env=~/.ssh/agent.env
agent_load_env () {
    test -f "\$env" && . "\$env" >| /dev/null
}
agent_start () {
    (umask 077; ssh-agent >| "\$env")
    . "\$env" >| /dev/null
}
agent_load_env
agent_run_state=\$(ssh-add -l >| /dev/null 2>&1; echo \$?)
if [ ! "\$SSH_AUTH_SOCK" ] || [ \$agent_run_state = 2 ]; then
    agent_start
    ssh-add ~/.ssh/id_ed25519
elif [ "\$SSH_AUTH_SOCK" ] && [ \$agent_run_state = 1 ]; then
    ssh-add ~/.ssh/id_ed25519
fi
unset env
# END SSH Agent Automation

### Age Keys
export SOPS_AGE_KEY_FILE="$HOME/.config/sops/age/keys.txt"
EOF

# --- .gitconfig content ---
[[ ! -f ~/.gitconfig ]] && cat <<EOF > ~/.gitconfig
[user]
	name = $USER_NAME
	email = $USER_EMAIL
[init]
    defaultBranch = $GIT_DEFAULT_BRANCH
[alias]
	ci = commit
	co = checkout
EOF

# --- .wslconfig content ---
[[ ! -f ~/.wslconfig ]] && cat <<EOF > ~/.wslconfig
[wsl2]
memory=$WSL_MAX_MEMORY
processors=$WSL_MAX_CPU
swap=$WSL_SWAP_FILE_SIZE
EOF

echo "Profile files created successfully."

echo "Age public key:"
age-keygen -y "$AGE_KEY"

echo "SSH public key:"
cat "$SSH_KEY.pub"