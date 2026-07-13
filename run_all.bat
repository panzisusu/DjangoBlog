@echo off
setlocal enabledelayedexpansion

echo ==========================================
echo       DjangoBlog One-Click Startup
echo ==========================================

REM 1. Load config
if exist "%~dp0config.bat" (
    call "%~dp0config.bat"
) else (
    echo [ERROR] config.bat not found.
    pause
    exit /b 1
)

REM 2. Git Setup
echo [1/4] Configuring Git locally...
git config user.name "!GIT_USER_NAME!"
git config user.email "!GIT_USER_EMAIL!"
echo Git set to: !GIT_USER_NAME! ^(!GIT_USER_EMAIL!^)

REM 3. Virtual Environment Setup
echo [2/4] Setting up Python virtual environment...
if not exist ".venv" (
    echo Creating virtual environment in .venv...
    python -m venv .venv
)
if exist ".venv\Scripts\python.exe" (
    echo Upgrading pip and installing requirements...
    .venv\Scripts\python.exe -m pip install --upgrade pip
    .venv\Scripts\python.exe -m pip install -r requirement.txt
    set "PYTHON_EXEC=.venv\Scripts\python.exe"
) else (
    echo [WARNING] Virtual environment not found or broken. Falling back to global Python.
    python -m pip install --upgrade pip
    python -m pip install -r requirement.txt
    set "PYTHON_EXEC=python"
)

REM 4. Download Database
echo [3/4] Checking database...
if not exist "db.sqlite3" (
    echo Downloading database from Google Drive...
    where curl.exe >nul 2>&1
    if !errorlevel! equ 0 (
        curl.exe -L "!DOWNLOAD_URL!" -o "db.sqlite3"
    ) else (
        powershell -Command "Invoke-WebRequest -Uri '!DOWNLOAD_URL!' -OutFile 'db.sqlite3'"
    )
) else (
    echo db.sqlite3 already exists. Skipping download.
)

REM 5. Start Server
echo [4/4] Starting Django development server...
echo Access the site at: http://127.0.0.1:8000/
!PYTHON_EXEC! manage.py runserver
