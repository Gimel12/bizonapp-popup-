#!/bin/bash

# Bizon App Popup - Setup Script
# This script installs the persistent pop-up notification system-wide.

# --- Configuration ---
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &> /dev/null && pwd)/src"

# Destination paths
SCRIPT_DEST="/usr/local/bin/bizon-popup"
ICON_DEST="/usr/share/icons/bizon_download_icon.png"
AUTOSTART_DEST="/etc/xdg/autostart/bizon-popup-autostart.desktop"

# --- Pre-flight Checks ---
# Check for root privileges
if [ "$(id -u)" -ne 0 ]; then
  echo "This script must be run as root. Please use sudo." >&2
  exit 1
fi

echo "--- Starting Bizon Pop-up Setup ---"

# --- 1. Install Dependencies ---
echo "[1/4] Installing dependencies (zenity, xdotool)..."
apt-get update > /dev/null
apt-get install -y zenity xdotool
if [ $? -ne 0 ]; then
    echo "Error: Failed to install dependencies." >&2
    exit 1
fi
echo "Dependencies installed successfully."

# --- 2. Copy Files ---
echo "[2/4] Copying script file..."
cp "$SRC_DIR/bizon-popup.sh" "$SCRIPT_DEST"

echo "[3/4] Copying icon file..."
cp "$SRC_DIR/bizon_download_icon.png" "$ICON_DEST"

echo "[4/4] Copying autostart file..."
cp "$SRC_DIR/bizon-popup-autostart.desktop" "$AUTOSTART_DEST"

# --- 3. Set Permissions ---
chmod +x "$SCRIPT_DEST"

# --- Completion ---
echo "
--- Setup Complete! ---"
echo "The Bizon pop-up notification has been installed successfully."
echo "It will appear automatically for all users upon their next login."
