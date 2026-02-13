<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.geckolog.model.Pet" %>
<%
    Pet pet = (Pet) request.getAttribute("pet");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>基本情報の編集</title>
    <link rel="stylesheet" type="text/css" href="css/style.css?v=5.7">
</head>
<body>

    <div class="container container-narrow card">
        <h1 style="border-bottom-color: #FF9800;">基本情報の編集</h1>

        <% if (pet != null) { %>
            <form action="updatePet" method="post">
                <input type="hidden" name="id" value="<%= pet.getId() %>">

                <div class="form-group">
                    <label>お名前:</label>
                    <input type="text" name="name" value="<%= pet.getName() %>" required>
                </div>

                <div class="form-group">
                    <label>誕生日 / お迎え日:</label>
                    <input type="date" name="birthday" value="<%= (pet.getBirthday() != null) ? pet.getBirthday() : "" %>">
                </div>

                <div class="form-group">
                    <label>メモ:</label>
                    <textarea name="notes" rows="4"><%= (pet.getNotes() != null) ? pet.getNotes() : "" %></textarea>
                </div>

                <div class="btn-group">
                    <a href="petList" class="btn btn-secondary">キャンセル</a>
                </div>
            </form>
        <% } else { %>
            <p style="color:red; text-align:center;">エラー：データが見つかりません。</p>
            <div style="text-align:center;">
                <a href="petList" class="btn btn-secondary">戻る</a>
            </div>
        <% } %>
    </div>

</body>
</html>