#!/usr/bin/env bash
# One-shot setup: packages, fonts, shell framework, configs, wallpaper, projects.
# Usage: ./setup.sh            (everything)
#        SKIP_PROJECTS=1 ./setup.sh   (don't clone repos)
# Changing the default shell to zsh needs a password, so it lives in ./change-shell.sh
set -euo pipefail

DOTS="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}"
FONT_DIR="$HOME/.local/share/fonts/JetBrainsMonoNF"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

say()  { printf '\n\033[38;5;215m==>\033[0m \033[1m%s\033[0m\n' "$*"; }
warn() { printf '\033[38;5;203m!! %s\033[0m\n' "$*"; }

# Symlink $1 (in repo) to $2 (in $HOME), backing up whatever was there.
link() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then return; fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mkdir -p "$BACKUP"; mv "$dst" "$BACKUP/$(basename "$dst")"
    echo "   backed up $dst -> $BACKUP/"
  fi
  ln -s "$src" "$dst"
  echo "   linked $dst"
}

# ---------------------------------------------------------------- packages
say "Installing packages"
if command -v dnf >/dev/null; then
  sudo dnf install -y git gh kitty neovim zsh ripgrep fd-find fzf gcc make curl unzip xz tar fontconfig
elif command -v apt-get >/dev/null; then
  sudo apt-get update
  sudo apt-get install -y git gh kitty neovim zsh ripgrep fd-find fzf gcc make curl unzip xz-utils tar fontconfig
elif command -v pacman >/dev/null; then
  sudo pacman -S --needed --noconfirm git github-cli kitty neovim zsh ripgrep fd fzf gcc make curl unzip xz tar fontconfig
else
  warn "Unknown package manager - install git, kitty, neovim, zsh, ripgrep, fd, curl manually."
fi

# ---------------------------------------------------------------- fonts
say "Installing JetBrainsMono Nerd Font"
if fc-list | grep -qi "JetBrainsMono Nerd Font"; then
  echo "   already installed"
else
  tmp="$(mktemp -d)"
  curl -fsSL -o "$tmp/jb.tar.xz" https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz
  mkdir -p "$FONT_DIR"
  tar -xf "$tmp/jb.tar.xz" -C "$FONT_DIR"
  rm -rf "$tmp"
  fc-cache -f
fi

# ---------------------------------------------------------------- zsh stack
say "Installing oh-my-zsh, powerlevel10k and plugins"
export ZSH="$HOME/.oh-my-zsh"
if [ ! -d "$ZSH" ]; then
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c \
    "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi
clone_if_missing() { [ -d "$2" ] || git clone --depth=1 "$1" "$2"; }
clone_if_missing https://github.com/romkatv/powerlevel10k.git          "$ZSH/custom/themes/powerlevel10k"
clone_if_missing https://github.com/zsh-users/zsh-autosuggestions.git   "$ZSH/custom/plugins/zsh-autosuggestions"
clone_if_missing https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH/custom/plugins/zsh-syntax-highlighting"

# ---------------------------------------------------------------- configs
say "Linking configs"
link "$DOTS/home/zshrc"                   "$HOME/.zshrc"
link "$DOTS/home/p10k.zsh"                "$HOME/.p10k.zsh"
link "$DOTS/home/gitconfig"               "$HOME/.gitconfig"
link "$DOTS/config/kitty/kitty.conf"            "$CONFIG/kitty/kitty.conf"
link "$DOTS/config/kitty/dark-theme.auto.conf"  "$CONFIG/kitty/dark-theme.auto.conf"
link "$DOTS/config/nvim/init.lua"                   "$CONFIG/nvim/init.lua"
link "$DOTS/config/nvim/colors/kitty-firewatch.lua" "$CONFIG/nvim/colors/kitty-firewatch.lua"

# ---------------------------------------------------------------- wallpaper
say "Setting wallpaper"
cp "$DOTS/assets/wallpaper.png" "$CONFIG/background"
if command -v gsettings >/dev/null && [ -n "${DBUS_SESSION_BUS_ADDRESS:-}" ]; then
  gsettings set org.gnome.desktop.background picture-uri      "file://$CONFIG/background" || true
  gsettings set org.gnome.desktop.background picture-uri-dark "file://$CONFIG/background" || true
  gsettings set org.gnome.desktop.background picture-options  'zoom' || true
  gsettings set org.gnome.desktop.interface color-scheme      'prefer-dark' || true
else
  warn "No GNOME session detected - set $CONFIG/background as your wallpaper manually."
fi

# ---------------------------------------------------------------- keyboard
say "Swapping Caps Lock and Escape"
if command -v gsettings >/dev/null && [ -n "${DBUS_SESSION_BUS_ADDRESS:-}" ]; then
  cur="$(gsettings get org.gnome.desktop.input-sources xkb-options)"
  if [[ "$cur" == *caps:swapescape* ]]; then
    echo "   already set"
  elif [[ "$cur" == "@as []" || "$cur" == "[]" ]]; then
    gsettings set org.gnome.desktop.input-sources xkb-options "['caps:swapescape']"
  else
    gsettings set org.gnome.desktop.input-sources xkb-options "${cur%]}, 'caps:swapescape']"
  fi
else
  warn "No GNOME session - on other setups run: setxkbmap -option caps:swapescape"
fi

# ---------------------------------------------------------------- neovim plugins
say "Installing neovim plugins"
nvim --headless +'lua vim.wait(60000, function() return false end)' +qa >/dev/null 2>&1 || true

# ---------------------------------------------------------------- projects
if [ -z "${SKIP_PROJECTS:-}" ]; then
  say "Cloning projects"
  if ! ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new -T git@github.com 2>&1 | grep -q "successfully authenticated"; then
    warn "GitHub SSH isn't set up on this machine yet."
    [ -f "$HOME/.ssh/id_ed25519" ] || ssh-keygen -t ed25519 -N "" -f "$HOME/.ssh/id_ed25519" -C "$(git config user.email)"
    echo
    echo "Add this public key at https://github.com/settings/ssh/new :"
    echo; cat "$HOME/.ssh/id_ed25519.pub"; echo
    read -rp "Press Enter once it's added (or Ctrl+C to skip and run scripts/clone_projects.sh later)... "
  fi
  bash "$DOTS/scripts/clone_projects.sh"
fi

say "All done"
echo "Open a new kitty window to see everything."
echo "To make zsh your default shell, run: ./change-shell.sh   (asks for your password)"
