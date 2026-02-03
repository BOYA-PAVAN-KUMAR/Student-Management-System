<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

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
<title>Department Dashboard | Student Management System</title>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

<!-- Font Awesome -->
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
    background:#e53935;
    color:white;
    text-decoration:none;
    padding:8px 16px;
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
    grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
    gap:25px;
}

.card{
    background:white;
    padding:30px 30px 75px;
    border-radius:14px;
    box-shadow:0 10px 25px rgba(0,0,0,0.08);
    transition:0.3s;
    position:relative;
}

.card:hover{
    transform:translateY(-8px);
}

.card::after{
    content:'';
    position:absolute;
    top:0;
    left:0;
    width:100%;
    height:4px;
    background:#1e88e5;
    border-radius: 25px;
}

.card a{
    text-decoration:none;
    color:inherit;
}

.card i{
    font-size:42px;
    color:#1e88e5;
    margin-bottom:15px;
}

.card h3{
    font-size:20px;
}

.card p{
    color:#666;
    font-size:14px;
}

.card-link{
    text-decoration:none;
    color:inherit;
    display:block;
}

.card-link:hover h3{
    color:#1e88e5;
}


/* Card Actions */
.card-actions{
    position:absolute;
    bottom:18px;
    left:20px;
    right:20px;
    display:flex;
    justify-content:space-between;
}

/* 🔽 SMALL BUTTONS */
.action-btn{
    border:none;
    padding:5px 10px;        /* SMALLER */
    border-radius:5px;
    font-size:12px;          /* SMALLER */
    cursor:pointer;
    display:flex;
    align-items:center;
    gap:5px;
    transition:0.25s;
}

.action-btn i{
    font-size:12px;          /* SMALLER ICON */
}

/* Edit */
.edit-btn{
    background:#e3f2fd;
    color:#1e88e5;
}

.edit-btn:hover{
    background:#1e88e5;
    color:white;
}

/* Delete */
.delete-btn{
    background:#ffebee;
    color:#e53935;
}

.delete-btn:hover{
    background:#e53935;
    color:white;
}

/* Chart */
.chart-box{
    margin-top:40px;
    background:white;
    padding:30px;
    border-radius:14px;
    box-shadow:0 10px 25px rgba(0,0,0,0.08);
}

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
    <h2>🏢 Department Dashboard</h2>
    <a href="DashboardServlet"><i class="fas fa-arrow-left"></i> Back</a>
</header>

<div class="container">

    <!-- Department Cards -->
    <div class="cards">
        <c:forEach items="${departments}" var="d">
            <div class="card">
	
				<a href="DepartmentFacultyServlet?deptId=${d.dId}" class="card-link">
                
                    <i class="fas fa-building"></i>
                    <h3>${d.dName}</h3>
                    <p style="margin-top:5px;font-size:15px;color:#444;">
    				<i class="fas fa-user-tie" style="padding-top:5px"></i> HOD: <b>${d.hodName != null ? d.hodName : "Not Assigned"}</b>
    				</p>
                    
                    <p><b>${d.facultyCount}</b> Faculty Members</p>
                   </a>
            
				
                <!-- Small Edit / Delete Buttons -->
                <div class="card-actions">

                    <form action="EditDepartmentServlet" method="get">
                        <input type="hidden" name="deptId" value="${d.dId}">
                        <button type="submit" class="action-btn edit-btn">
                            <i class="fas fa-pen"></i> Edit
                        </button>
                    </form>

                    <form action="DeleteDepartmentServlet" method="post"
                          onsubmit="return confirm('Are you sure you want to delete ${d.dName}?');">
                        <input type="hidden" name="deptId" value="${d.dId}">
                        <button type="submit" class="action-btn delete-btn">
                            <i class="fas fa-trash"></i> Delete
                        </button>
                    </form>

                </div>
            </div>
        </c:forEach>
    </div>

    <!-- Chart -->
    <div class="chart-box">
        <h3>📊 Faculty Count per Department</h3>
        <canvas id="deptChart" height="120"></canvas>
    </div>

</div>

<footer>
    © 2025 Student Management System | Java Full Stack
</footer>

<script>
const labels = [
<c:forEach items="${departments}" var="d">
    "${d.dName}",
</c:forEach>
];

const data = [
<c:forEach items="${departments}" var="d">
    ${d.facultyCount},
</c:forEach>
];

new Chart(document.getElementById('deptChart'), {
    type: 'bar',
    data: {
        labels: labels,
        datasets: [{
            data: data,
            backgroundColor: [
                '#1e88e5','#43a047','#fb8c00',
                '#8e24aa','#00897b','#e53935'
            ]
        }]
    },
    options:{
        responsive:true,
        plugins:{ legend:{ display:false }},
        scales:{ y:{ beginAtZero:true }}
    }
});
</script>

</body>
</html>
