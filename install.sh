#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="$HOME/.config/starship.toml"

usage() {
    echo "Usage: $0 [a|b|restore]"
    echo "  a       - Install Option A (Unhinged Celestial Instrument)"
    echo "  b       - Install Option B (Full Astrolabe)"
    echo "  restore - Restore original starship.toml from backup"
    exit 1
}

[[ $# -lt 1 ]] && usage

# Backup existing config if not already backed up
if [[ -f "$TARGET" && ! -f "$TARGET.vesper-backup" ]]; then
    cp "$TARGET" "$TARGET.vesper-backup"
    echo "Backed up existing config to $TARGET.vesper-backup"
fi

case "$1" in
    a) cp "$SCRIPT_DIR/option-a.toml" "$TARGET" && echo "Installed Option A (Unhinged Celestial Instrument)" ;;
    b) cp "$SCRIPT_DIR/option-b.toml" "$TARGET" && echo "Installed Option B (Full Astrolabe)" ;;
    restore)
        if [[ -f "$TARGET.vesper-backup" ]]; then
            cp "$TARGET.vesper-backup" "$TARGET"
            echo "Restored original config"
        else
            echo "No backup found at $TARGET.vesper-backup"
            exit 1
        fi
        ;;
    *) usage ;;
esac
