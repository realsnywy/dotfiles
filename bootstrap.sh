#!/usr/bin/env bash
#
# bootstrap.sh — set up a fresh machine from this dotfiles repo using chezmoi.
#
# Usage:
#   ./bootstrap.sh              # apply dotfiles to $HOME
#   ./bootstrap.sh --dry-run    # show what would change (extra args go to `chezmoi apply`)
#   ./bootstrap.sh --verbose
#
set -euo pipefail

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="${HOME}/.local/bin"

log() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33mwarning:\033[0m %s\n' "$*" >&2; }
die() { printf '\033[1;31merror:\033[0m %s\n' "$*" >&2; exit 1; }

install_chezmoi() {
  if command -v chezmoi >/dev/null 2>&1; then
    log "chezmoi found: $(command -v chezmoi) ($(chezmoi --version | head -n1))"
    return
  fi

  if [[ -x "${BIN_DIR}/chezmoi" ]]; then
    log "Using existing ${BIN_DIR}/chezmoi"
    export PATH="${BIN_DIR}:${PATH}"
    return
  fi

  log "Installing chezmoi into ${BIN_DIR}"
  mkdir -p "${BIN_DIR}"

  if command -v curl >/dev/null 2>&1; then
    sh -c "$(curl -fsLS https://get.chezmoi.io)" -- -b "${BIN_DIR}"
  elif command -v wget >/dev/null 2>&1; then
    sh -c "$(wget -qO- https://get.chezmoi.io)" -- -b "${BIN_DIR}"
  else
    die "Need curl or wget to install chezmoi. Install chezmoi manually and re-run."
  fi

  export PATH="${BIN_DIR}:${PATH}"
}

main() {
  [[ -d "${REPO_DIR}/.git" ]] || warn "This does not look like a git checkout of the dotfiles repo."

  install_chezmoi
  command -v chezmoi >/dev/null 2>&1 || die "chezmoi is still not on PATH."

  log "Applying dotfiles from ${REPO_DIR}"
  chezmoi --source "${REPO_DIR}" apply "$@"

  log "Applied. Review status with:"
  printf '    chezmoi --source %q status\n' "${REPO_DIR}"
}

main "$@"
