# Nexus Linux - Hardware Requirements and Testing

## Minimum Requirements (Nexus Lite)

| Component | Minimum | Recommended |
|---|---|---|
| CPU | 1 GHz (x86-64) | 2 GHz (x86-64) |
| RAM | 512 MB | 1 GB |
| Storage | 8 GB | 20 GB |
| Display | 800x600 | 1024x768 |
| Graphics | Any VESA-compatible | Any with 3D acceleration |

## Tested Hardware

### Development Test Target

| Component | Details |
|---|---|
| CPU | Intel Celeron 420 |
| RAM | 1 GB DDR2 |
| Storage | 40 GB HDD |
| Display | 1024x768 |

> This is a development test target, not a guaranteed minimum requirement.

## Compatibility Notes

- **UEFI**: Supported (with Secure Boot disabled initially)
- **Legacy BIOS**: Supported
- **Wi-Fi**: Most Intel/Realtek/Atheros adapters supported via firmware
- **Graphics**: Intel, AMD, and NVIDIA (nouveau) supported out of the box
- **Audio**: PulseAudio supports most HDA and USB audio devices

## Performance Targets

| Metric | Target |
|---|---|
| Boot time (to desktop) | < 30 seconds |
| Idle RAM usage | < 250 MB |
| Idle CPU usage | < 5% |
| Installation size | < 4 GB |

## How to Test

1. Download the ISO from [Releases](https://github.com/Edrim2/Nexus-Linux/releases)
2. Create a bootable USB with Rufus (Windows) or dd (Linux)
3. Boot from USB (live session)
4. Test all hardware (Wi-Fi, audio, display, keyboard, mouse)
5. Report results in [Issues](https://github.com/Edrim2/Nexus-Linux/issues)

## Reporting Hardware Issues

When reporting a hardware issue, include:
- CPU model
- RAM amount
- Storage type and size
- Graphics card
- Wi-Fi adapter model
- What works / what doesn't
- Output of `lspci`, `lsusb`, and `dmesg`
