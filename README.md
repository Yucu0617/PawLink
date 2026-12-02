# PawLink 寵物認養與管理平台

## 啟動
1. 安裝 XAMPP，啟動 Apache、MySQL。
2. 將專案資料夾放到 htdocs。
3. phpMyAdmin 匯入 sql/pawlink.sql。
4. db.php 預設 root 無密碼，若環境不同請修改連線設定。
5. 開啟 http://localhost/寵物認養平台專案/index.php

此為課程原型。頁面清單可讀取資料表；正式上線仍須補上安全登入、CRUD 表單、CSRF 防護、密碼雜湊驗證、輸入驗證與權限控管。
