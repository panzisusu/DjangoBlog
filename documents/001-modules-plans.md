# 001 - 張貼文章功能計畫

## 專案背景

本專案為 Django 6.0 全端框架搭建的 Blog 系統，目前使用 SQLite 資料庫（未來計畫整合 MySQL），採用 ORM 操作資料庫。

---

## 功能需求

1. **所見即所得（WYSIWYG）編輯器** - 使用者在撰寫文章時，能即時預覽排版效果
2. **Markdown 格式儲存** - 文章內容以 Markdown 格式儲存於資料庫
3. **Markdown 渲染** - 前端顯示文章時，將 Markdown 轉換為 HTML 呈現
4. **登入驗證** - 只有已登入的使用者才能發表文章
5. **文章管理** - 支援新增、查看文章

---

## 技術選型

| 項目 | 技術 | 說明 |
|------|------|------|
| WYSIWYG 編輯器 | EasyMDE | 輕量 Markdown 編輯器，支援即時預覽，CDN 引入無需安裝 |
| Markdown 渲染（後端） | `markdown` | Python 套件，將 Markdown 轉成 HTML 在 Django template 中使用 |
| 登入驗證 | Django 內建 Auth | 使用 `@login_required` 裝飾器保護張貼頁面 |
| 資料庫 | SQLite（現有） | 新增欄位到既有 Post model |

---

## 需要安裝的套件

```
markdown==3.7
```

> 加入 `requirement.txt` 後，執行 `pip install -r requirement.txt` 安裝

---

## 現有專案結構分析

```
DjangoBlog/
├── DjangoBlog/         # Django 設定核心
│   ├── settings.py     # 專案設定（已設定 zh-hant、Asia/Taipei）
│   └── urls.py         # 目前只有 admin/ 和 index
├── article/            # 文章 App
│   ├── models.py       # Post model（title, slug, content, pub_date）
│   └── views.py        # 目前只有 index view
├── templates/          # HTML 模板
│   ├── base.html
│   ├── index.html
│   └── components/
│       ├── header.html
│       └── footer.html
└── requirement.txt     # 目前只有 Django==6.0
```

---

## 3. 實作步驟流程

### Step 1 - 更新 Post Model（新增作者欄位）

**檔案：** `article/models.py`

- 確認現有 `content` 欄位為 `TextField`（已符合 Markdown 儲存需求）
- 新增 `author` 欄位關聯 Django 內建 User
- 執行 `makemigrations` 與 `migrate`

---

### Step 2 - 安裝 Markdown 套件並建立 Template Filter

- 更新 `requirement.txt`，加入 `markdown==3.7`
- 建立 Django Template Filter 讓模板可以渲染 Markdown

**檔案（新增）：** `article/templatetags/__init__.py`
**檔案（新增）：** `article/templatetags/markdown_extras.py`

---

### Step 3 - 建立「新增文章」View

**檔案：** `article/views.py`

- 新增 `create_post` view
- 加上 `@login_required` 裝飾器（未登入自動跳轉登入頁）
- 接收 POST 表單資料（title、slug、content）
- 儲存至資料庫

---

### Step 4 - 建立「新增文章」Template

**檔案（新增）：** `templates/article/create.html`

- 引入 EasyMDE（CDN）作為所見即所得 Markdown 編輯器
- 表單包含：標題、Slug、內容（EasyMDE 接管的 textarea）
- CSRF Token 保護

---

### Step 5 - 更新 URL 路由

**檔案：** `DjangoBlog/urls.py`

- 新增 `/article/create/` → `create_post` view
- 新增 `/accounts/login/` 使用 Django 內建登入 view
- 新增 `/accounts/logout/` 登出功能

---

### Step 6 - 建立登入頁面 Template

**檔案（新增）：** `templates/registration/login.html`

- Django 內建 Auth 需要此路徑的模板
- 表單包含帳號、密碼欄位

---

### Step 7 - 更新首頁顯示 Markdown 渲染結果

**檔案：** `templates/index.html`

- 使用自訂 template filter 將 Markdown 渲染成 HTML
- 在文章列表加入「新增文章」入口按鈕（登入者才顯示）

---

## 4. 驗收標準

- [ ] 未登入時，進入 `/article/create/` 自動跳轉到登入頁
- [ ] 登入後，可以使用 EasyMDE 撰寫 Markdown 文章
- [ ] 儲存後，首頁正確渲染 Markdown 為 HTML
- [ ] 文章作者資訊正確記錄

---

## 5. 未來擴充（本階段不實作）

- 文章編輯 / 刪除功能
- 文章分類與標籤
- MySQL 資料庫整合
- 圖片上傳功能
