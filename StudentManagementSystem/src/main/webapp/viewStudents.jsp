<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*, com.sms.models.Student" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Students | Student Management System</title>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>
* {
    box-sizing: border-box;
    font-family: 'Poppins', sans-serif;
}

body {
    margin: 0;
    background: linear-gradient(135deg, #667eea, #764ba2);
    min-height: 100vh;
}

/* HEADER */
.header {
    background: #fff;
    padding: 18px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
}

.header h2 {
    margin: 0;
    color: #333;
}

.header .actions a {
    padding: 10px 16px;
    margin-left: 10px;
    border-radius: 6px;
    text-decoration: none;
    font-weight: 500;
    font-size: 14px;
}

.btn-add {
    background: #4CAF50;
    color: white;
}

.btn-logout {
    background: #e53935;
    color: white;
}

/* CONTAINER */
.container {
    width: 95%;
    margin: 30px auto;
    background: #ffffff;
    border-radius: 14px;
    padding: 25px;
    box-shadow: 0 20px 40px rgba(0,0,0,0.2);
}

/* TABLE */
table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

thead {
    background: #5a67d8;
    color: white;
}

th, td {
    padding: 14px;
    text-align: center;
}

tbody tr {
    transition: 0.3s;
}

tbody tr:hover {
    background: #f4f6ff;
}

/* BUTTONS */
.btn {
    padding: 6px 12px;
    border-radius: 6px;
    font-size: 13px;
    text-decoration: none;
    color: white;
}

.btn-edit {
    background: #ff9800;
}

.btn-delete {
    background: #e53935;
}

/* NO DATA */
.no-data {
    padding: 20px;
    color: #777;
}

/* RESPONSIVE */
@media (max-width: 768px) {
    table, thead, tbody, th, td, tr {
        display: block;
    }

    thead {
        display: none;
    }

    tr {
        margin-bottom: 15px;
        background: #fff;
        border-radius: 10px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        padding: 10px;
    }

    td {
        text-align: right;
        padding-left: 50%;
        position: relative;
    }

    td::before {
        content: attr(data-label);
        position: absolute;
        left: 15px;
        font-weight: 600;
        text-align: left;
    }
}
</style>
</head>

<body>

<!-- HEADER -->
<div class="header">
    <h2>🎓 Student Management System</h2>
    <div class="actions">
        <a href="addStudent.jsp" class="btn-add">➕ Add Student</a>
        <a href="LogoutServlet" class="btn-logout">Logout</a>
    </div>
</div>

<!-- CONTENT -->
<div class="container">

<table>
    <thead>
        <tr>
            <th>ID</th>
            <th>First Name</th>
            <th>Last Name</th>
            <th>Age</th>
            <th>Email</th>
            <th>Branch</th>
            <th>Actions</th>
        </tr>
    </thead>

    <tbody>
    <%
        List<Student> students = (List<Student>) request.getAttribute("students");
        String success = request.getParameter("success");

        if (students == null || students.isEmpty()) {
    %>
        <tr>
            <td colspan="7" class="no-data">No Students Found</td>
        </tr>
    <%
        } else {
            for (Student s : students) {
    %>
        <tr>
            <td data-label="ID"><%= s.getId() %></td>
            <td data-label="First Name"><%= s.getFirstname() %></td>
            <td data-label="Last Name"><%= s.getLastName() %></td>
            <td data-label="Age"><%= s.getAge() %></td>
            <td data-label="Email"><%= s.getEmail() %></td>
            <td data-label="Branch"><%= s.getBranch() %></td>
            <td data-label="Actions">
                <a href="EditStudentServlet?id=<%= s.getId() %>" class="btn btn-edit">Edit</a>
                <a href="DeleteStudentServlet?id=<%= s.getId() %>"
                   class="btn btn-delete"
                   onclick="return confirm('Are you sure you want to delete this student?');">
                   Delete
                </a>
            </td>
        </tr>
    <%
            }
        }
    %>
    </tbody>
</table>

</div>

<!-- SWEETALERT -->
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<script>
<% if ("true".equals(success)) { %>
Swal.fire({
    icon: 'success',
    title: 'Success',
    text: 'Student details updated successfully',
    timer: 2000,
    showConfirmButton: false
});
<% } %>
</script>

</body>
</html>
