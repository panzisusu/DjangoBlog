#!/bin/sh
set -e

echo "=========================================="
echo "Downloading Database from Google Drive..."
echo "=========================================="

# Load parameters from config.sh
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
if [ -f "$SCRIPT_DIR/config.sh" ]; then
    . "$SCRIPT_DIR/config.sh"
else
    echo "[ERROR] config.sh not found."
    exit 1
fi

echo "Target: $DB_PATH"

# Download using curl or wget
if command -v curl >/dev/null 2>&1; then
    echo "Using curl to download..."
    curl -L "$DOWNLOAD_URL" -o "$DB_PATH"
elif command -v wget >/dev/null 2>&1; then
    echo "Using wget to download..."
    wget -O "$DB_PATH" "$DOWNLOAD_URL"
else
    echo "[ERROR] Neither curl nor wget is available. Please install one."
    exit 1
fi

if [ ! -f "$DB_PATH" ]; then
    echo ""
    echo "[ERROR] Database file was not created successfully."
    exit 1
fi

echo ""
echo "=========================================="
echo "Database downloaded successfully!"
echo "Saved as: $DB_PATH"
echo "=========================================="
