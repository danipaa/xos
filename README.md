# XOS

![XOS](system_files/usr/share/pixmaps/xos-logo-color.png)

XOS is a fast, intelligent desktop OS by Daxator. It is built on [Bazzite](https://bazzite.gg/) (Fedora Atomic + KDE Plasma + a full gaming stack), so it runs Steam games, Blender and GPU apps out of the box, and it can always roll back to yesterday's version if an update breaks something.

## What XOS 0.1 adds

- **XOS look:** dark glass theme, vibrant orange accent, slim top bar with the XOS launcher, floating dock that hides when a window touches it, genie-style minimize (Magic Lamp), and two XOS wallpapers (Vibrant and Classic).
- **Smart memory:** compressed RAM swap (zram) sized to your full RAM, tuned so idle apps are squeezed in memory instead of pushed to the SSD.
- **Ready for heavy work:** Steam, Proton and Game Mode from Bazzite. Blender installs automatically the first time XOS goes online.
- **Auto-build:** GitHub rebuilds XOS every day on top of the latest Bazzite, so updates arrive by themselves.

## Setup (one time)

1. **Create the repo:** on GitHub, make a new **public** repository named `xos` (no README, no template).
2. **Add the signing key:** in the repo, open Settings → Secrets and variables → Actions → New repository secret. Name it `SIGNING_SECRET`, paste the whole contents of `cosign.key`, and save. Then delete `cosign.key` from your computer's Downloads. Never upload that file.
3. **Upload the XOS files** (Claude pushes them for you). GitHub starts building straight away: watch the **Actions** tab for a green tick on "Build container image" (about 20–40 minutes).
4. **Check it's public:** on your GitHub profile open **Packages → xos → Package settings** and make sure visibility is **Public**. The installer downloads XOS from there.

## Install XOS (works today)

The ISO builder in this template is broken upstream for Bazzite-based images, so XOS installs in two steps: install stock Bazzite, then switch it to XOS. A proper XOS ISO comes later.

1. Download Bazzite from [bazzite.gg](https://bazzite.gg/) (Desktop, KDE). Pick the NVIDIA version only if the PC has an NVIDIA card.
2. Install it (in VirtualBox or on the PC), log in, open **Konsole** and run:
   ```
   sudo bootc switch ghcr.io/danipaa/xos:latest
   ```
   Wait until it finishes (10-20 minutes), then run `systemctl reboot`.
3. After the reboot: System Settings → Colors & Themes → Global Theme → **XOS** → tick **Use desktop layout from theme** → Apply. That switches on the top bar, dock and wallpaper for your user.

### VirtualBox settings

New VM, Type Linux, Version Fedora (64-bit), 8 GB+ RAM, 4 CPUs, 80 GB disk. Settings → System → tick **Enable EFI**. Settings → Display → video memory to the max. A VM has no real graphics card, so blur, animations and games run slower there.

### Real hardware

Write the Bazzite ISO to a USB stick with Fedora Media Writer or Rufus, install, then do step 2-3 above. **If the PC has an NVIDIA card**, first change the `FROM` line in `Containerfile` to `ghcr.io/ublue-os/bazzite-nvidia-open:stable` and let GitHub rebuild.

## Already on Bazzite or another Fedora Atomic system?

Same command as step 2:

```
sudo bootc switch ghcr.io/danipaa/xos:latest
systemctl reboot
```

## Where things live

| What | File |
| --- | --- |
| Base image | `Containerfile` |
| Build steps (name, theme, services) | `build_files/build.sh` |
| Desktop layout (top bar + dock) | `system_files/usr/share/plasma/look-and-feel/org.xos.desktop/` |
| Wallpapers | `system_files/usr/share/wallpapers/` |
| Logo | `system_files/usr/share/pixmaps/` |
| Memory tuning | `system_files/etc/systemd/zram-generator.conf`, `system_files/etc/sysctl.d/99-xos-memory.conf` |
| First-boot installs | `system_files/usr/libexec/xos-firstboot` |
| Installer settings | `disk_config/iso.toml` |

Built from the [Universal Blue image template](https://github.com/ublue-os/image-template).
