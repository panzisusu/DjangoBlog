# 🚀 DjangoBlog

> 基於 Django 6.0 的輕量級個人部落格系統，支援 Markdown 格式文章寫作與發表。

[![GitHub license](https://img.shields.io/github/license/panzisusu/DjangoBlog)](https://github.com/panzisusu/DjangoBlog/blob/main/LICENSE) [![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg?style=flat-square)](http://makeapullrequest.com)

### 🤖 Antigravity Agent 自動生成

> **⚠️ 重要注意事項**：此 `README.md` 是由 **Antigravity IDE AI 代理**自主建構並維護的。其結構專門用來生成主要的 **GitHub README** 說明頁面，確保直接從程式碼庫元數據中呈現最新的依賴關係 and 安裝說明。

---

## 📝 目錄

- [ℹ️ 關於](#️-關於)
- [🏁 開始使用](#-開始使用)
- [📂 專案架構](#-專案架構)
- [💡 使用說明](#-使用說明)
- [🤝 貢獻指南](#-貢獻指南)

## ℹ️ 關於

**DjangoBlog** 是一個基於 Python 與 Django 6.0 開發的個人部落格系統。該專案結構清晰，具備以下核心功能：

- **文章系統**：支援 Markdown 語法，後台保存原始字串，前台渲染呈現。
- **身分驗證**：支援 Django 內建的登入與登出流程，非登入使用者無法發表文章。
- **便捷腳本**：隨附一鍵式環境建置與運行腳本，非常適合本地快速開發與部署體驗。

## 🏁 開始使用

根據專案技術堆疊掃描結果，此專案的主要配置如下：

### 前置條件

- **主要程式語言**：`Python`
- **相依套件**：`Django`, `markdown`

### 安裝步驟

```bash
pip install -r requirement.txt
```

### 快捷運行方式

如果您使用的是 **Windows 系統**，專案已貼心準備了便捷的指令稿：

- **一鍵安裝並運行**：雙擊或在終端機中執行 [run_all.bat](./run_all.bat)。此指令會自動：
  1. 建立 Python 虛擬環境 (`.venv`)
  2. 自動安裝 `requirement.txt` 中的所有套件
  3. 檢查或自動從雲端下載預置的 SQLite 資料庫檔 ([db.sqlite3](./db.sqlite3))
  4. 啟動 Django 開發伺服器，並開啟瀏覽器訪問 `http://127.0.0.1:8000/`
- **僅建立虛擬環境**：執行 [build_venv.bat](./build_venv.bat)。

若您使用的是 **Linux/macOS 系統**，可執行相應的 Shell 腳本：

```bash
chmod +x build_venv.sh run_all.sh
./run_all.sh
```

## 📂 專案架構

以下是本專案的主要目錄結構（前兩層）：

```text
DjangoBlog/
├── .antigravity/           # Antigravity IDE AI 代理配置與技能目錄
│   └── skills/             # 智慧型代理技能模組
├── DjangoBlog/             # 專案主設定與路由目錄
│   ├── settings.py         # Django 專案設定檔
│   └── urls.py             # 專案主路由設定
├── article/                # 部落格文章應用模組
│   ├── models.py           # 文章資料庫模型
│   └── views.py            # 文章相關檢視邏輯
├── templates/              # HTML 前端模板目錄
│   ├── base.html           # 基礎佈局模板
│   ├── index.html          # 部落格首頁模板
│   └── article/            # 文章發表頁面模板
├── documents/              # 專案說明與設計文件
├── manage.py               # Django 管理命令進入點
├── requirement.txt         # 專案相依套件清單 (Django, markdown)
├── db.sqlite3              # 本地預置資料庫 (SQLite)
├── build_venv.bat / .sh    # 本地虛擬環境建立腳本 (Windows / Linux)
└── run_all.bat             # 一鍵環境安裝、資料庫檢查及伺服器啟動腳本
```

## 💡 使用說明

1. **啟動伺服器**：執行 `python manage.py runserver` 或執行 `run_all.bat`。
2. **訪問網站**：開啟瀏覽器前往 `http://127.0.0.1:8000/`。
3. **撰寫文章**：前往 `http://127.0.0.1:8000/article/create/` 撰寫並發表文章（需要登入）。
4. **管理後台**：前往 `http://127.0.0.1:8000/admin/` 管理文章與用戶。

## 🤝 貢獻指南

歡迎所有形式的 Pull Request 與問題回報！請遵循專案既有的程式碼風格並確保在提交前通過本機檢查。

```bash
python manage.py check
```
