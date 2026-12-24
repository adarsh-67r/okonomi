#!/usr/bin/env bash
# okonomi (お好み): my picks on top of Omarchy.
#   ./install.sh        set up this machine: packages, files, settings
#   ./install.sh files  only put the files from home/ in place
#   ./install.sh save   copy this machine's files into the repo
set -euo pipefail
cd "$(dirname "$0")"

# Relative to $HOME. The repo is public: never add anything holding tokens or keys.
FILES=(
  .bashrc
  .config/fastfetch/config.jsonc
  .config/hypr/hyprland.lua
  .config/omarchy/branding
  .config/omarchy/plugins/adarsh.arch-logo
  .config/omarchy/shell.json
)

save() {
  # Only over committed copies, so git can always undo a save.
  [[ -z $(git status --porcelain home) ]] || { echo "Commit the changes in home/ first."; exit 1; }
  local f
  for f in "${FILES[@]}"; do
    [[ -e ~/$f ]] || { echo "Not on this machine, kept the repo's copy: ~/$f"; continue; }
    rm -rf "home/$f"
    mkdir -p "home/$(dirname "$f")"
    cp -a ~/"$f" "home/$f"
  done
  if grep -rnF "$HOME" home; then echo "The lines above only work for this username. Fix them before committing."; fi
  echo "Saved. Review with: git status && git diff"
}

files() {
  local backup f
  backup=~/.local/state/okonomi/backup-$(date +%Y%m%d-%H%M%S)
  while IFS= read -r -d '' f; do
    f=${f#home/}
    cmp -s "home/$f" ~/"$f" && continue
    if [[ -e ~/$f ]]; then
      mkdir -p "$backup/$(dirname "$f")"
      cp -a ~/"$f" "$backup/$f"
      echo "Replaced ~/$f (old one in $backup)"
    fi
    mkdir -p ~/"$(dirname "$f")"
    cp -a "home/$f" ~/"$f"
  done < <(find home -type f -print0)
}

# Prebuilt AUR packages, set up as on https://aur.chaotic.cx/docs
chaotic() {
  local key=EF925EA60F33D0CB85C44AD13056513887B78AEB url=https://cdn-mirror.chaotic.cx/chaotic-aur
  grep -q '^\[chaotic-aur\]' /etc/pacman.conf && return
  sudo pacman-key --recv-key "$key" --keyserver keyserver.ubuntu.com
  sudo pacman-key --lsign-key "$key"
  sudo pacman -U --noconfirm --needed "$url/chaotic-keyring.pkg.tar.zst" "$url/chaotic-mirrorlist.pkg.tar.zst"
  # Last in the file, so Omarchy's and Arch's own packages win.
  printf '\n[chaotic-aur]\nInclude = /etc/pacman.d/chaotic-mirrorlist\n' | sudo tee -a /etc/pacman.conf >/dev/null
  # Omarchy blocks a plain pacman -Syu.
  omarchy-update-pacman -Syu --noconfirm
}

packages() {
  local add drop reply
  mapfile -t add < packages.txt
  mapfile -t drop < <(pacman -Qq | grep -xFf remove.txt)
  omarchy-pkg-add "${add[@]}"
  sudo systemctl enable --now warp-svc
  if ((${#drop[@]})); then
    echo "Omarchy apps I don't use: ${drop[*]}"
    read -rp "Remove them? [y/N] " reply
    if [[ $reply == [yY] ]]; then omarchy-pkg-drop "${drop[@]}"; fi
  fi
}

settings() {
  omarchy theme set solitude
  omarchy icons set papercraft
  omarchy font set "JetBrainsMono Nerd Font"
  omarchy display text size 14
  omarchy hyprland window transparency glassy
  omarchy bar background glassy
  omarchy dock background auto
  # --install keeps any setup in this terminal instead of opening another one.
  omarchy-default-browser --install brave-origin
  omarchy default editor nvim
}

case "${1:-}" in
  "")
    [[ $EUID -ne 0 ]] || { echo "Run as your normal user."; exit 1; }
    command -v omarchy >/dev/null || { echo "This needs Omarchy: https://omarchy.org"; exit 1; }
    chaotic
    packages
    files
    settings
    echo "Done. Log out and back in."
    ;;
  files) files ;;
  save) save ;;
  *) echo "usage: $0 [files|save]"; exit 1 ;;
esac
