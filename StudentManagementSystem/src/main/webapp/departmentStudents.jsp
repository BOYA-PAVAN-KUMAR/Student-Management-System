<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<title>${branch} Students | SMS</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{
    background:#f4f6f9;
}

/* Header */
header{
    background:#1e88e5;
    color:white;
    padding:18px 30px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

header a{
    color:white;
    text-decoration:none;
    background:#43a047;
    padding:8px 14px;
    border-radius:6px;
    font-size:14px;
}

/* Container */
.container{
    max-width:1100px;
    margin:35px auto;
    background:white;
    padding:30px;
    border-radius:16px;
    box-shadow:0 12px 30px rgba(0,0,0,.08);
}

/* Title */
.title{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:20px;
}

.title h2{
    color:#1e88e5;
}

/* Search */
.search-box{
    position:relative;
}
.search-box input{
    padding:10px 35px 10px 15px;
    border-radius:8px;
    border:1px solid #ccc;
}
.search-box i{
    position:absolute;
    right:12px;
    top:11px;
    color:#888;
}

/* Table */
table{
    width:100%;
    border-collapse:collapse;
    margin-top:20px;
    
}

th{
    background:#1e88e5;
    color:white;
    padding:14px;
    text-align:left;
}

td{
    padding:14px;
    border-bottom:1px solid #eee;
}

tr{
    transition:.25s;
}

tr:hover{
    background:#f1f7ff;
    transform:scale(1.01);
}

/* Empty */
.empty{
    text-align:center;
    padding:30px;
    color:#777;
}

/* Footer */
footer{
    text-align:center;
    margin-top:25px;
    font-size:13px;
    color:#888;
}
</style>

<script>
function searchTable() {
    let input = document.getElementById("searchInput").value.toLowerCase();
    let rows = document.querySelectorAll("tbody tr");

    rows.forEach(row => {
        row.style.display = row.innerText.toLowerCase().includes(input) ? "" : "none";
    });
}
</script>

</head>

<body>

<header>
    <h2>🎓 ${branch} Students</h2>
    <a href="DashboardServlet"><i class="fas fa-arrow-left"></i> Dashboard</a>
</header>

<div class="container">

    <div class="title">
        <h2>${branch} Department</h2>

        <div class="search-box">
            <input type="text" id="searchInput" onkeyup="searchTable()" placeholder="Search student...">
            <i class="fas fa-search"></i>
        </div>
    </div>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Student Name</th>
                <th>Age</th>
                <th>Email</th>
                <th>Branch</th>
            </tr>
        </thead>

        <tbody>
            <c:forEach items="${students}" var="s">
                <tr>
                    <td>${s.id}</td>
                    <td>${s.firstname} ${s.lastName}</td>
                    <td>${s.age}</td>
                    <td>${s.email}</td>
                    <td>${s.branch}</td>
                </tr>
            </c:forEach>

            <c:if test="${empty students}">
                <tr>
                    <td colspan="5" class="empty">
                        ❌ No students found for ${branch} department
                    </td>
                </tr>
            </c:if>
        </tbody>
    </table>

</div>

<footer>
    © 2025 Student Management System | Java Full Stack
</footer>

</body>
</html>
