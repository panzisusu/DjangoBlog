#!/bin/sh
set -e

echo "=========================================="
echo "Setting up Python Virtual Environment..."
echo "=========================================="

# Check if Python3 is installed
if ! command -v python3 >/dev/null 2>&1; then
    echo "[ERROR] Python3 is not installed or not in PATH."
    echo "Please install Python3 and try again."
    exit 1
fi

python3 --version

# Create virtual environment
if [ ! -d ".venv" ]; then
    echo "Creating virtual environment in .venv..."
    python3 -m venv .venv
    echo "Virtual environment created successfully."
else
    echo ".venv already exists. Skipping creation."
fi

# Upgrade pip
echo "Upgrading pip..."
.venv/bin/python3 -m pip install --upgrade pip

# Install dependencies
if [ -f "requirement.txt" ]; then
    echo "Installing dependencies from requirement.txt..."
    .venv/bin/python3 -m pip install -r requirement.txt
else
    echo "[WARNING] requirement.txt not found. Skipping installation."
fi

echo "=========================================="
echo "Setup complete successfully!"
echo "=========================================="
