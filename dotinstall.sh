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


# Terminal & launcher
ln -sfv ${basedir}/wezterm/wezterm.lua    ~/.wezterm.lua
ln -sfv ${basedir}/starship/starship.toml ~/.config/starship.toml
rm -rf ~/.config/rofi && ln -sfv ${basedir}/rofi ~/.config/

# GTK theme, icons, cursor
mkdir -p ~/.config/gtk-3.0 ~/.config/gtk-4.0 ~/.config/xsettingsd ~/.icons/default ~/.local/share/themes ~/.local/share/icons
ln -sfv ${basedir}/gtk/gtk-3.0/gtk.css      ~/.config/gtk-3.0/gtk.css
ln -sfv ${basedir}/gtk/gtk-3.0/settings.ini ~/.config/gtk-3.0/settings.ini
ln -sfv ${basedir}/gtk/gtk-4.0/gtk.css      ~/.config/gtk-4.0/gtk.css
ln -sfv ${basedir}/gtk/gtk-4.0/settings.ini ~/.config/gtk-4.0/settings.ini
ln -sfv ${basedir}/gtk/gtkrc-2.0            ~/.gtkrc-2.0
ln -sfv ${basedir}/gtk/xsettingsd.conf      ~/.config/xsettingsd/xsettingsd.conf
ln -sfv ${basedir}/gtk/cursor-default.theme ~/.icons/default/index.theme
rm -rf ~/.local/share/themes/Meadow              && ln -sfv ${basedir}/themes/Meadow              ~/.local/share/themes/
rm -rf ~/.local/share/icons/candy-meadow         && ln -sfv ${basedir}/icons/candy-meadow         ~/.local/share/icons/
rm -rf ~/.local/share/icons/oreo-meadow-cursors  && ln -sfv ${basedir}/icons/oreo-meadow-cursors  ~/.local/share/icons/
