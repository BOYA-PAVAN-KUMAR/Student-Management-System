<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>


<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Integer totalStudents = (Integer) request.getAttribute("totalStudents");
    Integer cseCount   = (Integer) request.getAttribute("cseCount");
    Integer eceCount   = (Integer) request.getAttribute("eceCount");
    Integer itCount    = (Integer) request.getAttribute("itCount");
    Integer eeeCount   = (Integer) request.getAttribute("eeeCount");
    Integer mechCount  = (Integer) request.getAttribute("mechCount");
    Integer civilCount = (Integer) request.getAttribute("civilCount");
    Integer hasCount = (Integer) request.getAttribute("hasCount");
    Integer aimlCount = (Integer) request.getAttribute("aimlCount");
    Integer csdCount = (Integer) request.getAttribute("csdCount");
    

    if (totalStudents == null) totalStudents = 0;
    if (cseCount == null) cseCount = 0;
    if (eceCount == null) eceCount = 0;
    if (itCount == null) itCount = 0;
    if (eeeCount == null) eeeCount = 0;
    if (mechCount == null) mechCount = 0;
    if (civilCount == null) civilCount = 0;
    if (hasCount == null) hasCount = 0;
    if (aimlCount == null) aimlCount = 0;
    if (csdCount == null) csdCount = 0;
    
    
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard | Student Management System</title>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

<!-- Icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>


<!-- Chart.js -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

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
    border-radius:6px;
    font-size:14px;
}

/* Container */
.container{
    padding:30px;
}

/* Cards */
.cards{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(220px,1fr));
    gap:25px;
}

.card{
    background:white;
    padding:25px;
    border-radius:14px;
    box-shadow:0 10px 25px rgba(0,0,0,0.08);
    transition:0.3s;
}

.card:hover{
    transform:translateY(-6px);
}

.card a{
    text-decoration:none;
    color:inherit;
    display:block;
}

.card i{
    font-size:38px;
    margin-bottom:12px;
}

.card h2{
    font-size:28px;
    margin-bottom:5px;
}

.card p{
    color:#666;
    font-size:14px;
}

/* Chart section */
.chart-container{
    margin-top:40px;
    background:white;
    padding:25px;
    border-radius:14px;
    box-shadow:0 10px 25px rgba(0,0,0,0.08);
}

/* Colors */
.blue{color:#1e88e5;}
.green{color:#43a047;}
.orange{color:#fb8c00;}
.purple{color:#8e24aa;}
.teal{color:#00897b;}
.red{color:#e53935;}

/* Footer */
footer{
    margin-top:40px;
    text-align:center;
    color:#888;
    font-size:13px;
}
</style>
</head>

<body>

<header>
    <h2>📊 Dashboard</h2>
    <a href="LogoutServlet"><i class="fas fa-sign-out-alt"></i> Logout</a>
</header>

<div class="container">

    <!-- Stat Cards -->
    <div class="cards">

        <!-- TOTAL STUDENTS (CLICKABLE) -->
        <div class="card">
            <a href="ViewStudentsServlet">
                <i class="fas fa-users blue"></i>
                <h2><%= totalStudents %></h2>
                <p>Total Students</p>
            </a>
        </div>

        <div class="card">
        	<a href="DepartmentStudentsServlet?branch=CSE">
            <i class="fas fa-desktop blue"></i>
            <h2><%= cseCount %></h2>
            <p>CSE Students</p>
            </a>
        </div>

        <div class="card">
        <a href="DepartmentStudentsServlet?branch=ECE">
            <i class="fas fa-microchip orange"></i>
            <h2><%= eceCount %></h2>
            <p>ECE Students</p>
           </a>
        </div>

        <div class="card">
        <a href="DepartmentStudentsServlet?branch=IT">
            <i class="fas fa-laptop-code green"></i>
            <h2><%= itCount %></h2>
            <p>IT Students</p>
            </a>
        </div>

        <div class="card">
        <a href="DepartmentStudentsServlet?branch=EEE">
            <i class="fas fa-bolt teal"></i>
            <h2><%= eeeCount %></h2>
            <p>EEE Students</p>
            </a>
        </div>

        <div class="card">
        <a href="DepartmentStudentsServlet?branch=MECH">
            <i class="fas fa-cogs blue"></i>
            <h2><%= mechCount %></h2>
            <p>MECH Students</p>
            </a>
        </div>

        <div class="card">
        <a href="DepartmentStudentsServlet?branch=CIVIL">
            <i class="fas fa-building red"></i>
            <h2><%= civilCount %></h2>
            <p>CIVIL Students</p>
            </a>
        </div>
        
        <div class="card">
        <a href="DepartmentStudentsServlet?branch=HAS">
            <i class="fas fa-users purple"></i>
            <h2><%= hasCount %></h2>
            <p>HAS Students</p>
            </a>
        </div>
        
          <div class="card">
        <a href="DepartmentStudentsServlet?branch=AIML">
            <i class="fas fa-robot blue"></i>
            <h2><%= aimlCount %></h2>
            <p>AI&ML Students</p>
            </a>
        </div>
        
          <div class="card">
        <a href="DepartmentStudentsServlet?branch=CSD">
            <i class="fas fa-server green"></i>
            <h2><%= csdCount %></h2>
            <p>CSD Students</p>
            </a>
        </div>
        
        
        

    </div>

    <!-- Chart -->
    <div class="chart-container">
        <h3>📈 Students by Branch</h3>
        <canvas id="branchChart" height="120"></canvas>
    </div>

</div>

<footer>
    © 2025 Student Management System | Java Full Stack
</footer>

<script>
const ctx = document.getElementById('branchChart');

new Chart(ctx, {
    type: 'bar',
    data: {
        labels: ['CSE', 'ECE', 'IT', 'EEE', 'MECH', 'CIVIL','HAS','AIML','CSD'],
        datasets: [{
            label: 'Students Count',
            data: [
                <%= cseCount %>,
                <%= eceCount %>,
                <%= itCount %>,
                <%= eeeCount %>,
                <%= mechCount %>,
                <%= civilCount %>,
                <%= hasCount %>,
                <%= aimlCount %>,
                <%= csdCount %>
            ],
            backgroundColor: [
                '#43a047',
                '#fb8c00',
                '#8e24aa',
                '#00897b',
                '#1e88e5',
                '#e53935',
                '#9b59b6'
            ]
        }]
    },
    options: {
        responsive:true,
        plugins:{
            legend:{ display:false }
        },
        scales:{
            y:{
                beginAtZero:true
            }
        }
    }
});
</script>

</body>
</html>
