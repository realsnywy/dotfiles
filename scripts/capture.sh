#!/usr/bin/env bash
#
# capture.sh — copy the curated set of configs from $HOME into the chezmoi
# source tree. Run this after you change a dotfile to stage the update.
#
# Usage:
#   scripts/capture.sh            # add/update curated files
#   scripts/capture.sh --dry-run  # show what would be added
#
set -euo pipefail

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
CHEZMOI=(chezmoi --source "${REPO_DIR}")

# Files (relative to $HOME)
FILES=(
  # shell / terminal / X11
  .bash_profile
  .zshrc
  .Xdefaults
  .gtkrc-2.0
  .nvidia-settings-rc

  # git / editors
  .gitconfig
  .config/micro/settings.json
  .config/opencode/cli.json

  # terminals / tools
  .config/alacritty/alacritty.toml
  .config/btop/btop.conf
  .config/fastfetch/config.jsonc
  .config/fish/config.fish
  .config/fontconfig/fonts.conf
  .config/libinput-gestures.conf
  .config/pipewire/pipewire.conf.d/10-lowlatency.conf

  # misc app configs
  .config/QtProject.conf
  .config/Trolltech.conf
  .config/mimeapps.list
  .config/user-dirs.dirs
  .config/kde-material-you-colors/config.conf

  # KDE / Plasma
  .config/kdeglobals
  .config/kwinrc
  .config/kwinoutputconfig.json
  .config/kcminputrc
  .config/kded5rc
  .config/kglobalshortcutsrc
  .config/krunnerrc
  .config/kscreenlockerrc
  .config/ksmserverrc
  .config/kaccessrc
  .config/ktrashrc
  .config/kiorc
  .config/kwalletrc
  .config/kdedefaults/kdeglobals
  .config/kdedefaults/kwinrc
  .config/kdedefaults/plasmarc
  .config/plasmarc
  .config/plasmashellrc
  .config/plasmanotifyrc
  .config/plasma-org.kde.plasma.desktop-appletsrc
  .config/powerdevilrc
  .config/systemsettingsrc
  .config/kde.org/plasmashell.conf

  # KDE applications
  .config/arkrc
  .config/dolphinrc
  .config/filetypesrc
  .config/gwenviewrc
  .config/katerc
  .config/konsolerc
  .config/kwriterc
  .config/spectaclerc
  .config/kolourpaintrc
  .config/kritarc
  .config/vlc/vlcrc

  # dev tool settings
  .config/Code/User/settings.json
  .config/Code/User/keybindings.json
  .config/VSCodium/User/settings.json
  .config/VSCodium/User/keybindings.json

  # sunshine / handbrake (specific files only)
  .config/sunshine/sunshine.conf
  .config/sunshine/apps.json
  .config/ghb/preferences.json
  .config/ghb/presets.json

  # systemd user units
  .config/systemd/user/rclone-mount@.service
)

# Directories (relative to $HOME) — added recursively
DIRS=(
  .config/gtk-3.0
  .config/gtk-4.0
)

add() {
  local path="${HOME}/$1"
  if [[ -e "${path}" || -L "${path}" ]]; then
    "${CHEZMOI[@]}" add "${path}" >/dev/null && printf '  + %s\n' "$1"
  else
    printf '  - %s (missing, skipped)\n' "$1"
  fi
}

note() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }

note "Capturing files into ${REPO_DIR}"
for f in "${FILES[@]}"; do add "$f"; done

note "Capturing directories"
for d in "${DIRS[@]}"; do add "$d"; done

note "Done. Review with: git -C ${REPO_DIR} status && chezmoi --source ${REPO_DIR} diff"
