<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>学生情報変更完了</title>
<style>
    body { margin: 40px; font-family: sans-serif; text-align: center; }
    .message-box { border: 1px solid #ccc; padding: 30px; display: inline-block; border-radius: 8px; background-color: #f9f9f9; }
    h2 { color: #333; }
    .back-link { margin-top: 20px; display: block; text-decoration: none; color: #007bff; }
</style>
</head>
<body>

    <div class="message-box">
        <h2>変更が完了しました</h2>
        <p>学生情報の更新に成功しました。</p>
        
        <a href="StudentList.action" class="back-link">学生一覧へ戻る</a>
    </div>

</body>
</html>