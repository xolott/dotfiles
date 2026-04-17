
# Starship
export STARSHIP_CONFIG=~/.config/starship/starship.toml
eval "$(starship init zsh)"

## NVM (Node Version Manager)
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# NVM Aliases
alias nu="nvm use"
alias nvi="nvm install"
nuf() {
  if [ -f .node-version ]; then
    nvm use "$(cat .node-version)"
  else
    echo ".node-version file not found!"
  fi
}
nvif() {
  if [ -f .node-version ]; then
    nvm install "$(cat .node-version)"
  else
    echo ".node-version file not found!"
  fi
}

# Terminal Aliases
alias ll="ls -l"
alias la="ls -laFh"
alias cl="clear"
alias 1d="cd .."
alias 2d="cd ../.."
alias 3d="cd ../../.."
alias 4d="cd ../../../.."
alias 5d="cd ../../../../.."
alias count="ls | wc -l"
alias countf="find . -type f | wc -l"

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
alias pn="pnpm"
alias pni="pnpm install"
alias pnu="pnpm update"
alias pnr="pnpm remove"
alias pns="pnpm start"
alias pnt="pnpm test"
alias pnb="pnpm build"
alias pnd="pnpm dev"

# Docker CLI completions
fpath=(/Users/jose/.docker/completions $fpath)
autoload -Uz compinit
compinit
# End of Docker CLI completions

# Docker Aliases
alias d="docker"
alias dc="docker compose"
alias dcu="docker compose up"
alias dcud="docker compose up -d"
alias dcd="docker compose down"
alias dcb="docker compose build"
alias dcl="docker compose logs"
alias dcp="docker compose ps"


# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/jose/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/jose/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/jose/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/jose/google-cloud-sdk/completion.zsh.inc'; fi

# This allows tools like Claude Code to work in the terminal
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc && source ~/.zshrc