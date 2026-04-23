<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>学生情報変更</title>
<style>
    body { margin: 20px; font-family: sans-serif; }
    .form-item { margin-bottom: 15px; }
    label { display: inline-block; width: 100px; font-weight: bold; }
    .display-value { display: inline-block; padding: 5px; }
    .btn { background-color: #007bff; color: white; border: none; padding: 8px 20px; border-radius: 4px; cursor: pointer; }
    .btn:hover { background-color: #0056b3; }
</style>
</head>
<body>

    <h2>学生情報変更</h2>

    <form action="StudentUpdateExecute.action" method="post">
        <div class="form-item">
            <label>入学年度</label>
            <span class="display-value">${student.entYear}</span>
            <input type="hidden" name="ent_year" value="${student.entYear}">
        </div>

        <div class="form-item">
            <label>学生番号</label>
           <span class="display-value">${student.studentNo}</span>
           <input type="hidden" name="no" value="${student.studentNo}">
        </div>

        <div class="form-item">
            <label>氏名</label>
            <input type="text" name="name" value="${student.studentName}" required>
        </div>

        <div class="form-item">
            <label>クラス</label>
            <select name="class_num">
                <c:forEach var="c" items="${class_list}">
                    <option value="${c}" <c:if test="${c == student.classNum}">selected</c:if>>${c}</option>
                </c:forEach>
            </select>
        </div>

        <div class="form-item">
            <label>在学中</label>
            <input type="checkbox" name="is_attend" <c:if test="${student.isAtten}">checked</c:if>>
        </div>

        <input type="submit" value="変更" class="btn">
    </form>

    <p><a href="StudentList.action">戻る</a></p>

</body>
</html>