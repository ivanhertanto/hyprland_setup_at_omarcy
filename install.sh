#!/bin/bash
# Installs this Omarchy setup on top of an existing Omarchy desktop.
# Backs up every file it replaces. Run ./install.sh --help for the options.
set -euo pipefail

REPO=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)
CONFIG="$HOME/.config"
BACKUPS="$HOME/.local/state/hyprland-setup-backup"
SOURCE_LINE='source ~/.config/bash/prompt-gap.sh'
FILES=(
  hypr/looknfeel.lua
  ghostty/config
  ghostty/shaders/cursor_trail.glsl
  starship.toml
  bash/prompt-gap.sh
)

usage() {
  cat <<'HELP'
Usage: ./install.sh [options]

With no options: window look, Ghostty look, Starship prompt, and Ghostty as the
default terminal. Files that get replaced are backed up first.

  --bar        Also add CPU, GPU and RAM to the bar (OmaStats, a third-party plugin)
  --fonts      Also install the extra fonts (asks for your password)
  --brave      Also make Brave the default browser (may ask for your password)
  --node       Also install Node.js LTS through mise
  --all        All of the above
  --dry-run    Show what would happen and change nothing
  --undo       Put back the files from the latest backup (run it again to go one
               install further back)
  -h, --help   Show this help
HELP
}

say() { printf '\n==> %s\n' "$*"; }
die() { printf 'Error: %s\n' "$*" >&2; exit 1; }
run() { if ((DRY)); then printf 'would run: %s\n' "$*"; else "$@"; fi; }

# sudo needs a terminal to ask for the password. Without one, as when an AI
# agent runs this, open a window where the person can type it.
run_with_password() {
  if ((DRY)) || [[ -t 0 ]]; then
    run "$@"
  else
    echo "A window will open: type your password there. It finishes on its own."
    omarchy-launch-floating-terminal-with-presentation "$*" >/dev/null 2>&1 &
    PENDING+=("$*")
  fi
}

DRY=0 UNDO=0 BAR=0 FONTS=0 BRAVE=0 NODE=0 PENDING=()
while (($#)); do
  case $1 in
  --bar) BAR=1 ;;
  --fonts) FONTS=1 ;;
  --brave) BRAVE=1 ;;
  --node) NODE=1 ;;
  --all) BAR=1 FONTS=1 BRAVE=1 NODE=1 ;;
  --dry-run) DRY=1 ;;
  --undo) UNDO=1 ;;
  -h | --help) usage; exit 0 ;;
  *) usage >&2; die "unknown option: $1" ;;
  esac
  shift
done

((EUID != 0)) || die "run this as your normal user, not as root"
[[ $REPO != "$(cd "$CONFIG" && pwd -P)" ]] || die "clone this repo outside ~/.config and run it from there"

if ((UNDO)); then
  latest=$(find "$BACKUPS" -mindepth 1 -maxdepth 1 -type d ! -name '*.restored' 2>/dev/null | sort | tail -1)
  [[ -n $latest ]] || die "no backup found in $BACKUPS"
  say "Restoring from $latest"
  for file in "${FILES[@]}"; do
    if [[ -e $latest/$file ]]; then
      run cp "$latest/$file" "$CONFIG/$file"
    else
      run rm -f "$CONFIG/$file" # it did not exist before the install
    fi
  done
  if [[ -e $latest/added-bashrc-line ]]; then
    run sed -i "\\#^$SOURCE_LINE\$#d" "$HOME/.bashrc"
  fi
  run mv "$latest" "$latest.restored"
  run hyprctl reload
  echo "Done. Default apps, fonts, Node.js and the bar plugin are left as they are."
  echo "To remove the bar plugin: omarchy plugin remove crmne.omastats"
  exit 0
fi

command -v omarchy >/dev/null || die "Omarchy was not found; this setup is only for Omarchy"
[[ -f $CONFIG/hypr/hyprland.lua ]] || die "~/.config/hypr/hyprland.lua is missing; this needs an Omarchy with the Lua Hyprland config (made on 4.6.3)"
for file in "${FILES[@]}"; do [[ -f $REPO/$file ]] || die "missing from this repo: $file"; done

backup="$BACKUPS/$(date +%Y%m%d-%H%M%S)"
say "Backing up your current files to $backup"
run mkdir -p "$backup"
for file in "${FILES[@]}"; do
  if [[ -e $CONFIG/$file ]]; then
    run mkdir -p "$backup/$(dirname "$file")"
    run cp "$CONFIG/$file" "$backup/$file"
  fi
done

say "Copying the new files"
for file in "${FILES[@]}"; do
  run mkdir -p "$CONFIG/$(dirname "$file")"
  run cp "$REPO/$file" "$CONFIG/$file"
done
if ! grep -qE '^(_prompt_gap\(\)|source ~/\.config/bash/prompt-gap\.sh$)' "$HOME/.bashrc" 2>/dev/null; then
  if ((DRY)); then
    echo "would add to ~/.bashrc: $SOURCE_LINE"
  else
    printf '%s\n' "$SOURCE_LINE" >>"$HOME/.bashrc"
    touch "$backup/added-bashrc-line"
  fi
fi

say "Setting Ghostty as the default terminal"
if command -v ghostty >/dev/null; then
  run omarchy default terminal ghostty
else
  run_with_password omarchy-default-terminal --install ghostty
fi

say "Applying the Hyprland settings"
run omarchy hyprland corners theme
run hyprctl reload
if ((!DRY)); then
  sleep 1
  errors=$(hyprctl configerrors)
  if [[ -n ${errors//[[:space:]]/} ]]; then
    printf '%s\n' "$errors" >&2
    die "Hyprland reported the errors above. Go back with: ./install.sh --undo"
  fi
fi

if ((BAR)); then
  say "Adding CPU, GPU and RAM to the bar (OmaStats)"
  if [[ ! -d $CONFIG/omarchy/plugins/crmne.omastats ]]; then
    run omarchy plugin add https://github.com/crmne/omastats.git --yes
  fi
  run omarchy plugin enable crmne.omastats --section left
  run omarchy bar set crmne.omastats modules "cpu,gpu,memory,sensors"
  run omarchy bar set crmne.omastats barSensors "cpu,gpu"
  for style in cpuStyle gpuStyle memoryStyle; do
    run omarchy bar set crmne.omastats "$style" text
  done
  run omarchy bar set crmne.omastats publicIp false --json
fi

if ((NODE)); then
  say "Installing Node.js LTS through mise"
  run mise use -g node@lts
fi

if ((BRAVE)); then
  say "Setting Brave as the default browser"
  if command -v brave >/dev/null; then
    run omarchy default browser brave
  else
    run_with_password omarchy-default-browser --install brave
  fi
fi

if ((FONTS)); then
  say "Installing the extra fonts"
  run_with_password omarchy-pkg-add ttf-hack-nerd otf-comicshanns-nerd ttf-ubuntu-nerd ttf-ubuntu-mono-nerd
  echo "Comic Neue is in the AUR. If you want it: yay -S ttf-comic-neue"
fi

if ((DRY)); then
  say "Dry run: nothing was changed"
  exit 0
fi

say "Done"
if ((${#PENDING[@]})); then
  echo "Still waiting for your password in a separate window:"
  printf '  %s\n' "${PENDING[@]}"
fi
echo "Open a new Ghostty window (Super + Enter) to see the result."
echo "To go back: ./install.sh --undo"
