# Nexus Linux

**Give old computers a new life.**

Nexus Linux is an open-source Linux distribution based on Debian. Its goal is to make everyday computing practical on both older and modern computers through a lightweight system, sensible defaults, and a clean desktop experience inspired by Windows.

> The project is under active development. No installable ISO is available yet.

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
- Calamares installer (planned)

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

Nexus Linux is currently in its foundation stage. We are preparing the repository structure, package selection, build configuration, and automated validation before producing the first ISO.

### Completed
- [x] Repository structure
- [x] Package list (Nexus Lite)
- [x] Build script (live-build)
- [x] Validation script (check.sh)
- [x] CI/CD (GitHub Actions)
- [x] IceWM Windows-like theme
- [x] Wallpaper and branding
- [x] Calamares installer config
- [x] Desktop post-install hook

### In Progress
- [ ] First ISO build
- [ ] VM testing
- [ ] Hardware testing

### Planned
- [ ] Custom logo and icon set
- [ ] Plymouth boot splash
- [ ] Calamares installer testing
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
