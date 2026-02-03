<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>


<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard | Student Management System</title>


<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">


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
header{
    background:#1e88e5;
    color:white;
    padding:20px 30px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}
header a{
    color:white;
    text-decoration:none;
    background:#e53935;
    padding:8px 15px;
    border-radius:5px;
}

.container{
    padding:35px;
}

.section-title{
    margin:30px 0 15px;
    font-weight:600;
    color:#333;
}

.cards{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(240px,1fr));
    gap:25px;
}

.card{
    background:white;
    padding:30px;
    border-radius:14px;
    box-shadow:0 10px 25px rgba(0,0,0,0.08);
    cursor:pointer;
    transition:0.3s;
    position:relative;
    overflow:hidden;
}

.card:hover{
    transform:translateY(-6px);
}

.card i{
    font-size:40px;
    color:#1e88e5;
    margin-bottom:15px;
}

.card h3{
    margin-bottom:6px;
    font-weight:600;
}

.card p{
    font-size:14px;
    color:#666;
}

footer{
    margin:40px 0 15px;
    text-align:center;
    color:#888;
    font-size:13px;
}
</style>
</head>

<body>

<header>
    <h2>🎓 Student Management System</h2>
    <a href="LogoutServlet"><i class="fas fa-sign-out-alt"></i> Logout</a>
</header>

<div class="container">

    <!-- ================= STUDENT SECTION ================= -->
    <h3 class="section-title">📊 Student Dashboard</h3>
    <div class="cards">

        <div class="card" onclick="location.href='DashboardServlet'">
            <i class="fas fa-chart-line"></i>
            <h3>Dashboard</h3>
            <p>Overview of system</p>
        </div>

        <div class="card" onclick="location.href='ViewStudentsServlet'">
            <i class="fas fa-users"></i>
            <h3>View Students</h3>
            <p>Manage student records</p>
        </div>

        <div class="card" onclick="location.href='addStudent.jsp'">
            <i class="fas fa-user-plus"></i>
            <h3>Add Student</h3>
            <p>Create new student</p>
        </div>

        <div class="card" onclick="location.href='profile.jsp'">
            <i class="fas fa-user-circle"></i>
            <h3>Profile</h3>
            <p>Admin details</p>
        </div>

    </div>

    <!-- ================= DEPARTMENT & FACULTY SECTION ================= -->
    <h3 class="section-title">🏫 Department & Faculty</h3>
    <div class="cards">

        <div class="card" onclick="location.href='departmentDashboard.jsp'">
            <i class="fas fa-building-columns"></i>
            <h3>Department Dashboard</h3>
            <p>Overview of departments & faculty</p>
        </div>

        <div class="card" onclick="location.href='ViewDepartmentsServlet'">
            <i class="fas fa-list"></i>
            <h3>View Departments</h3>
            <p>Manage department records</p>
        </div>

        <div class="card" onclick="location.href='addDepartment.jsp'">
            <i class="fas fa-plus-square"></i>
            <h3>Add Department</h3>
            <p>Create new department</p>
        </div>

        <div class="card" onclick="location.href='addFaculty.jsp'">
            <i class="fas fa-chalkboard-teacher"></i>
            <h3>Add Faculty</h3>
            <p>Create & Manage faculty details</p>
        </div>

    </div>

</div>

<footer>
    © 2025 Student Management System | Java Full Stack
</footer>

</body>
</html>
