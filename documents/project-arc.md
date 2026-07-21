# DjangoBlog 專案架構分析

> 分析時間：2026-07-21
> 目的：理解專案結構，規劃 Linux 部署腳本轉換，不修改任何主程式碼。

---

## 專案根目錄結構

```
DjangoBlog/
├── .git/                   # Git 版本控制
├── .venv/                  # Python 虛擬環境（本機）
├── .vscode/                # VS Code 設定
├── DjangoBlog/             # Django 核心設定
│   ├── settings.py         # 專案設定（語系：zh-hant，時區：Asia/Taipei）
│   ├── urls.py             # URL 路由
│   ├── wsgi.py             # WSGI 入口
│   └── asgi.py             # ASGI 入口
├── article/                # 文章 App
│   ├── models.py           # Post model（title, slug, content, pub_date, author）
│   ├── views.py            # index / create_post views
│   ├── admin.py
│   ├── migrations/         # 資料庫 migration 紀錄
│   └── templatetags/       # 自訂 Template Filter（markdown_extras）
├── templates/              # HTML 模板
│   ├── base.html
│   ├── index.html          # 首頁（含 Markdown 渲染）
│   ├── article/
│   │   └── create.html     # 張貼文章頁面（EasyMDE 編輯器）
│   ├── components/
│   │   ├── header.html
│   │   └── footer.html
│   └── registration/
│       └── login.html      # 登入頁面
├── documents/              # AI Agent 協作文件
│   ├── 001-modules-plans.md
│   └── finish/
│       └── 001-modules-finished.md
├── db.sqlite3              # SQLite 資料庫（本機）
├── manage.py               # Django 管理指令入口
├── requirement.txt         # 套件清單（Django==6.0, markdown==3.7）
│
│── Windows 專用腳本（.bat）──────────────────────────
├── config.bat              # 設定變數（FILE_ID, DB_PATH, DOWNLOAD_URL, GIT_USER）
├── build_venv.bat          # 建立 Python 虛擬環境 + 安裝套件
├── download_db.bat         # 從 Google Drive 下載 db.sqlite3
├── run_all.bat             # 一鍵啟動（Git 設定 + venv + 下載DB + 啟動伺服器）
└── setup_git.bat           # Git 設定腳本
```

---

## 現有 Windows .bat 腳本分析

### config.bat

| 變數 | 值 | 說明 |
|------|-----|------|
| `FILE_ID` | `1sk-yHro7AXxHcG8T_Rv_acZZoZoWucxl` | Google Drive 檔案 ID |
| `DB_PATH` | `%~dp0db.sqlite3` | 資料庫本機路徑 |
| `DOWNLOAD_URL` | Google Drive 下載連結 | 由 FILE_ID 組合 |
| `GIT_USER_NAME` | `panzisusu` | Git 使用者名稱 |
| `GIT_USER_EMAIL` | `panzisusu@gmail.com` | Git 使用者信箱 |

**注意：**
- `%~dp0` 是 Windows 批次檔的「腳本所在目錄」語法
- Linux 等效語法為 `$(cd "$(dirname "$0")" && pwd)`

---

### build_venv.bat

**功能：** 建立 Python 虛擬環境並安裝套件

**Windows 特有語法：**
- `if %errorlevel% neq 0` → Linux 改為 `set -e` 或 `$?`
- `.venv\Scripts\python.exe` → Linux 改為 `.venv/bin/python3`
- `pause` → Linux 不需要

---

### download_db.bat

**功能：** 從 Google Drive 下載 db.sqlite3

**Windows 特有語法：**
- `call "%~dp0config.bat"` → Linux 改為 `. ./config.sh`
- `curl.exe` / `powershell Invoke-WebRequest` → Linux 改為 `curl` 或 `wget`
- `setlocal enabledelayedexpansion` / `!變數!` → Linux 不需要

---

### run_all.bat

**功能：** 一鍵啟動腳本（Git 設定 + venv + 下載DB + 啟動 Django）

**備注：** 此腳本老師的 Gist 中未提供 Linux 版本，本次**不在轉換範圍內**。

---

## 部署目標說明

| 項目 | 說明 |
|------|------|
| 目標環境 | Linux（Ubuntu / Debian 類）|
| Python 指令 | `python3` |
| venv 路徑 | `.venv/bin/python3` |
| 腳本格式 | `#!/bin/sh`（POSIX sh，相容性最佳）|
| 設定載入 | `. ./config.sh`（source 語法）|
| 下載工具 | 優先 `curl`，備用 `wget` |

---

## 注意事項

- `config.sh` 的 `DOWNLOAD_URL` / `GIT_USER_NAME` / `GIT_USER_EMAIL` 需保留使用者自訂值
- Linux 腳本需設定執行權限：`chmod +x *.sh`
- `db.sqlite3` 通常不加入 Git，部署時透過 `download_db.sh` 下載
