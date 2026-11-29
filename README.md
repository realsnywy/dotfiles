# dotfiles

My personal Linux configuration files, managed with [chezmoi](https://www.chezmoi.io/).

## Bootstrapping a new machine

```sh
git clone https://github.com/<you>/dotfiles.git ~/Documents/GitHub/dotfiles
cd ~/Documents/GitHub/dotfiles
./bootstrap.sh
```

`bootstrap.sh` installs `chezmoi` into `~/.local/bin` if it is missing, then
applies this repo as the chezmoi source. It is idempotent, so re-running it
safely updates the machine.

Handy variants:

```sh
./bootstrap.sh --dry-run          # preview changes
./bootstrap.sh --verbose          # show each change
chezmoi --source ~/Documents/GitHub/dotfiles status
chezmoi --source ~/Documents/GitHub/dotfiles diff
```

## Saving changes

Edit files in `$HOME` as usual, then capture them into the repo:

```sh
./scripts/capture.sh          # add/update the curated set
git add -A && git commit -m "update config"
```

Everything is stored directly in this repo (no separate `~/.local/share/chezmoi`
source directory). Files are named using chezmoi's `dot_`/`private_` conventions.

## What is backed up

**Shell / terminal / X11**

- `.bash_profile`, `.zshrc`, `.Xdefaults`, `.gtkrc-2.0`
- `.config/alacritty`, `.config/fish/config.fish`, `.config/btop`
- `.config/fastfetch`, `.config/fontconfig`, `.config/libinput-gestures.conf`

**Git, editors, misc tools**

- `.gitconfig`, `.config/micro/settings.json`, `.config/opencode/cli.json`
- `.config/QtProject.conf`, `.config/Trolltech.conf`
- `.config/mimeapps.list`, `.config/user-dirs.dirs`
- `.config/vlc`, `.config/kde-material-you-colors`
- `.config/Code/User`, `.config/VSCodium/User` (settings + keybindings)
- `.config/ghb` (HandBrake preferences/presets)
- `.config/sunshine` (`sunshine.conf`, `apps.json`)
- `.config/systemd/user` (rclone mount unit)
- `.config/pipewire` low-latency override

**KDE / Plasma**

- Core: `kdeglobals`, `kwinrc`, `kwinoutputconfig.json`, `kcminputrc`,
  `kglobalshortcutsrc`, `kded5rc`, `krunnerrc`, `kscreenlockerrc`,
  `ksmserverrc`, `kaccessrc`, `ktrashrc`, `kiorc`, `kwalletrc`
- Plasma: `plasmarc`, `plasmashellrc`, `plasmanotifyrc`,
  `plasma-org.kde.plasma.desktop-appletsrc`, `powerdevilrc`,
  `systemsettingsrc`, `kde.org/plasmashell.conf`
- Defaults: `.config/kdedefaults`
- Apps: `arkrc`, `dolphinrc`, `filetypesrc`, `gwenviewrc`, `katerc`,
  `konsolerc`, `kwriterc`, `spectaclerc`, `kolourpaintrc`, `kritarc`
- GTK themes generated for KDE: `.config/gtk-3.0`, `.config/gtk-4.0`

**Home**

- `.nvidia-settings-rc`

## What is deliberately NOT backed up

`.chezmoiignore` also prevents repo files (`README.md`, `LICENSE`,
`bootstrap.sh`, `scripts/`) from being copied into `$HOME`.

Excluded because they contain **secrets or credentials**:

- `.ssh/` (private keys)
- `.gnupg/`
- `.config/rclone/` (`rclone.conf` holds cloud tokens)
- `.config/opencode/service.json` (service password)
- `.config/kdeconnect/` (device private keys/certificates)
- `.config/pulse/` (cookie)
- `.config/sunshine/credentials/`

Excluded because they are **machine-specific, generated, or bulky**:

- `.cache/`, `.local/share/`, `.local/state/`
- `.config/obs-studio/` (~157 MB of logs/recordings/cache)
- `.config/discord/`, `.config/BraveSoftware/`, `.config/Signal/`
- `.config/qBittorrent/` (download state)
- editor `CachedData/`, `logs/`, `workspaceStorage/`
- `.config/fish/fish_variables`, `.config/ghb/*.log*`, `.config/ghb/*.pid*`
- `.config/sunshine/grids/` and `*.log*` (generated overlay images)
