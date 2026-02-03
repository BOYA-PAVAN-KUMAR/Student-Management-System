<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Student | Student Management System</title>

<style>
body {
    margin: 0;
    padding: 0;
    font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #667eea, #764ba2);
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.container {
    background: #ffffff;
    width: 420px;
    padding: 35px;
    border-radius: 12px;
    box-shadow: 0 15px 30px rgba(0,0,0,0.2);
}

.container h2 {
    text-align: center;
    margin-bottom: 25px;
    color: #333;
}

.form-group {
    margin-bottom: 18px;
}

.form-group label {
    display: block;
    font-weight: 600;
    margin-bottom: 6px;
    color: #444;
}

.form-group input,
.form-group select {
    width: 100%;
    padding: 10px;
    border-radius: 6px;
    border: 1px solid #ccc;
    font-size: 14px;
    outline: none;
    background: #fff;
}

.form-group input:focus,
.form-group select:focus {
    border-color: #667eea;
    box-shadow: 0 0 5px rgba(102, 126, 234, 0.4);
}

.btn {
    width: 100%;
    padding: 12px;
    background: #667eea;
    border: none;
    border-radius: 6px;
    color: white;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

.btn:hover {
    background: #5a67d8;
}

.back-link {
    display: block;
    text-align: center;
    margin-top: 18px;
    text-decoration: none;
    color: #667eea;
    font-weight: 600;
}

.back-link:hover {
    text-decoration: underline;
}
</style>

</head>
<body>

<div class="container">
    <h2>➕ Add Student</h2>

    <form action="AddStudentServlet" method="post">

        <div class="form-group">
            <label>Student ID</label>
            <input type="number" name="id" required>
        </div>

        <div class="form-group">
            <label>First Name</label>
            <input type="text" name="firstname" required>
        </div>

        <div class="form-group">
            <label>Last Name</label>
            <input type="text" name="lastname" required>
        </div>

        <!-- AGE FIELD -->
        <div class="form-group">
            <label>Age</label>
            <input type="number" name="age" min="16" max="60" required>
        </div>

        <div class="form-group">
            <label>Email</label>
            <input type="email" name="email" required>
        </div>

        <!-- BRANCH DROPDOWN -->
        <div class="form-group">
            <label>Branch</label>
            <select name="branch" required>
                <option value="">-- Select Branch --</option>
                <option value="CSE">Computer Science (CSE)</option>
                <option value="IT">Information Technology (IT)</option>
                <option value="ECE">Electronics (ECE)</option>
                <option value="EEE">Electrical (EEE)</option>
                <option value="MECH">Mechanical</option>
                <option value="CIVIL">Civil</option>
                <option value="HAS">HAS</option>
                <option value="AIML">AI&ML</option>
                <option value="CSD">CSD</option>
            </select>
        </div>

        <button type="submit" class="btn">Add Student</button>
    </form>

    <a href="ViewStudentsServlet" class="back-link">← View Students</a>
</div>

</body>
</html>
