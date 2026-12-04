#!/bin/bash
# Nexus Linux - QEMU test script
# Tests the Nexus Linux ISO in QEMU
set -e

ISO_FILE="${1:-nexus-linux.iso}"
DISK_FILE="${2:-nexus-disk.qcow2}"
DISK_SIZE="${3:-8G}"

echo "=================================="
echo "   NEXUS LINUX QEMU TESTER"
echo "=================================="

# Check QEMU
if ! command -v qemu-system-x86_64 >/dev/null 2>&1; then
    echo "ERROR: qemu-system-x86_64 is not installed."
    echo "Install with: sudo apt install qemu-system-x86 qemu-utils"
    exit 1
fi

# Check ISO
if [ ! -f "$ISO_FILE" ]; then
    echo "ERROR: ISO file not found: $ISO_FILE"
    exit 1
fi

# Create disk if not exists
if [ ! -f "$DISK_FILE" ]; then
    echo "Creating virtual disk: $DISK_FILE ($DISK_SIZE)"
    qemu-img create -f qcow2 "$DISK_FILE" "$DISK_SIZE"
fi

echo "ISO: $ISO_FILE"
echo "Disk: $DISK_FILE"
echo "RAM: 1024 MB"
echo "CPU: 2 cores"
echo "Starting QEMU..."
echo "Press Ctrl+Alt+G to release mouse"
echo "Press Ctrl+Alt+2 for QEMU monitor"
echo "=================================="

qemu-system-x86_64 \
    -m 1024 \
    -smp 2 \
    -cdrom "$ISO_FILE" \
    -drive file="$DISK_FILE",format=qcow2 \
    -boot d \
    -vga std \
    -display gtk \
    -netdev user,id=net0 \
    -device e1000,netdev=net0 \
    -enable-kvm 2>/dev/null || \
qemu-system-x86_64 \
    -m 1024 \
    -smp 2 \
    -cdrom "$ISO_FILE" \
    -drive file="$DISK_FILE",format=qcow2 \
    -boot d \
    -vga std \
    -display gtk \
    -netdev user,id=net0 \
    -device e1000,netdev=net0

echo "QEMU exited."
