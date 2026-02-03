<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Admin Login</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<style>
body {
    margin: 0;
    height: 100vh;
    background: linear-gradient(135deg, #667eea, #764ba2);
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: "Segoe UI", sans-serif;
}

.login-card {
    width: 360px;
    background: white;
    padding: 35px;
    border-radius: 16px;
    box-shadow: 0 15px 40px rgba(0,0,0,0.25);
}

h2 {
    text-align: center;
    margin-bottom: 20px;
}

.input-group {
    margin-bottom: 18px;
    position: relative;
}

input {
    width: 100%;
    padding: 12px;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 15px;
}

input:focus {
    outline: none;
    border-color: #667eea;
}

.toggle-password {
    position: absolute;
    right: 12px;
    top: 50%;
    transform: translateY(-50%);
    cursor: pointer;
    font-size: 14px;
}

button {
    width: 100%;
    padding: 12px;
    background: #667eea;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
}

button:disabled {
    background: #aaa;
    cursor: not-allowed;
}

.spinner {
    display: none;
    text-align: center;
    margin-top: 10px;
}

.error {
    background: #ffe0e0;
    color: #d8000c;
    padding: 10px;
    border-radius: 8px;
    text-align: center;
    margin-bottom: 15px;
}
</style>
</head>

<body>

<div class="login-card">
    <h2>🔐 Admin Login</h2>

    <% if ("true".equals(request.getParameter("error"))) { %>
        <div class="error">Invalid Username or Password</div>
    <% } %>

    <% if ("true".equals(request.getParameter("timeout"))) { %>
        <div class="error">Session expired. Please login again.</div>
    <% } %>

    <form action="LoginServlet" method="post" onsubmit="showLoader()">
        <div class="input-group">
            <input type="text" name="username" placeholder="Username" required>
        </div>

        <div class="input-group">
            <input type="password" id="password" name="password" placeholder="Password" required>
            <span class="toggle-password" onclick="togglePassword()">👁️</span>
        </div>

        <button type="submit" id="loginBtn">Login</button>

        <div class="spinner" id="spinner">Logging in...</div>
    </form>
</div>

<script>
function togglePassword() {
    const pwd = document.getElementById("password");
    pwd.type = pwd.type === "password" ? "text" : "password";
}

function showLoader() {
    document.getElementById("loginBtn").disabled = true;
    document.getElementById("spinner").style.display = "block";
}
</script>

</body>
</html>
