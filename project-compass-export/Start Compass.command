#!/usr/bin/env bash
# =============================================================================
# Project Compass — Root Launcher (macOS)
# Drop this at the ROOT of the drive. Double-click in Finder to boot.
# =============================================================================

DRIVE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COMPASS="$DRIVE_ROOT/compass"
LAUNCHER="$COMPASS/00_BOOT_SYSTEM/start-mac.command"

if [[ ! -f "$LAUNCHER" ]]; then
    echo ""
    echo "[ERROR] Cannot find compass/ folder on this drive."
    echo "        Expected: $LAUNCHER"
    echo ""
    read -r -p "Press Enter to close..." _
    exit 1
fi

bash "$LAUNCHER"
