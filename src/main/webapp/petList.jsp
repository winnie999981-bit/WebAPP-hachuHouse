<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.geckolog.model.Pet" %>
<%@ page import="com.geckolog.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    List<Pet> petList = (List<Pet>) request.getAttribute("petList");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>はちゅハウス</title>
    <link rel="stylesheet" type="text/css" href="css/style.css?v=5.7">
</head>
<body>

    <div class="header-info card">
        <div class="user-info header-brand">
            <img src="images/logo.png" alt="Logo" class="logo-header">
            <div>
                <h1 style="border:none; margin:0; padding:0; font-size:1.5em;">はちゅハウス</h1>
                <span style="color: #666; font-weight: bold;">
                    👤 ようこそ, <%= (user != null) ? user.getUsername() : "ゲスト" %> さん
                </span>
            </div>
        </div>
        <div class="nav-links">
            <a href="settings.jsp" class="btn btn-secondary">設定</a>
            <a href="logout" class="btn btn-danger">ログアウト</a>
        </div>
    </div>
    
    <div class="container">
        <div class="card">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 15px;">
                <h2>うちの子リスト</h2>
                <a href="addPet.jsp" class="btn btn-success">新規追加</a>
            </div>
    
            <table>
                <thead>
                    <tr>
                        <th>名前</th>
                        <th>誕生日 / お迎え日</th>
                        <th>メモ</th>
                        <th style="width: 250px;">操作</th> 
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (petList != null && !petList.isEmpty()) {
                            for (Pet pet : petList) {
                    %>
                                <tr>
                                    <td style="font-weight: bold; color: #2c3e50;">
                                        <%= pet.getName() %>
                                    </td>
                                    <td><%= (pet.getBirthday() != null) ? pet.getBirthday() : "-" %></td>
                                    <td><%= (pet.getNotes() != null) ? pet.getNotes() : "" %></td>
                                    <td>
                                        <a href="logList?petId=<%= pet.getId() %>" class="btn btn-primary btn-sm">
                                            日誌
                                        </a>
                                        <a href="editPet?id=<%= pet.getId() %>" class="btn btn-warning btn-sm">
                                            編集
                                        </a> 
                                        <a href="deletePet?id=<%= pet.getId() %>" 
                                           class="btn btn-danger btn-sm"
                                           onclick="return confirm('本当に削除しますか？\nこの子のデータが全て消えます。');">
                                            削除
                                        </a>
                                    </td>
                                </tr>
                    <%
                            }
                        } else {
                    %>
                            <tr>
                                <td colspan="4" style="text-align: center; padding: 40px; color: #999;">
                                    まだ登録されていません。<br>右上の新規追加ボタンから追加してください。
                                </td>
                            </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>

</body>
</html>