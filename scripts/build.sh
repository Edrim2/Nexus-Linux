
#!/usr/bin/env bash
set -Eeuo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_ROOT"

DEBIAN_SUITE="${DEBIAN_SUITE:-trixie}"
ARCHITECTURE="amd64"
DEBIAN_MIRROR="http://deb.debian.org/debian"

echo "=================================="
echo "       NEXUS LINUX BUILDER"
echo "=================================="

# Check root
if [[ "$EUID" -ne 0 ]]; then
    echo "ERROR: Run this script as root (sudo)."
    exit 1
fi

# Check live-build
if ! command -v lb >/dev/null 2>&1; then
    echo "ERROR: live-build is not installed."
    echo "Install with: sudo apt install live-build"
    exit 1
fi

# Check package list
if [[ ! -s config/package-lists/nexus-lite.list.chroot ]]; then
    echo "ERROR: Nexus Lite package list is missing."
    exit 1
fi

# Run checker first
echo "[0/5] Running project checker..."
if ! bash scripts/check.sh; then
    echo "ERROR: Project checker failed. Fix errors before building."
    exit 1
fi

echo "[1/5] Cleaning previous build..."
lb clean --purge 2>/dev/null || lb clean

echo "[2/5] Configuring Debian Trixie..."

lb config \
    --mode debian \
    --initsystem systemd \
    --distribution "$DEBIAN_SUITE" \
    --architectures "$ARCHITECTURE" \
    --binary-images iso-hybrid \
    --archive-areas "main contrib non-free non-free-firmware" \
    --mirror-bootstrap "$DEBIAN_MIRROR" \
    --mirror-chroot "$DEBIAN_MIRROR" \
    --mirror-binary "$DEBIAN_MIRROR" \
    --security false \
    --apt-recommends false \
    --linux-packages linux-image \
    --bootappend-live "boot=live components quiet splash loglevel=0 rd.udev.log_level=0 vt.global_cursor_default=0" \
    --debian-installer none \
    --iso-application "Nexus Linux" \
    --iso-publisher "Nexus Linux Project" \
    --iso-volume "Nexus Linux 0.1" \
    --memtest none \
    --win32-loader false

echo "[3/5] Building Nexus Linux..."
lb build

echo "[4/5] Verifying generated ISO..."

shopt -s nullglob
ISO_FILES=( ./*.iso )

if [[ ${#ISO_FILES[@]} -eq 0 ]]; then
    echo "ERROR: No ISO file was generated."
    exit 1
fi

for iso in "${ISO_FILES[@]}"; do
    if [[ ! -s "$iso" ]]; then
        echo "ERROR: ISO file is empty: $iso"
        exit 1
    fi
    echo "[OK] ISO generated: $iso"
    ls -lh "$iso"
    echo "SHA256: $(sha256sum "$iso" | cut -d' ' -f1)"
done

echo "[5/5] Generating checksums..."
sha256sum ./*.iso > SHA256SUMS
echo "Checksums saved to SHA256SUMS"

echo "=================================="
echo "       BUILD FINISHED"
echo "=================================="
echo "Nexus Linux ISO build completed successfully."
echo "Test with: bash scripts/test-qemu.sh"
