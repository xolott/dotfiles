
# Starship
export STARSHIP_CONFIG=~/.config/starship/starship.toml
eval "$(starship init zsh)"

## NVM (Node Version Manager)
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion


# Terminal Aliases
alias ll="ls -l"
alias la="ls -a"
alias lla="ls -la"

# Git Aliases
alias gs="git status"
alias gc="git commit"
alias gp="git push"
alias gl="git pull"
alias gco="git checkout"
alias gb="git branch"
alias gd="git diff"
alias gcm="git commit -m"
alias gca="git commit --amend"
alias gst="git stash"
alias gsta="git stash apply"

# Pnpm Aliases
alias pni="pnpm install"
alias pnu="pnpm update"
alias pnr="pnpm remove"
alias pns="pnpm start"
alias pnt="pnpm test"
alias pnb="pnpm build"
alias pnd="pnpm dev"