#!/bin/bash
# XOS image build script. Runs once inside the image build (see Containerfile).

set -ouex pipefail

### 1. Copy XOS files (wallpapers, logo, desktop layout, memory tuning) into the image
cp -avf "/ctx/system_files"/. /

### 2. XOS name
# Shown in System Settings > About and the boot menu. The base ID stays "bazzite"
# so Bazzite's update and repair tools keep working.
sed -i 's/^PRETTY_NAME=.*/PRETTY_NAME="XOS 0.1 (Bazzite base)"/' /usr/lib/os-release
grep -q '^XOS_VERSION=' /usr/lib/os-release || echo 'XOS_VERSION="0.1"' >> /usr/lib/os-release

### 3. XOS look: dark theme, vibrant accent, XOS layout (top bar + floating dock)
kwriteconfig6 --file /etc/xdg/kdeglobals --group KDE --key LookAndFeelPackage org.xos.desktop
kwriteconfig6 --file /etc/xdg/kdeglobals --group General --key ColorScheme BreezeDark
kwriteconfig6 --file /etc/xdg/kdeglobals --group General --key AccentColor "255,155,84"
kwriteconfig6 --file /etc/xdg/kdeglobals --group General --key accentColorFromWallpaper false
# Smooth, glassy effects
kwriteconfig6 --file /etc/xdg/kwinrc --group Plugins --key blurEnabled true
kwriteconfig6 --file /etc/xdg/kwinrc --group Plugins --key magiclampEnabled true
kwriteconfig6 --file /etc/xdg/kwinrc --group Plugins --key squashEnabled false
kwriteconfig6 --file /etc/xdg/kwinrc --group Effect-blur --key BlurStrength 10
# Lock screen uses the XOS wallpaper too
kwriteconfig6 --file /etc/xdg/kscreenlockerrc --group Greeter --group Wallpaper --group org.kde.image --group General --key Image "file:///usr/share/wallpapers/XOS-Vibrant/"

### 4. Smart memory: everything compressed in RAM first, SSD swap last
# (zram size, swappiness and page settings live in system_files/etc)

### 5. First-boot app installs (Blender) - runs once when XOS is online
chmod +x /usr/libexec/xos-firstboot
systemctl enable xos-firstboot.service
