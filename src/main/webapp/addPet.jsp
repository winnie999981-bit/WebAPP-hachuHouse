<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>新規ペット追加</title>
    <link rel="stylesheet" type="text/css" href="css/style.css?v=5.7">
</head>
<body>

    <div class="container container-narrow card">
        <h1>新しい家族を迎える</h1>
        
        <form action="AddPetServlet" method="post">
            <div class="form-group">
                <label>お名前:</label>
                <input type="text" name="name" required placeholder="例: レオパちゃん">
            </div>

            <div class="form-group">
                <label>誕生日 / お迎え日:</label>
                <input type="date" name="birthday">
            </div>

            <div class="form-group">
                <label>メモ:</label>
                <textarea name="notes" rows="4" placeholder="モルフや特徴など..."></textarea>
            </div>

            <div class="btn-group">
                <a href="petList" class="btn btn-secondary">キャンセル</a>
                <button type="submit" class="btn btn-success">保存</button>
            </div>
        </form>
    </div>

</body>
</html>