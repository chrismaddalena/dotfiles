# Dotfiles

Portable starter dotfiles for Debian VMs and macOS daily-driver systems.

## Layout

```text
~/.dotfiles/
├── install-debian.sh
├── install-macos.sh
├── zsh/
│   ├── zshrc
│   ├── aliases.zsh
│   ├── path.zsh
│   ├── linux.zsh
│   └── macos.zsh
├── starship/
│   └── starship.toml
├── ghostty/
│   ├── config.linux.ghostty
│   └── config.macos.ghostty
└── git/
    ├── gitconfig
    └── gitignore_global
```

The canonical shell configuration is `zsh/zshrc`. The repo-level `.zshrc` is only a compatibility shim.

## Install

Clone this repository to `~/.dotfiles`, then run the installer for the current OS.
The installers default to the directory they are run from, so another clone path also works.

### Debian

```sh
cd ~/.dotfiles
./install-debian.sh
```

The Debian installer links Ghostty to:

```text
~/.config/ghostty/config.ghostty
```

### macOS

```sh
cd ~/.dotfiles
./install-macos.sh
```

The macOS installer links Ghostty to:

```text
~/.config/ghostty/config
```

Ghostty config paths can vary by version and platform. Verify the expected macOS path before relying on the symlink.

## What The Installers Do

The installers create config directories, back up existing real files with a timestamp suffix, and then create symlinks:

```text
~/.zshrc                  -> ~/.dotfiles/zsh/zshrc
~/.gitconfig              -> ~/.dotfiles/git/gitconfig
~/.gitignore_global       -> ~/.dotfiles/git/gitignore_global
~/.config/starship.toml   -> ~/.dotfiles/starship/starship.toml
```

## Shell Notes

The Zsh setup includes:

- Oh My Zsh if it is installed at `~/.oh-my-zsh`
- Starship if `starship` is installed
- Go paths through `GOPATH=$HOME/go` and `$GOPATH/bin`
- nvm loading from `~/.nvm`, Apple Silicon Homebrew, or Intel Homebrew
- Debian/macOS command differences for `bat`, `fd`, and `open`
- `zsh-autosuggestions` and `zsh-syntax-highlighting` when installed via Debian packages or Homebrew, including a custom `brew --prefix`

Install external tools separately on each host, such as `zsh`, `oh-my-zsh`, `starship`, `ghostty`, `eza`, `bat`, `fd`, `go`, `node`, and `nvm`.

The Starship and Ghostty configs assume a Nerd Font is installed. The current Ghostty configs use `JetBrainsMono Nerd Font` and `Catppuccin Mocha`.

## Git Ignore

`git/gitconfig` sets `core.excludesfile` to `~/.gitignore_global`. The installers link `git/gitignore_global` to that path so common OS and editor files stay out of `git status`.

## Git Identity

Edit `git/gitconfig` and set:

```ini
[user]
	name = Your Name
	email = you@example.com
```
