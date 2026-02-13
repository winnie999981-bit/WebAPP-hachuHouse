<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>新規登録 - はちゅハウス</title>
    <link rel="stylesheet" type="text/css" href="css/style.css?v=2.10">
</head>
<body>
    <div class="login-container card">
        <h1>新規登録</h1>
        <p>ペットの健康管理を始めましょう</p>
        
        <% String error = (String) request.getAttribute("error"); %>
        <% if (error != null) { %>
            <div class="status-bad" style="margin-bottom: 15px; text-align: left;">
                <%= error %>
            </div>
        <% } %>

        <form action="register" method="post">
            <div class="form-group">
                <input type="text" name="username" placeholder="ユーザー名" required>
            </div>
            <div class="form-group">
                <input type="password" name="password" placeholder="パスワード" required>
            </div>
            <button type="submit" class="btn btn-primary" style="width: 100%;">アカウント作成</button>
        </form>

        <div style="margin-top: 20px; font-size: 14px;">
            すでにアカウントをお持ちですか？<br>
            <a href="login.jsp" style="font-weight: bold;">ログインはこちら</a>
        </div>
    </div>
</body>
</html>