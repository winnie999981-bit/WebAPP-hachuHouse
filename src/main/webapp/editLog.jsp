<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.geckolog.model.HealthLog" %>
<% HealthLog log = (HealthLog) request.getAttribute("log"); %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>記録の編集</title>
    <link rel="stylesheet" type="text/css" href="css/style.css?v=5.7">
</head>
<body>

    <div class="container container-narrow card">
        <h1>記録の編集</h1>

        <% if (log != null) { %>
        <form action="updateLog" method="post">
            <input type="hidden" name="id" value="<%= log.getId() %>">
            <input type="hidden" name="petId" value="<%= log.getPetId() %>">

            <div class="form-group">
                <label>日付:</label>
                <input type="date" name="logDate" required value="<%= log.getLogDate() %>">
            </div>

            <div class="form-group">
                <label>体重 (g):</label>
                <input type="number" name="weight" step="0.01" value="<%= log.getWeight() %>">
            </div>

            <div class="form-group">
                <label>食事内容:</label>
                <input type="text" name="foodLog" value="<%= log.getFoodLog() != null ? log.getFoodLog() : "" %>">
            </div>

            <div class="form-group">
                <label>排泄状況:</label>
                <select name="toiletLog">
                    <% String t = log.getToiletLog(); if(t == null) t = "なし"; %>
                    <option value="なし" <%= t.equals("なし") ? "selected" : "" %>>なし</option>
                    <option value="普通" <%= t.equals("普通") ? "selected" : "" %>>普通</option>
                    <option value="尿酸のみ" <%= t.equals("尿酸のみ") ? "selected" : "" %>>尿酸のみ</option>
                    <option value="下痢" <%= t.equals("下痢") ? "selected" : "" %>>下痢</option>
                    <option value="未消化" <%= t.equals("未消化") ? "selected" : "" %>>未消化</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>脱皮:</label>
                <select name="sheddingLog">
                    <% String s = log.getSheddingLog(); if(s == null) s = "なし"; %>
                    <option value="なし" <%= s.equals("なし") ? "selected" : "" %>>なし</option>
                    <option value="白濁" <%= s.equals("白濁") ? "selected" : "" %>>白濁</option>
                    <option value="あり (完全)" <%= s.equals("あり (完全)") ? "selected" : "" %>>あり - 完全</option>
                    <option value="あり (不全)" <%= s.equals("あり (不全)") ? "selected" : "" %>>あり - 不全</option>
                </select>
            </div>

            <div class="form-group">
                <label>備考:</label>
                <textarea name="notes" rows="4"><%= log.getNotes() != null ? log.getNotes() : "" %></textarea>
            </div>

            <div class="btn-group">
                <a href="logList?petId=<%= log.getPetId() %>" class="btn btn-secondary">キャンセル</a>
                <button type="submit" class="btn btn-warning">更新保存</button>
            </div>
        </form>
        <% } else { %>
            <div class="status-bad" style="text-align:center; padding:20px;">
                ⚠️ データが見つかりません。
            </div>
            <a href="petList" class="btn btn-secondary">Homeに戻る</a>
        <% } %>
    </div>

</body>
</html>