# 002 - Linux Bash 腳本轉換計畫

> 目的：將現有 Windows `.bat` 腳本轉換為 Linux `.sh` 腳本，供遠端部署使用。
> 本階段**不修改**主要 Django 程式碼。

---

## 轉換範圍

| 原始檔案（Windows） | 目標檔案（Linux） | 來源 |
|---------------------|-------------------|------|
| `config.bat` | `config.sh` | 老師 Gist + 保留使用者自訂值 |
| `build_venv.bat` | `build_venv.sh` | 老師 Gist 直接複製 |
| `download_db.bat` | `download_db.sh` | 老師 Gist 直接複製 |

> **不在範圍：** `run_all.bat`、`setup_git.bat`（老師未提供 Linux 版本）

---

## 關鍵語法對照表

| Windows (.bat) | Linux (.sh) | 說明 |
|----------------|-------------|------|
| `@echo off` | `#!/bin/sh` + `set -e` | Shell shebang + 遇錯即停 |
| `%~dp0` | `$(cd "$(dirname "$0")" && pwd)` | 腳本所在目錄 |
| `set "VAR=value"` | `VAR="value"` | 設定變數 |
| `%VAR%` | `$VAR` | 使用變數 |
| `!VAR!` | `$VAR` | 延遲展開變數 |
| `call config.bat` | `. ./config.sh` | 載入外部設定 |
| `.venv\Scripts\python.exe` | `.venv/bin/python3` | Python 路徑 |
| `if not exist ".venv"` | `if [ ! -d ".venv" ]` | 目錄存在判斷 |
| `if %errorlevel% neq 0` | `if [ $? -ne 0 ]` | 錯誤碼判斷 |
| `curl.exe` | `curl` | 下載工具 |
| `pause` | （移除）| Linux 不需要 |
| `REM 註解` | `# 註解` | 註解語法 |

---

## 實作步驟

### Step 1 - 建立 `config.sh`

**規則：**
- 以老師 Gist (`config.sh`) 為基礎
- **保留**使用者自訂的三行：
  ```bash
  DOWNLOAD_URL="https://drive.google.com/uc?export=download&id=$FILE_ID"
  GIT_USER_NAME="panzisusu"
  GIT_USER_EMAIL="panzisusu@gmail.com"
  ```

---

### Step 2 - 建立 `build_venv.sh`

**規則：**
- 直接採用老師 Gist (`build_venv.sh`) 的內容
- 不做額外修改

---

### Step 3 - 建立 `download_db.sh`

**規則：**
- 直接採用老師 Gist (`download_db.sh`) 的內容
- 不做額外修改

---

### Step 4 - 設定執行權限（驗證步驟）

在 Linux 環境下執行：
```bash
chmod +x config.sh build_venv.sh download_db.sh
```

---

## 驗收標準

- [ ] `config.sh` 包含正確的個人設定值
- [ ] `build_venv.sh` 可在 Linux 上建立 `.venv` 並安裝套件
- [ ] `download_db.sh` 可從 Google Drive 下載 `db.sqlite3`
- [ ] 所有腳本有執行權限（`chmod +x`）
- [ ] Windows `.bat` 檔案保留不刪除（本機仍需使用）
