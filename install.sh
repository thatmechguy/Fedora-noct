#!/usr/bin/env bash

set -euo pipefail

echo "Updating system..."
sudo dnf update -y

# Installing Repos
echo "Installing free and non-free repos...."
sudo dnf install https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm
sudo dnf install https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm
sudo sudo dnf install --nogpgcheck --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' terra-release
sudo copr enable lioheartp/Hyprland

# Installing packages
echo "Installing Packages...."

sudo dnf install nautilus kitty gnome-text-editor flatpak neovim vscodium noctalia-git noctalia-greeter libreoffice protontricks nwg-look papirus-icon-theme bibata-cursor-theme protonplus akmod-nvidia xorg-x11-drv-nvidia-cuda steam btop fastfetch chromium gnome-disk-utility vesktop goverlay vlc loupe papers

flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

flatpak install flathub io.github.kolunmi.Bazaar
flatpak install flathub org.blender.Blender
flatpak install flathub io.gitlab.librewolf-community
flatpak install flathub app.zen_browser.zen

echo "Removing old configuration..."

rm -rf \
    ~/.config/hypr \
    ~/.config/kitty \
    ~/.config/fastfetch \
    ~/.zshrc

echo "Creating symlinks..."

mkdir -p ~/.config

ln -s ~/Fedora-noct/hypr ~/.config
ln -s ~/Fedora-noct/kitty ~/.config
ln -s ~/Fedora-noct/fastfetch ~/.config
ln -s ~/Fedora-noct/.zshrc ~/

echo "Installation complete!"
