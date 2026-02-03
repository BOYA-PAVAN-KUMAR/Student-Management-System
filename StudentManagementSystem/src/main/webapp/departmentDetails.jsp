<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>


<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Department Details</title>

<style>
body{
    font-family: 'Segoe UI', sans-serif;
    background:#f4f6f9;
}
.container{
    max-width:1100px;
    margin:auto;
    padding:30px;
}
.card{
    background:white;
    border-radius:14px;
    padding:25px;
    margin-bottom:25px;
    box-shadow:0 8px 20px rgba(0,0,0,.08);
}
.badge{
    background:#ff9800;
    color:white;
    padding:6px 14px;
    border-radius:20px;
    font-size:13px;
}

.fbadge{
	background:green;
    color:white;
    padding:4px 10px;
    border-radius:20px;
    font-size:13px;

}
table{
    width:100%;
    border-collapse:collapse;
}
th,td{
    padding:12px;
    border-bottom:1px solid #eee;
    text-align:center;
    
}
th{
    background:#f1f5ff;
    border-radius: 25px;
}
.assign-btn{
    background:#1e88e5;
    color:white;
    padding:10px 16px;
    border-radius:8px;
    text-decoration:none;
}
</style>
</head>

<body>

<div class="container">

<h2>🏢 ${department.dName} Department</h2>

<!-- HOD Card -->
<div class="card">
    <h3>👤 Head of Department</h3>

    <c:if test="${hod != null}">
        <p><b>Name:</b> ${hod.name} <span class="badge">HOD</span></p>
        <p><b>Email:</b> ${hod.email}</p>
    </c:if>

    <c:if test="${hod == null}">
        <p>No HOD assigned</p>
    </c:if>

    <!-- Admin-only -->
    <c:if test="${sessionScope.role == 'ADMIN'}">
        <a href="assignHod.jsp?deptId=${department.dId}" class="assign-btn">
            Assign / Change HOD
        </a>
    </c:if>
</div>

<!-- Faculty List -->
<div class="card">
<h3>👨‍🏫 Faculty Members</h3>

<table>
<tr>
    <th>Name</th>
    <th>Email</th>
    <th>Role</th>
</tr>

<c:forEach items="${facultyList}" var="f">
<tr>
    <td>${f.name}</td>
    <td>${f.email}</td>
    <td>
        <c:if test="${f.hod}">
            <span class="badge">HOD</span>
        </c:if>
        <c:if test="${!f.hod}">
            <span class="fbadge">Faculty</span>
        </c:if>
    </td>
</tr>
</c:forEach>

</table>
</div>

</div>
</body>
</html>
