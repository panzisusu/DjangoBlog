# 001 - 張貼文章功能 完成記錄

> 此文件供下一個 AI Agent 任務參考，記錄本階段完成的工作內容。

---

## 完成時間
2026-07-21

## 完成功能
**張貼文章功能**：使用者登入後，可透過所見即所得（WYSIWYG）編輯器以 Markdown 格式撰寫並發表文章，首頁即時渲染 Markdown 內容。

---

## 修改的檔案清單

| 檔案 | 動作 | 說明 |
|------|------|------|
| `article/models.py` | 修改 | Post model 新增 `author` 欄位（ForeignKey → User） |
| `article/views.py` | 修改 | 新增 `create_post` view，加上 `@login_required` 保護 |
| `article/templatetags/__init__.py` | 新增 | templatetags 套件初始化 |
| `article/templatetags/markdown_extras.py` | 新增 | 自訂 Template Filter，`{{ content\|markdown }}` 渲染 Markdown |
| `DjangoBlog/urls.py` | 修改 | 新增 `/article/create/` 路由與 `/accounts/` 登入登出路由 |
| `DjangoBlog/settings.py` | 修改 | 新增 `LOGIN_REDIRECT_URL` 和 `LOGOUT_REDIRECT_URL` |
| `templates/article/create.html` | 新增 | 張貼文章頁面（EasyMDE 編輯器、深色主題） |
| `templates/registration/login.html` | 新增 | 登入頁面（Django 內建 Auth 使用） |
| `templates/index.html` | 修改 | 載入 markdown filter、渲染文章內容、加入發文按鈕 |
| `requirement.txt` | 修改 | 加入 `markdown==3.7` |

---

## 資料庫 Migration

- `article/migrations/0002_alter_post_options_post_author.py` — 已套用

---

## 安裝的套件

```
markdown==3.7
```

---

## 可使用的網址

| 網址 | 說明 |
|------|------|
| `/` | 首頁，文章列表（Markdown 渲染） |
| `/article/create/` | 張貼文章（需登入） |
| `/accounts/login/` | 登入頁面 |
| `/accounts/logout/` | 登出 |
| `/admin/` | Django 後台管理 |

---

## 目前專案狀態

- **資料庫**：SQLite（`db.sqlite3`）
- **已完成功能**：文章列表、張貼文章（WYSIWYG）、登入/登出驗證
- **未完成功能**：文章編輯/刪除、分類標籤、MySQL 整合、圖片上傳

---

## 下一階段建議

1. 建立**文章詳細頁面** (`/article/<slug>/`)
2. 新增**文章編輯與刪除**功能
3. 美化首頁（第一段任務：套用 `demo-index.html` 設計稿）
4. MySQL 資料庫整合

---

## 注意事項（給下一個 Agent）

- Django 版本為 **6.0**，語法與 4.x 相近
- 語系設定：`zh-hant`，時區：`Asia/Taipei`
- 虛擬環境路徑：`.venv/`，執行指令請用 `.venv\Scripts\python.exe`
- 模板路徑：`templates/`（已在 settings.py 設定 `BASE_DIR / 'templates'`）
- 現有 App：`article`（含 Post model）
