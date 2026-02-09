#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OVERRIDES_CONFIG="$SCRIPT_DIR/hyprland-overrides.conf"
KEYBIND="bind = SUPER SHIFT, S, exec, [workspace 5] gamescope --backend sdl -W 2560 -H 1440 -r 60 --adaptive-sync --steam --force-grab-cursor -f -- steam -gamepadui"


# Add Keybind to hyprland overrite config
# Check if overrides config exists
if [ ! -f "$OVERRIDES_CONFIG" ]; then
    echo "Overrides config not found at $OVERRIDES_CONFIG"
    exit 1
fi

# Check if Keybind already exists in hyprland-overrides.conf
if grep -Fxq "$KEYBIND" "$OVERRIDES_CONFIG"; then
    echo "Keybind already exists in $OVERRIDES_CONFIG"
else
    echo "Adding keybind to $OVERRIDES_CONFIG"
    echo "" >> "$OVERRIDES_CONFIG"
    echo "$KEYBIND" >> "$OVERRIDES_CONFIG"
    echo "Keybind added successfully"
fi

# install steam
yay -S --noconfirm --needed steam

# Install Gamescope
yay -S --noconfirm --needed gamescope

echo "Steam setup complete!"

