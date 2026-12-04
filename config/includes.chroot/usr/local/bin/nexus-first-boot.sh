#!/bin/bash
# Nexus Linux - First boot setup script
set -e

FIRST_BOOT_FLAG="$HOME/.nexus-first-boot-done"
if [ -f "$FIRST_BOOT_FLAG" ]; then
    exit 0
fi

mkdir -p "$HOME/Desktop" "$HOME/Documents" "$HOME/Downloads" "$HOME/Pictures" "$HOME/Music" "$HOME/Videos"

if [ -f /usr/share/backgrounds/nexus-wallpaper.svg ]; then
    if command -v pcmanfm >/dev/null 2>&1; then
        pcmanfm --set-wallpaper=/usr/share/backgrounds/nexus-wallpaper.svg 2>/dev/null || true
    fi
fi

mkdir -p "$HOME/.config/gtk-3.0"
cat > "$HOME/.config/gtk-3.0/settings.ini" << 'EOF'
[Settings]
gtk-theme-name=Materia
gtk-icon-theme-name=Papirus
gtk-font-name=Sans 10
gtk-cursor-theme-name=Adwaita
gtk-cursor-theme-size=24
gtk-toolbar-style=GTK_TOOLBAR_BOTH
gtk-toolbar-icon-size=GTK_ICON_SIZE_LARGE_TOOLBAR
gtk-button-images=1
gtk-menu-images=1
gtk-enable-event-sounds=1
gtk-enable-input-feedback-sounds=0
gtk-xft-antialias=1
gtk-xft-hinting=1
gtk-xft-hintstyle=hintslight
gtk-xft-rgba=rgb
EOF

mkdir -p "$HOME/.icewm"
[ -f /etc/X11/icewm/preferences ] && cp /etc/X11/icewm/preferences "$HOME/.icewm/preferences"
[ -f /etc/X11/icewm/menu ] && cp /etc/X11/icewm/menu "$HOME/.icewm/menu"

if command -v zenity >/dev/null 2>&1; then
    zenity --info --title="Bem-vindo ao Nexus Linux" \
        --text="Obrigado por escolher o Nexus Linux!\n\nLeve por natureza. Livre por princípio.\n\nVisite: https://github.com/Edrim2/Nexus-Linux" \
        --width=400 2>/dev/null || true
fi

touch "$FIRST_BOOT_FLAG"
echo "Nexus Linux first-boot setup complete."
