
# 🐾 PawLink｜寵物認養與管理平台

## 🚀 一、安裝與執行教學

### 1. 安裝開發環境

首先下載並安裝 [XAMPP](https://www.apachefriends.org/)。

安裝完成後，開啟 XAMPP Control Panel，啟動以下服務：

- Apache
- MySQL

### 2. 下載專案

使用 Git Clone 下載專案：

```bash
git clone https://github.com/Yucu0617/PawLink.git
```

或直接前往 [GitHub PawLink 專案](https://github.com/Yucu0617/PawLink)，點選 **Code → Download ZIP** 下載並解壓縮。

將 PawLink 專案資料夾放入 XAMPP 的 `htdocs` 目錄：

```text
C:\xampp\htdocs\PawLink
```

### 3. 建立資料庫

1. 開啟瀏覽器。
2. 前往 `http://localhost/phpmyadmin`。
3. 建立名稱為 `pawlink` 的資料庫。
4. 點選上方的「匯入（Import）」。
5. 選擇專案內的 SQL 資料庫檔案。
6. 點選「匯入」或「執行」，完成資料表建立。

### 4. 設定資料庫連線

確認專案中的 `db.php` 資料庫連線設定：

```php
$host = 'localhost';
$db   = 'pawlink';
$user = 'root';
$pass = '';
```

若本機 MySQL 使用不同的帳號或密碼，請依照實際環境修改。

### 5. 執行網站

確認 XAMPP 中的 Apache 與 MySQL 都已啟動。

開啟瀏覽器並輸入：

```text
http://localhost/PawLink/
```

即可進入 PawLink 寵物認養與管理平台。

---

## 🎨 二、Canva 設計作品

本專案的相關視覺設計與簡報成果，請透過以下連結查看：

### 🐾 PawLink｜寵物認養與管理平台

[✨ 點擊查看 Canva 設計作品](https://canva.link/1f717pv3hrstlmq)

---

<div align="center">

**PawLink 🐾**

</div>
