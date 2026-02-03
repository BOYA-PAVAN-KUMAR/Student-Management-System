<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Change Password | Student Management System</title>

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
    min-height:100vh;
    display:flex;
    align-items:center;
    justify-content:center;
    background:linear-gradient(135deg,#1e88e5,#42a5f5);
}

.card{
    width:380px;
    background:#fff;
    padding:30px;
    border-radius:16px;
    box-shadow:0 15px 40px rgba(0,0,0,.2);
    animation:fadeUp .6s ease;
}

@keyframes fadeUp{
    from{opacity:0;transform:translateY(25px);}
    to{opacity:1;transform:translateY(0);}
}

.card h2{
    text-align:center;
    margin-bottom:18px;
    color:#1e88e5;
}

.card p{
    text-align:center;
    font-size:14px;
    color:#666;
    margin-bottom:20px;
}

.input-group{
    margin-bottom:15px;
}

.input-group input{
    width:100%;
    padding:12px;
    border-radius:8px;
    border:1px solid #ccc;
    transition:.3s;
}

.input-group input:focus{
    border-color:#1e88e5;
    outline:none;
    box-shadow:0 0 0 2px rgba(30,136,229,.25);
}

button{
    width:100%;
    padding:12px;
    border-radius:8px;
    border:none;
    background:#1e88e5;
    color:#fff;
    font-size:15px;
    cursor:pointer;
    transition:.3s;
}

button:hover{
    background:#1565c0;
}

.error{
    background:#fdecea;
    color:#c62828;
    padding:10px;
    border-radius:8px;
    font-size:14px;
    margin-bottom:12px;
    text-align:center;
}

.success{
    background:#e8f5e9;
    color:#2e7d32;
    padding:10px;
    border-radius:8px;
    font-size:14px;
    margin-bottom:12px;
    text-align:center;
}

.back{
    display:block;
    margin-top:18px;
    text-align:center;
    text-decoration:none;
    color:#555;
    font-size:14px;
}

.back:hover{
    color:#1e88e5;
}
</style>
</head>

<body>

<div class="card">

    <h2><i class="fas fa-lock"></i> Change Password</h2>
    <p>Keep your account secure</p>

    <c:if test="${not empty error}">
        <div class="error">
            <i class="fas fa-exclamation-circle"></i> ${error}
        </div>
    </c:if>

    <c:if test="${not empty success}">
        <div class="success">
            <i class="fas fa-check-circle"></i> ${success}
        </div>
    </c:if>

    <form action="ChangePasswordServlet" method="post">

        <div class="input-group">
            <input type="password" name="oldPassword"
                   placeholder="Current Password" required>
        </div>

        <div class="input-group">
            <input type="password" name="newPassword"
                   placeholder="New Password" required>
        </div>

        <button type="submit">
            <i class="fas fa-save"></i> Update Password
        </button>

    </form>

    <a href="profile.jsp" class="back">
        <i class="fas fa-arrow-left"></i> Back to Profile
    </a>

</div>

</body>
</html>
