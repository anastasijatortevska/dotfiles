#!/bin/bash

basedir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Directories
rm -rf ~/.config/zathura && ln -sfv ${basedir}/zathura ~/.config/
rm -rf ~/.config/picom   && ln -sfv ${basedir}/picom   ~/.config/

# Files
# ln -sfv ${basedir}/zshrc     ~/.zshrc
ln -sfv ${basedir}/Xresources ~/.Xresources

# Tiling WM
rm -rf ~/.config/i3      && ln -sfv ${basedir}/i3      ~/.config/
rm -rf ~/.config/polybar && ln -sfv ${basedir}/polybar ~/.config/

