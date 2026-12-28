#!/bin/bash

read -p "Install Waydroid? (y/N): " VAR
if [[ "$VAR" == "y" || "$VAR" == "Y" ]]; then
    # echo "detecting GPU and installing appropriate drivers"
    # GPU_INFO=$(lspci | grep -E "VGA|3D|Display")
    # if echo "$GPU_INFO" | grep -qi "NVIDIA"; then
    #     echo "installing Waydroid with nvidia support"
    #     # https://aur.archlinux.org/packages/waydroid-a17-nvidia-bin
    #     paru -Suy --needed --noconfirm waydroid-a17-nvidia-bin
    # else
        paru -Suy  --needed --noconfirm waydroid
    # fi
    sudo waydroid init -f \
        -c https://waydroid-atv.github.io/ota/a17-qpr0/system \
        -v https://waydroid-atv.github.io/ota/a17-qpr0/vendor \
        -r lineage \
        -s VANILLA
    sudo waydroid upgrade
    # if echo "$GPU_INFO" | grep -qi "NVIDIA"; then
    #     sudo waydroid-nvidia-setup
    # fi
    # https://github.com/casualsnek/waydroid_script
    paru -S waydroid-script-git
    systemctl enable --now waydroid-container
    waydroid session start
    waydroid prop set persist.waydroid.multi_windows true
    waydroid prop set persist.waydroid.udev true
    waydroid prop set persist.waydroid.uevent true
    waydroid prop set persist.waydroid.fake_touch *
    # waydroid prop set persist.waydroid.nvidia_video_decode off
    # waydroid prop set persist.waydroid.nvidia_video_encode off
fi

read -p "Install Wine? (y/N): " VAR
if [[ "$VAR" == "y" || "$VAR" == "Y" ]]; then
    paru -Suy  --needed --noconfirm wine winetricks wine-gecko wine-mono
fi

read -p "Install Quickemu? (y/N): " VAR
if [[ "$VAR" == "y" || "$VAR" == "Y" ]]; then
    paru -Suy  --needed --noconfirm qemu-full spice spice-gtk
    git clone https://github.com/quickemu-project/quickemu.git
fi

read -p "Install Ventoy? (y/N): " VAR
if [[ "$VAR" == "y" || "$VAR" == "Y" ]]; then
    paru -Suy  --needed --noconfirm ventoy-bin qemu-full spice spice-gtk
fi

read -p "Install Darling? (y/N): " VAR
if [[ "$VAR" == "y" || "$VAR" == "Y" ]]; then
    paru -Suy  --needed --noconfirm darling-bin
fi

read -p "Install GNOME Boxes? (y/N): " VAR
if [[ "$VAR" == "y" || "$VAR" == "Y" ]]; then
    paru -Suy  --needed --noconfirm gnome-boxes-git
fi

read -p "Install VirtualBox? (y/N): " VAR
if [[ "$VAR" == "y" || "$VAR" == "Y" ]]; then
    paru -Suy  --needed --noconfirm virtualbox-bin
fi
