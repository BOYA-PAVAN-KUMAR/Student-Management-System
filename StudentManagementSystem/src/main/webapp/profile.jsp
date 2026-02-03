<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Profile | Student Management System</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>

<style>
:root{
    --primary:#2563eb;
    --secondary:#22c55e;
    --danger:#ef4444;
    --bg:#f1f5f9;
}

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{
    background:var(--bg);
}

/* Header */
header{
    background:linear-gradient(135deg,var(--primary),#1e40af);
    color:white;
    padding:18px 40px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

header a{
    color:white;
    text-decoration:none;
    font-size:14px;
    background:rgba(255,255,255,0.2);
    padding:8px 14px;
    border-radius:8px;
    transition:.3s;
}

header a:hover{
    background:white;
    color:var(--primary);
}

/* Profile Card */
.profile-container{
    max-width:460px;
    margin:60px auto;
    background:white;
    border-radius:18px;
    padding:35px 30px;
    box-shadow:0 20px 40px rgba(0,0,0,0.08);
    text-align:center;
}

/* Avatar */
.avatar{
    position:relative;
    display:inline-block;
}

.avatar img{
    width:110px;
    height:110px;
    border-radius:50%;
    object-fit:cover;
    border:4px solid var(--primary);
    transition:.4s;
}

.avatar:hover img{
    transform:scale(1.05);
}

/* Upload */
.upload-form{
    margin-top:12px;
}

.upload-form input{
    display:none;
}

.upload-label{
    display:inline-block;
    cursor:pointer;
    font-size:13px;
    color:var(--primary);
    margin-top:8px;
}

.upload-label i{
    margin-right:5px;
}

/* Name */
.profile-container h2{
    margin-top:18px;
    font-weight:600;
}

.profile-container p{
    color:#64748b;
    font-size:14px;
    margin-bottom:20px;
}

/* Info */
.info{
    margin-top:25px;
    text-align:left;
}

.info div{
    display:flex;
    align-items:center;
    background:#f8fafc;
    padding:12px 14px;
    border-radius:10px;
    margin-bottom:12px;
    font-size:14px;
}

.info i{
    color:var(--primary);
    margin-right:10px;
}

/* Buttons */
.actions{
    margin-top:25px;
    display:flex;
    gap:12px;
}

.actions a{
    flex:1;
    text-decoration:none;
    text-align:center;
    padding:12px;
    border-radius:10px;
    color:white;
    font-size:14px;
    transition:.3s;
}

.edit{ background:var(--secondary); }
.pass{ background:var(--primary); }

.actions a:hover{
    transform:translateY(-2px);
    opacity:.9;
}
</style>
</head>

<body>

<header>
    <h2>👤 My Profile</h2>
    <a href="index.jsp"><i class="fas fa-arrow-left"></i> Dashboard</a>
</header>

<div class="profile-container">

    <!-- Avatar -->
    <div class="avatar">
        <img src="uploads/profile/${empty admin.profilePic ? 'default.png' : admin.profilePic}">
    </div>

    <!-- Upload -->
    <form class="upload-form" action="UploadProfilePicServlet" method="post" enctype="multipart/form-data">
        <label class="upload-label">
            <i class="fas fa-camera"></i> Change Photo
            <input type="file" name="profilePic" onchange="this.form.submit()">
        </label>
    </form>

    <h2>${admin.username}</h2>
    <p>${admin.role}</p>

    <!-- Info -->
    <div class="info">
        <div><i class="fas fa-user"></i> ${admin.username}</div>
        <div><i class="fas fa-envelope"></i> ${admin.email}</div>
        <div><i class="fas fa-shield-alt"></i> ${admin.role}</div>
    </div>

    <!-- Actions -->
    <div class="actions">
        <a href="EditProfile.jsp" class="edit">
            <i class="fas fa-edit"></i> Edit Profile
        </a>
        <a href="ChangePassword.jsp" class="pass">
            <i class="fas fa-lock"></i> Change Password
        </a>
    </div>

</div>

</body>
</html>
