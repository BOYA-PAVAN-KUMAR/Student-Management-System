<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    // Admin protection
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Faculty | Student Management System</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

<style>
*{
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{
    margin:0;
    height:100vh;
    background:linear-gradient(135deg,#1e88e5,#5e35b1);
    display:flex;
    justify-content:center;
    align-items:center;
}

.card{
    background:#fff;
    width:380px;
    padding:30px;
    border-radius:16px;
    box-shadow:0 15px 35px rgba(0,0,0,0.25);
}

h2{
    text-align:center;
    margin-bottom:20px;
    color:#333;
}

label{
    font-size:14px;
    font-weight:500;
    color:#555;
}

input, select{
    width:100%;
    padding:12px;
    margin-top:6px;
    margin-bottom:16px;
    border-radius:8px;
    border:1px solid #ccc;
    font-size:14px;
}

input:focus, select:focus{
    outline:none;
    border-color:#1e88e5;
}

button{
    width:100%;
    padding:12px;
    background:#1e88e5;
    color:white;
    border:none;
    border-radius:10px;
    font-size:16px;
    cursor:pointer;
    transition:.3s;
}

button:hover{
    background:#1565c0;
}

.back{
    text-align:center;
    margin-top:15px;
}

.back a{
    color:#1e88e5;
    text-decoration:none;
    font-size:14px;
}
</style>
</head>

<body>

<div class="card">
    <h2>➕ Add Faculty</h2>

    <!-- ✅ FIXED ACTION -->
    <form action="<%=request.getContextPath()%>/AddFacultyServlet" method="post">

        <label>Faculty Name</label>
        <input type="text" name="name" placeholder="Enter faculty name" required>

        <label>Email</label>
        <input type="email" name="email" placeholder="Enter email" required>

        <label>Department</label>
        <select name="deptId" required>
            <option value="">-- Select Department --</option>
            <option value="201">CSE</option>
            <option value="202">IT</option>
            <option value="203">ECE</option>
            <option value="204">EEE</option>
            <option value="205">MECH</option>
            <option value="206">CIVIL</option>
            <option value="207">HAS</option>
            <option value="208">AI&ML</option>
            <option value="209">CSD</option>
        </select>

        <button type="submit">Add Faculty</button>
    </form>

    <div class="back">
        <a href="index.jsp">⬅️ Back to Dashboard</a>
    </div>
</div>

</body>
</html>
