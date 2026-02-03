<%@ page import="com.sms.models.Student" %>
<%
    Student s = (Student) request.getAttribute("student");
    String success = request.getParameter("success");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Student</title>

    <style>
        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            background: linear-gradient(135deg, #e3f2fd, #fce4ec);
            height: 100vh;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .card {
            background: #ffffff;
            width: 420px;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #333;
        }

        label {
            font-weight: 600;
            color: #555;
            display: block;
            margin-bottom: 6px;
        }

        input {
            width: 100%;
            padding: 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
            outline: none;
            font-size: 14px;
        }

        input:focus {
            border-color: #1976d2;
            box-shadow: 0 0 4px rgba(25,118,210,0.4);
        }

        .form-group {
            margin-bottom: 16px;
        }

        button {
            width: 100%;
            padding: 12px;
            background: #1976d2;
            border: none;
            color: #fff;
            font-size: 15px;
            font-weight: 600;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.3s;
        }

        button:hover {
            background: #0d47a1;
        }

        .success-popup {
            position: fixed;
            top: 20px;
            right: 20px;
            background: #4caf50;
            color: white;
            padding: 14px 22px;
            border-radius: 6px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
            animation: fadeOut 4s forwards;
        }

        @keyframes fadeOut {
            0% { opacity: 1; }
            70% { opacity: 1; }
            100% { opacity: 0; display: none; }
        }
    </style>
</head>

<body>

<% if ("true".equals(success)) { %>
    <div class="success-popup">
        ✅ Student Details Updated Successfully
    </div>
<% } %>

<div class="card">
    <h2>Edit Student</h2>

    <form action="UpdateStudentServlet" method="post">

        <input type="hidden" name="id" value="<%= s.getId() %>">

        <div class="form-group">
            <label>First Name</label>
            <input type="text" name="firstname" value="<%= s.getFirstname() %>" required>
        </div>

        <div class="form-group">
            <label>Last Name</label>
            <input type="text" name="lastname" value="<%= s.getLastName() %>" required>
        </div>

        <div class="form-group">
            <label>Age</label>
            <input type="number" name="age" value="<%= s.getAge() %>" required>
        </div>

        <div class="form-group">
            <label>Email</label>
            <input type="email" name="email" value="<%= s.getEmail() %>" required>
        </div>

        <div class="form-group">
            <label>Branch</label>
            <input type="text" name="branch" value="<%= s.getBranch() %>" required>
        </div>

        <button type="submit">Update Student</button>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<script>
<% if ("true".equals(success)) { %>
    Swal.fire({
        icon: 'success',
        title: 'Updated!',
        text: 'Student details updated successfully',
        timer: 2000,
        showConfirmButton: false
    });
<% } %>
</script>

</body>
</html>
