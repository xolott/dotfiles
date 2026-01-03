# Keep this file minimal: it runs for EVERY zsh invocation, including scripts.

# nvm directory (no heavy loading here)
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"

# Lazy-load nvm only if/when it's used.
# This makes `nvm ...` work in scripts without sourcing nvm.sh in every script.
nvm() {
  # Remove this wrapper after first run
  unfunction nvm 2>/dev/null || true

  if [[ -s "$NVM_DIR/nvm.sh" ]]; then
    source "$NVM_DIR/nvm.sh"
  else
    print -u2 "nvm not found at: $NVM_DIR/nvm.sh"
    return 127
  fi

  nvm "$@"
}