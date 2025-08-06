<?php
// 脆弱性のあるPHPアプリケーション（テスト用）
echo "<h1>Vulnerable Web Application</h1>";

// SQLインジェクション脆弱性
if (isset($_GET['id'])) {
    $id = $_GET['id'];
    echo "<p>User ID: " . $id . "</p>";
    // 実際のDBクエリはしないが、脆弱性パターンを示す
    echo "<p>Query: SELECT * FROM users WHERE id = " . $id . "</p>";
}

// XSS脆弱性
if (isset($_GET['name'])) {
    echo "<p>Hello " . $_GET['name'] . "!</p>";
}

// ファイルインクルード脆弱性
if (isset($_GET['page'])) {
    echo "<p>Including page: " . $_GET['page'] . "</p>";
}

// システム情報の露出
echo "<h2>System Information</h2>";
echo "<p>PHP Version: " . phpversion() . "</p>";
echo "<p>Server: " . $_SERVER['SERVER_SOFTWARE'] . "</p>";
echo "<p>OS: " . php_uname() . "</p>";

// 設定情報の表示
phpinfo();
?>