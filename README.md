🐾 PawLink｜寵物認養與管理平台

🚀 一、安裝與執行教學

1. 安裝開發環境

下載並安裝 XAMPP。

安裝完成後，開啟 XAMPP Control Panel，啟動：

* Apache
* MySQL

2. 下載專案

開啟終端機，輸入：

git clone https://github.com/Yucu0617/PawLink.git

或直接到 GitHub PawLink 專案 下載 ZIP 並解壓縮。

將 PawLink 專案資料夾放入 XAMPP 的：

C:\xampp\htdocs\

3. 建立資料庫

1. 開啟瀏覽器。
2. 前往 http://localhost/phpmyadmin。
3. 建立資料庫 pawlink（若 SQL 檔案已有建立資料庫的指令，可直接匯入）。
4. 選擇「匯入」功能。
5. 選取專案內提供的 .sql 資料庫檔案。
6. 執行匯入，完成資料表建立。

4. 設定資料庫連線

確認專案中的 db.php 資料庫連線設定：

$host = 'localhost';
$db   = 'pawlink';
$user = 'root';
$pass = '';

若本機 MySQL 使用不同帳號或密碼，請依照實際環境修改。

5. 執行網站

確認 Apache 與 MySQL 均已啟動，在瀏覽器輸入：

http://localhost/PawLink/

即可進入 PawLink 寵物認養與管理平台。

⸻

🎨 二、Canva 設計作品

本專案相關視覺設計與簡報成果：

🐾 PawLink｜寵物認養與管理平台

點擊此處查看 Canva 設計作品

⸻

<div align="center">

PawLink 🐾

Adopt, Don’t Shop. Give Every Pet a Loving Home.

</div>