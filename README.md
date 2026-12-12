<p align="center">
  <img src="assets/wallpaper-preview.jpg" alt="Firewatch wallpaper" width="100%">
</p>

# dotfiles

My whole terminal setup in one repo: a **Sunset / Firewatch** kitty theme, matching Neovim colorscheme and statusline, Powerlevel10k prompt, JetBrainsMono Nerd Font, the wallpaper, git config, and a script that clones all my projects.

On a fresh machine it's one command:

```bash
git clone git@github.com:depuc8/dotfiles.git ~/dotfiles
cd ~/dotfiles && ./setup.sh
```

| Terminal | Neovim |
| --- | --- |
| ![terminal](assets/screenshot-terminal.jpg) | ![nvim](assets/screenshot-nvim.jpg) |

## What `./setup.sh` does

1. Installs packages: `git gh kitty neovim zsh ripgrep fd fzf gcc make curl ...` (supports `dnf`, `apt`, `pacman`; asks for your sudo password once)
2. Installs **JetBrainsMono Nerd Font** into `~/.local/share/fonts`
3. Installs **oh-my-zsh**, **powerlevel10k**, `zsh-autosuggestions`, `zsh-syntax-highlighting`
4. Symlinks every config into place (existing files are backed up to `~/.dotfiles-backup/<timestamp>/`)
5. Sets the wallpaper (GNOME) and dark mode
6. Swaps **Caps Lock and Escape** (GNOME `xkb-options` = `caps:swapescape`)
7. Opens Neovim headless once so its plugins install themselves
8. Sets up GitHub SSH if needed (generates a key and shows you the public key to paste), then clones all my repos into `~/Projects` via `scripts/clone_projects.sh`

Don't want the projects? `SKIP_PROJECTS=1 ./setup.sh`

### Making zsh the default shell

Changing the login shell needs your password, so it's separate:

```bash
./change-shell.sh
```

## Layout

```
dotfiles/
├── setup.sh              # does everything
├── change-shell.sh       # chsh to zsh (needs password)
├── assets/               # wallpaper + screenshots
├── config/
│   ├── kitty/            # kitty.conf (font, opacity) + dark-theme.auto.conf (palette)
│   └── nvim/             # init.lua + colors/kitty-firewatch.lua
├── home/                 # zshrc, p10k.zsh, gitconfig  (-> ~/.zshrc, ~/.p10k.zsh, ~/.gitconfig)
└── scripts/clone_projects.sh
```

Because configs are symlinks, editing `~/.config/kitty/kitty.conf` edits the file in this repo. Commit and push to sync.

## The theme

**Palette** (`config/kitty/dark-theme.auto.conf`)

| Role | Color |
| --- | --- |
| Text | `#ecc9a0` |
| Background | `#2a2320` (85% opacity + blur) |
| Cursor / selection / prompt arrow | `#f0a35e` |
| Red / Green / Yellow | `#e8604c` / `#a8b56b` / `#f2b86a` |
| Teal-blue / Rose / Sea-green | `#6f9fae` / `#d98a8a` / `#7fbfb0` |

**Font:** JetBrainsMono Nerd Font, size 11.5.

**Neovim**
- Transparent background so the wallpaper shows through
- Mode-colored statusline (cyan normal, green insert, orange visual)
- `nvim-autopairs` for auto-closing brackets and quotes
- `blink.cmp` completion, opened on demand with `Ctrl+Space` (`Ctrl+n`/`Ctrl+p` to move, `Ctrl+y` to accept)
- 4-space indentation
- Plugins are managed with Neovim's built-in `vim.pack`, so there's nothing extra to install

**Prompt:** Powerlevel10k, one line, amber directory, orange `❯`.

## Notes

- Built for Fedora + GNOME + kitty. The wallpaper step is GNOME-only; everything else works on any Linux.
- This repo is **private**: `home/gitconfig` contains my name and email. No SSH keys or tokens are stored here.
- To use someone else's name, edit `home/gitconfig` before running setup.
