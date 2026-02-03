<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Department</title>

<style>
body {
    background: linear-gradient(120deg,#667eea,#764ba2);
    font-family: Segoe UI;
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}
.card {
    background:#fff;
    padding:30px;
    width:420px;
    border-radius:12px;
    box-shadow:0 10px 30px rgba(0,0,0,0.2);
}
h2{text-align:center;}
label{font-weight:600;}
input,select{
    width:100%;
    padding:10px;
    margin-top:5px;
    margin-bottom:15px;
}
button{
    width:100%;
    padding:12px;
    background:#667eea;
    color:white;
    border:none;
    border-radius:8px;
}
</style>
</head>

<body>
<div class="card">
<h2>➕ Add Department</h2>

<c:if test="${not empty msg}">
    <p style="color:red;text-align:center">${msg}</p>
</c:if>

<form action="${pageContext.request.contextPath}/AddDepartmentServlet" method="post">

    <label>Department ID</label>
    <input type="number" name="deptId" required>

    <label>Department Name</label>
    <input type="text" name="deptName" required>

    <label>Department Head</label>
    <input type="number" name="hodId" required>
 

    <button type="submit">Save Department</button>
</form>
</div>
</body>
</html>
