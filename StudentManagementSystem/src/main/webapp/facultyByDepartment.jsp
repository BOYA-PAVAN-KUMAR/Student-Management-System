<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
<title>Faculty List</title>
<style>
body{font-family:Poppins;background:#f4f6f9}
.container{max-width:800px;margin:40px auto;background:white;
padding:25px;border-radius:14px}
table{width:100%;border-collapse:collapse}
th,td{padding:12px}
th{background:#1e88e5;color:white}
</style>
</head>

<body>
<div class="container">

<a href="dashboard">⬅ Back</a>

<table>
<tr>
<th>ID</th><th>Name</th><th>Email</th><th>Department</th>
</tr>

<c:forEach items="${facultyList}" var="f">
<tr>
<td>${f.facultyId}</td>
<td>${f.name}</td>
<td>${f.email}</td>
<td>${f.deptName}</td>
</tr>
</c:forEach>

</table>
</div>
</body>
</html>
