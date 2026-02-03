<%@ page import="com.sms.models.Admin" %>
<%
    Admin admin = (Admin) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile | Student Management System</title>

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
    background:linear-gradient(135deg,#1e88e5,#42a5f5);
    min-height:100vh;
    display:flex;
    align-items:center;
    justify-content:center;
}

.card{
    width:420px;
    background:#fff;
    padding:30px;
    border-radius:16px;
    box-shadow:0 15px 40px rgba(0,0,0,0.2);
    animation:slideUp .6s ease;
}

@keyframes slideUp{
    from{transform:translateY(30px);opacity:0;}
    to{transform:translateY(0);opacity:1;}
}

.card h2{
    text-align:center;
    margin-bottom:20px;
    color:#1e88e5;
}

.input-group{
    margin-bottom:18px;
}

.input-group label{
    font-size:14px;
    color:#555;
}

.input-group input{
    width:100%;
    padding:12px;
    margin-top:6px;
    border-radius:8px;
    border:1px solid #ccc;
    transition:.3s;
}

.input-group input:focus{
    border-color:#1e88e5;
    outline:none;
    box-shadow:0 0 0 2px rgba(30,136,229,.2);
}

.actions{
    display:flex;
    justify-content:space-between;
    margin-top:20px;
}

.actions button,
.actions a{
    width:48%;
    padding:12px;
    text-align:center;
    border-radius:8px;
    font-size:14px;
    cursor:pointer;
    text-decoration:none;
}

.save{
    background:#1e88e5;
    color:#fff;
    border:none;
}

.save:hover{
    background:#1565c0;
}

.cancel{
    background:#6c757d;
    color:#fff;
}

.cancel:hover{
    background:#5a6268;
}

</style>
</head>

<body>

<div class="card">

    <h2><i class="fas fa-user-edit"></i> Edit Profile</h2>

    <form action="EditProfileServlet" method="post">

        <div class="input-group">
            <label>Username</label>
            <input type="text" name="username"
                   value="<%= admin.getUsername() %>" required>
        </div>

        <div class="input-group">
            <label>Email</label>
            <input type="email" name="email"
                   value="<%= admin.getEmail() %>" required>
        </div>

        <div class="actions">
            <button type="submit" class="save">
                <i class="fas fa-save"></i> Save
            </button>
            <a href="profile.jsp" class="cancel">
                <i class="fas fa-times"></i> Cancel
            </a>
        </div>

    </form>

</div>

</body>
</html>
