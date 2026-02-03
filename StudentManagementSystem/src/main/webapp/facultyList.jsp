<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>


<c:forEach items="${facultyList}" var="f">
<tr>
    <td>${f.facultyId}</td>
    <td>${f.name}</td>
    <td>${f.email}</td>
    <td>${f.deptName}</td>
    <td>
        <a href="EditFacultyServlet?id=${f.facultyId}">✏️</a>
        <a href="DeleteFacultyServlet?id=${f.facultyId}">🗑️</a>
    </td>
</tr>
</c:forEach>

</body>
</html>