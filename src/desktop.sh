#!/bin/bash

echo "installing desktop applications"
paru -Sy --needed --noconfirm - < ~/arch-setup/apps/desktop.list

# 	create symlinks for configuration files and directories
#   app icons, wallpapers, applications, autostart entries, and wasistlos config
echo "creating symlinks for configuration files and directories"

echo "Settings Default Applications"
mkdir -p ~/.config
mkdir -p ~/.config/handlr
ln -sfn ~/arch-setup/config/handlr.toml ~/.config/handlr/handlr.toml
ln -sfn ~/arch-setup/config/mimeapps.list ~/.config/mimeapps.list

echo "linking icons, wallpapers, applications, and bin directories"
mkdir -p ~/.local/share/icons
ln -sfn ~/arch-setup/icons/* ~/.local/share/icons/
# in case it's required to copy icons to system pixmaps
# sudo cp ~/arch-setup/icons/* /usr/share/pixmaps/
# custom desktop applications
mkdir -p ~/.local/share/applications/
ln -sfn ~/arch-setup/.local/applications/* ~/.local/share/applications/
# wallpapers
mkdir -p ~/.local/share/
ln -sfn ~/arch-setup/wallpapers ~/.local/share/backgrounds
sudo ln -sfn ~/arch-setup/wallpapers /usr/share/backgrounds
# custom bin scripts
mkdir -p ~/.local/bin/
sudo chmod +x ~/arch-setup/.local/bin/*
ln -sfn ~/arch-setup/.local/bin/* ~/.local/bin/
sudo ln -sfn ~/arch-setup/.local/applications/firefox.desktop /usr/share/applications/firefox.desktop

mkdir -p ~/.config/autostart
ln -sfn ~/arch-setup/.local/applications/notion.desktop ~/.config/autostart/
ln -sfn ~/arch-setup/.local/applications/discord.desktop ~/.config/autostart/

echo "setting up neovim configuration and installing copilot.vim"
mkdir -p ~/.config/nvim
ln -sfn ~/arch-setup/config/nvim/init.lua ~/.config/nvim/init.lua
git clone --depth=1 https://github.com/github/copilot.vim.git \
  ~/.config/nvim/pack/github/start/copilot.vim

echo "setting up VS Code configuration"
mkdir -p ~/.config/Code/User
ln -sfn ~/arch-setup/config/vs-code/settings.json ~/.config/Code/User/settings.json
ln -sfn ~/arch-setup/config/vs-code/keybindings.json ~/.config/Code/User/keybindings.json

mkdir -p ~/.config/whatsit
ln -sfn ~/arch-setup/config/whatsapp/whatsit.ini ~/.config/whatsit/whatsit.ini

echo "setting up Firefox configuration for multiple profiles"
mkdir -p ~/.mozilla/firefox/Main/
ln -sfn  ~/arch-setup/config/firefox/user.js ~/.mozilla/firefox/Main/user.js
ln -sfn  ~/arch-setup/config/firefox/chrome ~/.mozilla/firefox/Main/chrome
mkdir -p ~/.mozilla/firefox/Hobbies/
ln -sfn  ~/arch-setup/config/firefox/user.js ~/.mozilla/firefox/Hobbies/user.js
ln -sfn  ~/arch-setup/config/firefox/chrome ~/.mozilla/firefox/Hobbies/chrome

echo "setting up Audacious configuration"
mkdir -p ~/.config/audacious
ln -sfn ~/arch-setup/config/audacious/config ~/.config/audacious/config
ln -sfn ~/arch-setup/config/audacious/plugin-registry ~/.config/audacious/plugin-registry

echo "setting up Yazi desktop pet configuration"
ln -sfn ~/arch-setup/config/yazi/ ~/.config/yazi

echo "setting up GHOSTTY terminal emulator configuration"
mkdir -p ~/.config/ghostty
ln -sfn ~/arch-setup/config/ghostty/ghostty.conf ~/.config/ghostty/config

echo "linking fetchmail configuration to ~/.fetchmailrc"
chmod 600 ~/arch-setup/credentials/fetchmailrc
ln -sfn ~/arch-setup/credentials/fetchmailrc ~/.fetchmailrc
mkdir -p ~/.config/gmail-tray
ln -sfn ~/arch-setup/config/gmail-tray/gmail-tray-configs.json ~/.config/gmail-tray/

echo "setting up wl-kbptr configuration"
mkdir -p ~/.config/wl-kbptr
ln -sfn ~/arch-setup/config/wl-kbptr/config ~/.config/wl-kbptr/config


# light control service for automatic brightness adjustment
echo "setting up light control service for automatic brightness adjustment"
mkdir -p ~/.config/systemd/user
ln -sfn ~/arch-setup/.local/services/* ~/.config/systemd/user/

# Setting up rclone settings and synchronization service
echo "Setting up remote folders"
mkdir -p ~/.config/rclone
# verify if rclone configuration backup exists, if not, create an empty file to avoid errors
if [ ! -f ~/arch-setup/credentials/rclone.conf ]; then
    touch ~/arch-setup/credentials/rclone.conf
fi
ln -sfn ~/arch-setup/credentials/rclone.conf ~/.config/rclone/
bash ~/arch-setup/config/rclone/rclone_setup.sh
sudo ln -sfn ~/arch-setup/config/rclone/sync_remote_folders.sh /usr/local/bin/sync_remote_folders.sh
ln -sfn ~/arch-setup/config/rclone/remote_folders.list ~/.config/rclone/
# Preparing custom settings for Books
echo "setting up calibre configuration"
# if calibre configuration exists in ~/.config/calibre, remove it
if [ -d ~/.config/calibre ]; then
    rm -rf ~/.config/calibre
fi
# verify if calibre configuration backup exists in Books/calibre
if [ -d ~/Books/calibre ]; then
    ln -sfn ~/Books/calibre ~/.config/
fi

# 	copy fonts and update font cache
echo "copying fonts to /usr/local/share/fonts and updating font cache"
sudo mkdir -p /usr/local/share/fonts
sudo ln -sfn /usr/share/fontconfig/conf.avail/10-nerd-font-symbols.conf /etc/fonts/conf.d/
sudo cp ~/arch-setup/fonts/* /usr/local/share/fonts
sudo fc-cache -vf

# setting up qt5ct configuration
echo "setting up themes configuration"
gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"
gsettings set org.gnome.desktop.interface cursor-theme "Catppuccin-Mocha-Cursors"
gsettings set org.gnome.desktop.interface icon-theme "Catppuccin-Mocha-Standard-Default"
gsettings set org.gnome.desktop.interface gtk-theme "catppuccin-mocha-green-standard+default"

# to hide desktop entriees from the launcher
hide_list=(
  'assistant'
  'avahi-discover'
  'bssh'
  'bvnc'
  'calibre-ebook-edit'
  'calibre-ebook-viewer'
  'calibre-lrfviewer'
  'ccmake'
  'cmake'
  'cmake-gui'
  'designer'
  'kitty.desktop'
  'kitty-open.desktop'
  'linguist'
  'lstopo'
  'mpv'
  'nwg-look'
  'nm-connection-editor'
  'org.freedesktop.IBus.Setup'
  'org.neovim.nvim'
  'qdbusviewer'
  'qt5ct'
  'qv4l2'
  'qvidcap'
  'wiremix'
  'wl-kbptr'
  'xgps'
  'xgpsspeed'
  'yazi'
)
path="/usr/share/applications"
for app in "${hide_list[@]}"; do
  if [ -f "$path/$app.desktop" ]; then
    echo "Hiding $app from application launcher"
    # if NoDisplay is not present, add it
    if ! grep -q "NoDisplay=" "$path/$app.desktop"; then
      sudo sed -i '/\[Desktop Entry\]/a NoDisplay=true' "$path/$app.desktop"
    else
        sudo sed -i 's/NoDisplay=false/NoDisplay=true/g' "$path/$app.desktop"
    fi
  fi
done
