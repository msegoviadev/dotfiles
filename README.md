# Dotfiles

Personal dotfiles and configuration for macOS development.

## Setup

Clone this repository and create symlinks to the appropriate config directories.

### 1. Clone the repository

```bash
git clone <your-repo-url> ~/workspace/dotfiles
```

### 2. Create symlinks

**Claude**

```bash
ln -s ~/workspace/dotfiles/claude/CLAUDE.md ~/.claude/CLAUDE.md
ln -s ~/workspace/dotfiles/claude/RTK.md ~/.claude/RTK.md
ln -s ~/workspace/dotfiles/claude/hooks ~/.claude/hooks
ln -s ~/workspace/dotfiles/claude/settings.json ~/.claude/settings.json
```

**Ghostty**

```bash
ln -s ~/workspace/dotfiles/ghostty ~/.config/ghostty
```

**Neovim**

```bash
ln -s ~/workspace/dotfiles/nvim ~/.config/nvim
```

**OpenCode**

```bash
ln -s ~/workspace/dotfiles/opencode_v2 ~/.config/opencode
```

**RTK**

```bash
# macOS
ln -s ~/workspace/dotfiles/rtk/config.toml ~/Library/Application\ Support/rtk/config.toml

# Linux
ln -s ~/workspace/dotfiles/rtk/config.toml ~/.config/rtk/config.toml
```

**Omarchy system settings**

System files under `omarchy/system/` are copied into place, not symlinked. Each folder has its own `install.sh` and README.

```bash
sudo ~/workspace/dotfiles/omarchy/system/sleep-on-battery/install.sh
```
