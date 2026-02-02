# Dotfiles

Personal macOS configuration files for a tiling window manager setup with a minimal aesthetic.

## Overview

| Config | Description |
|--------|-------------|
| **Aerospace** | Tiling window manager with vim-style keybindings |
| **Sketchybar** | Custom menu bar with workspaces, system stats, and battery |
| **Tmux** | Terminal multiplexer with vim navigation |
| **Zsh** | Shell config with oh-my-posh prompt and plugins |
| **Neovim** | (submodule) Editor config at [nvim-pde](https://github.com/triettruong1/nvim-pde) |

## Installation

### Prerequisites

Install dependencies via Homebrew:

```bash
# Window management
brew install --cask nikitabobko/tap/aerospace

# Menu bar
brew tap FelixKratz/formulae
brew install sketchybar

# Terminal tools
brew install tmux
brew install oh-my-posh
brew install zsh-autosuggestions
brew install zsh-syntax-highlighting

# Fonts
brew install --cask font-jetbrains-mono-nerd-font

# Additional zsh setup
git clone https://github.com/marlonrichert/zsh-autocomplete.git ~/zsh-autocomplete
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ~/zsh-syntax-highlighting
```

### Clone and Install

```bash
git clone --recurse-submodules git@github.com:USERNAME/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

### Verify Symlinks

```bash
ls -la ~/.aerospace.toml ~/.tmux.conf ~/.zshrc ~/.config/sketchybar
```

## Keybindings

### Aerospace (Window Manager)

| Key | Action |
|-----|--------|
| `alt + h/j/k/l` | Focus left/down/up/right |
| `alt + shift + h/j/k/l` | Move window left/down/up/right |
| `alt + 1-9` | Switch to workspace 1-9 |
| `alt + a-z` | Switch to workspace A-Z |
| `alt + shift + 1-9` | Move window to workspace 1-9 |
| `alt + shift + f` | Toggle fullscreen |
| `alt + tab` | Switch to previous workspace |
| `alt + /` | Toggle horizontal/vertical tiles |
| `alt + ,` | Toggle accordion layout |
| `alt + shift + ;` | Enter service mode |

**Service Mode** (`alt + shift + ;`):
- `esc` - Reload config and exit
- `r` - Reset/flatten workspace layout
- `f` - Toggle floating

### Tmux

| Key | Action |
|-----|--------|
| `C-a` | Prefix (instead of C-b) |
| `prefix + \|` | Split vertical |
| `prefix + -` | Split horizontal |
| `prefix + h/j/k/l` | Resize pane |
| `prefix + r` | Reload config |
| `prefix + m` | Toggle pane zoom |
| `prefix + f` | tmux-sessionizer |

**Plugins**: vim-tmux-navigator, tmux-resurrect, tmux-continuum, minimal-tmux-status

## Sketchybar

Custom status bar showing:
- **Center**: Aerospace workspace indicators (dots that expand when active)
- **Right**: CPU, RAM, Bluetooth battery, Battery, Clock

Integrates with Aerospace to show workspace changes in real-time.

## File Structure

```
~/dotfiles/
├── README.md
├── install.sh
├── aerospace/
│   └── aerospace.toml     -> ~/.aerospace.toml
├── sketchybar/            -> ~/.config/sketchybar/
│   ├── sketchybarrc
│   ├── colors.sh
│   ├── plugins/
│   └── items/
├── tmux/
│   └── tmux.conf          -> ~/.tmux.conf
├── zsh/
│   └── zshrc              -> ~/.zshrc
└── nvim/                  -> ~/.config/nvim (submodule)
```

## Updating

```bash
cd ~/dotfiles
git pull --recurse-submodules
```

To update nvim submodule to latest:
```bash
cd ~/dotfiles/nvim
git pull origin main
cd ..
git add nvim
git commit -m "Update nvim submodule"
```

## Theme

Currently using a minimal dark theme with:
- **Font**: JetBrainsMono Nerd Font
- **Tmux**: Catppuccin Frappe with minimal-tmux-status
- **Prompt**: oh-my-posh custom theme

## License

MIT
