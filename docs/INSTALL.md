# Nexus Linux - Installation Guide

## Download

Download the latest ISO from [GitHub Releases](https://github.com/Edrim2/Nexus-Linux/releases).

## Create Bootable USB

### Windows (Rufus)
1. Download [Rufus](https://rufus.ie/)
2. Insert a USB drive (4 GB minimum)
3. Select the Nexus Linux ISO
4. Click "Start"
5. Wait for completion

### Linux (dd)
```bash
# Find your USB device
lsblk

# Write ISO (replace /dev/sdX with your USB device)
sudo dd if=nexus-linux.iso of=/dev/sdX bs=4M status=progress
sync
```

### macOS (dd)
```bash
# Find your USB device
diskutil list

# Unmount
diskutil unmountDisk /dev/diskN

# Write ISO
sudo dd if=nexus-linux.iso of=/dev/rdiskN bs=4m
sync
```

## Boot from USB

1. Insert the USB drive
2. Restart your computer
3. Enter BIOS/UEFI (usually F2, F12, Del, or Esc)
4. Set USB as first boot device
5. Save and exit

### Live Session

Nexus Linux boots into a live session first. You can:
- Test the system without installing
- Check hardware compatibility
- Run the installer when ready

## Install to Hard Drive

1. Open the Start menu and click **"Instalar Nexus Linux"**
2. Follow the Calamares installer:
   - Select language
   - Select keyboard layout
   - Choose partitioning (automatic or manual)
   - Create user account
   - Review and install
3. Wait for installation to complete
4. Reboot when prompted
5. Remove USB drive

## Post-Installation

After first boot:
- The first-boot setup runs automatically
- Desktop directories are created
- Theme and wallpaper are applied
- Welcome dialog appears

### Recommended Post-Install Steps

1. Update the system:
   ```bash
   sudo apt update && sudo apt upgrade
   ```

2. Install additional software:
   ```bash
   sudo apt install <package-name>
   ```
   Or use Synaptic (graphical package manager)

3. Configure Wi-Fi:
   - Click the network icon in the taskbar
   - Select your network
   - Enter password

4. Adjust display resolution:
   - Open "Configurações" from the Start menu
   - Select "lxrandr" or "arandr"

## Troubleshooting

### No display / black screen
- Try adding `nomodeset` to boot parameters
- Check graphics card compatibility

### No Wi-Fi
- Check if firmware is needed: `dmesg | grep firmware`
- Install firmware: `sudo apt install firmware-linux-nonfree`

### Installer fails
- Check disk space (minimum 8 GB)
- Try manual partitioning
- Check logs: `cat /var/log/calamares.log`

## Dual Boot

Nexus Linux can be installed alongside Windows or another Linux distribution. The installer will detect existing OSes and configure GRUB automatically.

### Tips for Dual Boot
- Disable Fast Startup in Windows before installing
- Back up important data before partitioning
- Allocate at least 20 GB for Nexus Linux

## Uninstalling

To remove Nexus Linux:
1. Boot from a live USB
2. Use a partition manager (GParted) to delete Nexus partitions
3. Restore bootloader (Windows: `bootrec /fixmbr`)
