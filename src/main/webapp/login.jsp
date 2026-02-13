<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ログイン - はちゅハウス</title>
    <link rel="stylesheet" type="text/css" href="css/style.css?v=5.7">
</head>
<body>
    <div class="login-container card">
        <img src="images/logo.png" alt="Hachu House Logo" class="logo-login">
        <h1>はちゅハウス</h1>
        <p>爬虫類・両生類のための健康管理ツール</p>
        
        <% String error = (String) request.getAttribute("error"); %>
        <% if (error != null) { %>
            <div class="status-bad" style="margin-bottom: 15px; text-align: left;">
                <%= error %>
            </div>
        <% } %>

        <form action="login" method="post">
            <div class="form-group">
                <input type="text" name="username" placeholder="ユーザー名" required>
            </div>
            <div class="form-group">
                <input type="password" name="password" placeholder="パスワード" required>
            </div>
            <button type="submit" class="btn btn-success" style="width: 100%;">ログイン</button>
        </form>

        <div style="margin-top: 20px; font-size: 14px;">
            アカウントをお持ちでないですか？<br>
            <a href="register.jsp" style="font-weight: bold;">新規登録はこちら</a>
        </div>
    </div>
</body>
</html>