#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

ERRORS=0

echo "=================================="
echo "       NEXUS LINUX CHECKER"
echo "=================================="

check_file() {
    if [[ -s "$1" ]]; then
        echo "[OK] $1"
    else
        echo "[ERROR] Missing or empty: $1"
        ((ERRORS+=1))
    fi
}

check_contains() {
    local file="$1"
    local expected="$2"

    if grep -Fq -- "$expected" "$file"; then
        echo "[OK] Configuration: $expected"
    else
        echo "[ERROR] Missing configuration in $file: $expected"
        ((ERRORS+=1))
    fi
}

check_exec() {
    if [[ -x "$1" ]]; then
        echo "[OK] Executable: $1"
    else
        echo "[ERROR] Not executable: $1 (icewm-session will not run it)"
        ((ERRORS+=1))
    fi
}

echo
echo "[1/8] Checking project files..."

check_file "README.md"
check_file "LICENSE"
check_file "docs/ARCHITECTURE.md"
check_file "scripts/build.sh"
check_file "scripts/check.sh"
check_file "config/package-lists/nexus-lite.list.chroot"

echo
echo "[2/8] Checking system configuration..."

check_file "config/includes.chroot/etc/hostname"
check_file "config/includes.chroot/etc/os-release"
check_file "config/includes.chroot/etc/issue"
check_file "config/includes.chroot/etc/motd"
check_file "config/includes.chroot/etc/apt/sources.list.d/debian.sources"
check_file "config/includes.chroot/etc/live/config.conf.d/10-user-setup.conf"
check_file "config/includes.chroot/etc/X11/icewm/preferences"
check_file "config/includes.chroot/etc/xdg/picom/picom.conf"
check_file "config/includes.chroot/etc/X11/icewm/startup"
check_file "config/includes.chroot/usr/share/backgrounds/nexus-wallpaper.svg"
check_file "config/includes.chroot/etc/calamares/settings.conf"
check_file "config/includes.chroot/etc/calamares/branding/nexus/branding.desc"
check_file "config/includes.chroot/etc/calamares/branding/nexus/show.qml"
check_file "config/includes.chroot/usr/share/themes/Nexus/gtk-3.0/gtk.css"
check_file "config/includes.chroot/usr/share/themes/Nexus/index.theme"
check_file "config/includes.chroot/etc/lightdm/lightdm-gtk-greeter.conf"
check_file "config/includes.chroot/etc/lightdm/lightdm.conf.d/50-nexus.conf"
# LightDM resolves the session as /usr/share/xsessions/<user-session>.desktop
# and the icewm package only ships icewm-session.desktop: "icewm" would log
# "Can't find session" and never start a desktop.
check_contains "config/includes.chroot/etc/lightdm/lightdm.conf.d/50-nexus.conf" "user-session=icewm-session"
check_contains "config/includes.chroot/etc/lightdm/lightdm.conf.d/50-nexus.conf" "greeter-session=lightdm-gtk-greeter"
check_file "config/includes.chroot/usr/local/bin/nexus-first-boot.sh"
check_file "config/includes.chroot/usr/share/plymouth/themes/nexus/nexus.plymouth"
check_file "config/includes.chroot/etc/pam.d/lightdm"
check_file "config/includes.chroot/usr/local/bin/nexus-pin"
check_file "config/includes.chroot/usr/local/bin/nexus-pin-verify"
check_file "config/includes.chroot/usr/local/bin/nexus-center"
check_file "config/includes.chroot/usr/local/bin/nexus-locale-setup"
check_file "config/includes.chroot/usr/share/applications/nexus-center.desktop"
check_file "config/includes.chroot/etc/sysctl.d/99-nexus-lowmem.conf"
check_file "config/includes.chroot/usr/local/bin/nexus-theme"
check_file "config/includes.chroot/usr/local/bin/nexus-wallpaper"
check_file "config/includes.chroot/usr/share/themes/Nexus-Dark/gtk-3.0/gtk.css"
check_file "config/includes.chroot/usr/share/themes/Nexus-Dark/index.theme"
check_file "config/includes.chroot/usr/share/backgrounds/nexus-wallpaper-dark.svg"
check_file "config/includes.chroot/usr/local/bin/nexus-update"
check_file "config/includes.chroot/usr/share/applications/nexus-update.desktop"
check_file "config/includes.chroot/usr/share/applications/nexus-install.desktop"
check_file "config/includes.chroot/etc/X11/icewm/menu"
check_file "config/hooks/normal/9996-configure-locale.hook.chroot"
check_file "config/includes.chroot/etc/default/grub"
check_file "docs/HARDWARE.md"
check_file "docs/INSTALL.md"
check_file "CONTRIBUTING.md"

echo
echo "[3/8] Validating Nexus identity..."

if [[ -f "config/includes.chroot/etc/hostname" ]]; then
    check_contains "config/includes.chroot/etc/hostname" "nexus"
fi

if [[ -f "config/includes.chroot/etc/os-release" ]]; then
    check_contains "config/includes.chroot/etc/os-release" 'NAME="Nexus Linux"'
    check_contains "config/includes.chroot/etc/os-release" 'ID=nexus'
fi

if [[ -f "config/includes.chroot/etc/live/config.conf.d/10-user-setup.conf" ]]; then
    check_contains "config/includes.chroot/etc/live/config.conf.d/10-user-setup.conf" 'LIVE_USERNAME="nexus"'
fi

if [[ -e "config/includes.chroot/etc/live/config/user-setup.conf" ]]; then
    echo "[ERROR] Obsolete user-setup.conf path still exists."
    ((ERRORS+=1))
else
    echo "[OK] No obsolete user setup file."
fi

echo
echo "[4/8] Checking shell script syntax..."

while IFS= read -r -d '' file; do
    if bash -n "$file"; then
        echo "[OK] Syntax: $file"
    else
        echo "[ERROR] Syntax: $file"
        ((ERRORS+=1))
    fi
done < <(find scripts config -type f \
    \( -name "*.sh" -o -name "*.chroot" -o -path "*/includes.chroot/usr/local/bin/*" \) \
    -print0)

echo
echo "[5/8] Checking executable bits..."

while IFS= read -r -d '' file; do
    if [[ -x "$file" ]]; then
        echo "[OK] Executable: $file"
    else
        echo "[ERROR] Not executable: $file (chmod +x it)"
        ((ERRORS+=1))
    fi
done < <(find config/includes.chroot/usr/local/bin scripts -type f -print0)

# icewm-session silently skips the startup script if it is not executable
check_exec "config/includes.chroot/etc/X11/icewm/startup"

echo
echo "[6/8] Checking desktop entries..."

while IFS= read -r -d '' file; do
    exec_line="$(grep -m1 '^Exec=' "$file" || true)"

    if [[ -z "$exec_line" ]]; then
        echo "[ERROR] No Exec= line in $file"
        ((ERRORS+=1))
        continue
    fi

    # A desktop entry Exec= is not a shell command: no redirections,
    # pipes or conditionals are allowed (gksudo x || sudo x, x 2>/dev/null, ...)
    if grep -Eq '^Exec=.*(2>|[|]{1,2}|&&|`|\$\()' "$file"; then
        echo "[ERROR] Invalid shell syntax in Exec= of $file: $exec_line"
        ((ERRORS+=1))
    else
        echo "[OK] Exec: $file"
    fi
done < <(find config -type f -name "*.desktop" -print0)

echo
echo "[7/8] Checking Calamares branding..."

BRANDING_DIR="config/includes.chroot/etc/calamares/branding/nexus"
BRANDING_DESC="$BRANDING_DIR/branding.desc"
SETTINGS_CONF="config/includes.chroot/etc/calamares/settings.conf"

if [[ -f "$BRANDING_DESC" ]]; then
    # Fatal: Calamares bails (exit 1) when componentName != directory name.
    component="$(sed -n 's/^[[:space:]]*componentName:[[:space:]]*//p' "$BRANDING_DESC" | head -1)"
    if [[ "$component" == "nexus" ]]; then
        echo "[OK] componentName matches its directory"
    else
        echo "[ERROR] componentName is '$component', directory is 'nexus' - Calamares exits at startup"
        ((ERRORS+=1))
    fi

    # Fatal: Calamares bails (exit 1) when the slideshow file is missing.
    slideshow="$(sed -n 's/^slideshow:[[:space:]]*//p' "$BRANDING_DESC" | head -1 | tr -d "\"'")"
    if [[ -z "$slideshow" ]]; then
        echo "[ERROR] No 'slideshow:' entry in $BRANDING_DESC"
        ((ERRORS+=1))
    elif [[ ! -f "$BRANDING_DIR/$slideshow" ]]; then
        echo "[ERROR] Slideshow '$slideshow' does not exist - Calamares exits at startup"
        ((ERRORS+=1))
    elif [[ "${slideshow##*.}" != "qml" ]]; then
        echo "[ERROR] Slideshow '$slideshow' is not a .qml file - Calamares exits at startup"
        ((ERRORS+=1))
    else
        echo "[OK] Slideshow: $slideshow"
    fi
fi

if [[ -f "$SETTINGS_CONF" ]]; then
    # The branding named in settings.conf must have a directory on disk.
    branding_name="$(sed -n 's/^branding:[[:space:]]*//p' "$SETTINGS_CONF" | head -1)"
    if [[ -n "$branding_name" && -d "config/includes.chroot/etc/calamares/branding/$branding_name" ]]; then
        echo "[OK] Branding component: $branding_name"
    else
        echo "[ERROR] settings.conf names branding '$branding_name' but the directory is missing"
        ((ERRORS+=1))
    fi

    # Every 'config: foo.conf' must be shipped by this repository or by
    # calamares-settings-debian, which installs them in /etc/calamares/modules/.
    DEBIAN_SHIPPED_CONF="bootloader.conf displaymanager.conf finished.conf fstab.conf luksopenswaphookcfg.conf machineid.conf mount.conf packages.conf unpackfs.conf users.conf welcome.conf"

    while IFS= read -r conf; do
        base="$(basename "$conf")"
        if [[ -f "config/includes.chroot/etc/calamares/modules/$base" ]]; then
            echo "[OK] Module config shipped here: $base"
        elif grep -qw -- "$base" <<< "$DEBIAN_SHIPPED_CONF"; then
            echo "[OK] Module config from calamares-settings-debian: $base"
        else
            echo "[ERROR] settings.conf asks for '$base' - no package in the image ships it"
            ((ERRORS+=1))
        fi
    done < <(sed -n 's/^[[:space:]]*config:[[:space:]]*//p' "$SETTINGS_CONF")
fi

echo
echo "[8/8] Validating package lists..."

validate_package_list() {
    local list="$1"
    local name
    name="$(basename "$list")"

    if awk '
        /^[[:space:]]*#/ || /^[[:space:]]*$/ { next }
        {
            entry=$0
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", entry)

            if (entry !~ /^[A-Za-z0-9][A-Za-z0-9+.-]*$/) {
                print "[ERROR] Invalid package entry in " FILENAME ": " $0
                bad=1
            } else {
                count++
            }
        }
        END {
            if (count == 0) {
                print "[ERROR] No valid packages in " FILENAME "."
                bad=1
            }
            exit bad
        }
    ' "$list"; then
        echo "[OK] Package list: $name"
    else
        ((ERRORS+=1))
    fi
}

LIST_COUNT=0
while IFS= read -r -d '' list; do
    validate_package_list "$list"
    ((LIST_COUNT+=1))
done < <(find config/package-lists -type f -name "*.list.chroot" -print0)

if [[ "$LIST_COUNT" -eq 0 ]]; then
    echo "[ERROR] No package lists found in config/package-lists/"
    ((ERRORS+=1))
fi

# --apt-recommends false drops hundreds of packages (Wi-Fi supplicant,
# filesystem tools, SVG support, ...). The re-add list is what keeps the
# desktop working, so the two settings must not drift apart.
RECOMMENDS_LIST="config/package-lists/nexus-recommends.list.chroot"
if grep -q -- '--apt-recommends false' scripts/build.sh; then
    if [[ -s "$RECOMMENDS_LIST" ]]; then
        echo "[OK] --apt-recommends false is paired with $(basename "$RECOMMENDS_LIST")"
    else
        echo "[ERROR] build.sh disables Recommends but $RECOMMENDS_LIST is missing/empty"
        ((ERRORS+=1))
    fi

    # The build-time apt.conf would otherwise ship in the ISO and silently
    # change apt behaviour for the installed system.
    APT_RECOMMENDS_CONF="config/includes.chroot/etc/apt/apt.conf.d/50-nexus-recommends"
    if [[ -s "$APT_RECOMMENDS_CONF" ]] && grep -q 'APT::Install-Recommends "true"' "$APT_RECOMMENDS_CONF"; then
        echo "[OK] Installed system keeps the Debian Recommends default"
    else
        echo "[ERROR] $APT_RECOMMENDS_CONF must restore APT::Install-Recommends \"true\""
        ((ERRORS+=1))
    fi
fi

echo
echo "=================================="

if [[ "$ERRORS" -eq 0 ]]; then
    echo "ALL CHECKS PASSED!"
    echo "Nexus Linux is ready for the next validation stage."
    exit 0
else
    echo "$ERRORS problem(s) found."
    exit 1
fi
