<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>新しい記録の追加</title>
    <link rel="stylesheet" type="text/css" href="css/style.css?v=5.7">
    <script>
        // 簡易バリデーション: 全て空欄の場合の送信を防ぐ
        function validateForm() {
            var weight = document.getElementsByName("weight")[0].value;
            var food = document.getElementsByName("foodLog")[0].value;
            var toilet = document.getElementsByName("toiletLog")[0].value; 
            var shedding = document.getElementsByName("sheddingLog")[0].value; 
            var notes = document.getElementsByName("notes")[0].value;

            if (weight === "" && food === "" && notes === "" && toilet === "なし" && shedding === "なし") {
                alert("日付以外の項目を少なくとも一つ入力してください。");
                return false;
            }
            return true;
        }
    </script>
</head>
<body>

    <div class="container container-narrow card">
        <h1>✏️ 新しい健康記録</h1>

        <form action="addLog" method="post" onsubmit="return validateForm()">
            <input type="hidden" name="petId" value="<%= request.getParameter("petId") %>">

            <div class="form-group">
                <label>日付:</label>
                <input type="date" name="logDate" required value="<%= new java.sql.Date(System.currentTimeMillis()) %>">
            </div>

            <div class="form-group">
                <label>体重 (g):</label>
                <input type="number" name="weight" step="0.01" placeholder="未計測の場合は空欄">
            </div>

            <div class="form-group">
                <label>食事内容:</label>
                <input type="text" name="foodLog" placeholder="例: コオロギ 2匹">
            </div>

            <div class="form-group">
                <label>排泄状況:</label>
                <select name="toiletLog">
                    <option value="なし">なし</option>
                    <option value="普通">普通</option>
                    <option value="尿酸のみ">尿酸のみ</option>
                    <option value="下痢">下痢</option>
                    <option value="未消化">未消化</option>
                </select>
            </div>

            <div class="form-group">
                <label>脱皮:</label>
                <select name="sheddingLog">
                    <option value="なし">なし</option>
                    <option value="白濁">白濁</option>
                    <option value="あり (完全)">あり - 完全</option>
                    <option value="あり (不全)">あり - 不全</option>
                </select>
            </div>

            <div class="form-group">
                <label>備考:</label>
                <textarea name="notes" rows="4" placeholder="その他、気になったこと..."></textarea>
            </div>

            <div class="btn-group">
                <a href="logList?petId=<%= request.getParameter("petId") %>" class="btn btn-secondary">キャンセル</a>
                <button type="submit" class="btn btn-success">保存</button>
            </div>
        </form>
    </div>

</body>
</html>