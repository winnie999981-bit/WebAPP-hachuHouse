<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.geckolog.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>アカウント設定</title>
    <link rel="stylesheet" type="text/css" href="css/style.css?v=5.7">
</head>
<body>

    <div class="container container-narrow">
        <h1>⚙️ アカウント設定</h1>
        
        <div class="card">
            <p>ログイン中のユーザー: <strong style="color:#008CBA;"><%= user.getUsername() %></strong></p>
        </div>

        <% if(request.getAttribute("msg") != null) { %>
            <div class="status-shed" style="padding:15px; margin-bottom:20px; text-align:center;">
                <%= request.getAttribute("msg") %>
            </div>
        <% } %>
        <% if(request.getAttribute("error") != null) { %>
            <div class="status-bad" style="padding:15px; margin-bottom:20px; text-align:center;">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <div class="card">
            <h3>🔒 パスワード変更</h3>
            <form action="settings" method="post">
                <input type="hidden" name="action" value="updatePass">
                <div class="form-group">
                    <label>新しいパスワード:</label>
                    <input type="password" name="newPassword" required>
                </div>
                <button type="submit" class="btn btn-primary">保存</button>
            </form>
        </div>

        <div class="card" style="border-left: 5px solid #ef5350;">
            <h3 style="color: #d32f2f;">⚠️ アカウント削除</h3>
            <p style="color: #666; font-size: 0.9em;">
                登録したペットや健康日誌のデータが全て完全に削除されます。<br>
                この操作は取り消せません。
            </p>
            <form action="settings" method="post" onsubmit="return confirm('本当にアカウントを削除しますか？\nデータを取り戻すこどができません。');">
                <input type="hidden" name="action" value="deleteAccount">
                <button type="submit" class="btn btn-danger">アカウントを削除する</button>
            </form>
        </div>

        <div style="text-align: center; margin-top: 30px;">
            <a href="petList" class="btn btn-secondary">ホームに戻る</a>
        </div>
    </div>

</body>
</html>