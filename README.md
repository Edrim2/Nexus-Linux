# Nexus Linux

**Give old computers a new life.**

Nexus Linux is an open-source Linux distribution based on Debian. Its goal is to make everyday computing practical on both older and modern computers through a lightweight system, sensible defaults, and a clean desktop experience inspired by Windows.

> The project is under active development. ISOs are built by CI on every push, but the installer has not yet been validated on real hardware.

## Project Principles

- **Lightweight:** Keep memory, storage, and background resource usage low.
- **Balanced:** Remove unnecessary weight without sacrificing essential functionality.
- **Usable:** Provide a graphical desktop, networking, file management, and a web browser.
- **Open Source:** Keep the project transparent and community-driven.
- **Honest Performance:** Publish real hardware requirements and test results.
- **Windows-like:** Familiar desktop experience for users coming from Windows.

## Planned Editions

| Edition | Desktop | Target |
|---|---|---|
| Nexus Lite | IceWM (Windows-like) | Older computers and limited memory |
| Nexus Balanced | XFCE | Computers seeking a balance between performance and usability |

The initial development target is **Nexus Lite**.

## Base System

- Debian Stable (Trixie)
- Debian Live / live-build
- 64-bit x86 (amd64) initially
- IceWM desktop (Windows-like theme)
- Firefox ESR as the planned default browser
- Calamares installer

## Features

- **Windows-like desktop**: Taskbar at bottom, Start menu, familiar shortcuts
- **Essential apps**: Firefox, PCManFM, Mousepad, Galculator, Gpicview, Synaptic
- **Audio**: PulseAudio + pavucontrol
- **Networking**: NetworkManager with GUI
- **Package management**: Synaptic (GUI) + apt (terminal)
- **Screenshots**: scrot + gnome-screenshot
- **Archive management**: xarchiver + file-roller
- **Custom wallpaper and branding**

## Project Structure

```text
Nexus-Linux/
├── .github/
│   └── workflows/
├── config/
│   ├── hooks/
│   ├── includes.chroot/
│   │   ├── etc/
│   │   │   ├── X11/icewm/
│   │   │   ├── calamares/
│   │   │   └── ...
│   │   └── usr/share/
│   │       ├── backgrounds/
│   │       └── icons/
│   └── package-lists/
├── docs/
├── scripts/
├── .gitignore
├── CONTRIBUTING.md
├── LICENSE
└── README.md
```

## Development Status

Nexus Linux is currently in its foundation stage. The build pipeline and
automated validation are in place; the remaining work is testing the ISO and
the installer on real machines.

### Completed
- [x] Repository structure
- [x] Package list (Nexus Lite)
- [x] Build script (live-build)
- [x] Validation script (check.sh)
- [x] CI/CD (GitHub Actions, with an ISO size budget)
- [x] IceWM Windows-like theme
- [x] Wallpaper and branding
- [x] Calamares installer config (based on calamares-settings-debian)
- [x] Desktop post-install hook
- [x] ISO size reduction (apt Recommends disabled at build time, no
      build-time Flatpak downloads): 3211 MB -> 1888 MB as measured by CI.
      Wine alone accounts for 742 MB of rootfs and is kept deliberately;
      removing it would land near 1450 MB.

### In Progress
- [ ] First ISO build
- [ ] VM testing
- [ ] Hardware testing
- [ ] Calamares installer testing

### Known Issues
- `scripts/test-qemu.sh` has not been run against a CI-built ISO yet.
- Wi-Fi in a VM depends on passing a USB Wi-Fi adapter through; wired
  networking is the reliable path for automated tests.

### Planned
- [ ] Custom logo and icon set
- [ ] Package repository (apt)
- [ ] Automatic updates
- [ ] Documentation and wiki
- [ ] Community (Discord/forum)

## Building

### Prerequisites
- Debian-based system (or Docker)
- live-build, debootstrap, xorriso, squashfs-tools

### Build
```bash
sudo bash scripts/build.sh
```

### Validate
```bash
bash scripts/check.sh
```

## Contributing

Contributions, bug reports, documentation improvements, and hardware test reports are welcome.

## License

Nexus Linux is distributed under the GNU General Public License v3.0. See [LICENSE](LICENSE).
