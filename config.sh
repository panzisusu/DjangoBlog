#!/bin/sh
# =====================================================================
# Configuration Parameters for Database Download
# =====================================================================
# https://drive.google.com/file/d/1sk-yHro7AXxHcG8T_Rv_acZZoZoWucxl/view?usp=sharing
# Google Drive File ID for db.sqlite3
FILE_ID="1sk-yHro7AXxHcG8T_Rv_acZZoZoWucxl"

# Local path where the database will be saved
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
DB_PATH="$SCRIPT_DIR/db.sqlite3"

# Direct download link constructed from FILE_ID
DOWNLOAD_URL="https://drive.google.com/uc?export=download&id=$FILE_ID"

GIT_USER_NAME="panzisusu"
GIT_USER_EMAIL="panzisusu@gmail.com"
