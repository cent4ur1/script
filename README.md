<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/49393b7b-bb82-43ea-b270-e902552cd769" />

# macOS dotfiles

AeroSpace + sketchybar + borders setup. Configs live in `macos/files/`.

## Install 

```shell
git clone https://github.com/cent4ur1/script.git; cd script/macos/; chmod +x install.sh; ./install.sh
```

Installs Homebrew, packages from `files/Brewfile`, oh-my-zsh, then restores `~/.aerospace.toml`, `~/.zshrc`, and `~/.config/*`. Existing files are backed up to `~/.dotfiles-backup-<timestamp>/`. It changes no macOS animation/dock/menubar defaults.
