# dotfiles

My personal configuration files.

These dotfiles are designed to be managed with [GNU
Stow](https://www.gnu.org/software/stow/), which uses symlinks to map the
configuration packages into your `$HOME` directory.

## Installation

Clone the repository to your home directory:

```bash
git clone https://github.com/victordargallo/dotfiles.git ~/dotfiles
cd ~/dotfiles
stow nvim
stow bin
```

Ensure scripts are executable:

```bash
chmod +x ~/.local/bin/scripts/*
```
