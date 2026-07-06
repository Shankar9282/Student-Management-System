<%@ page language="java" contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Management System</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
* { margin:0; padding:0; box-sizing:border-box; }
body {
    font-family:'Poppins',sans-serif;
    min-height:100vh;
    display:flex;
    align-items:center;
    justify-content:center;
    background:linear-gradient(135deg,#0f2744 0%,#1a4a8a 50%,#0f2744 100%);
}
.container {
    width:420px;
    background:white;
    border-radius:16px;
    overflow:hidden;
    box-shadow:0 25px 60px rgba(0,0,0,0.4);
}
.top-banner {
    background:linear-gradient(135deg,#0f2744,#1a4a8a);
    padding:40px 30px;
    text-align:center;
    position:relative;
    overflow:hidden;
}
.top-banner::before {
    content:'';
    position:absolute;
    width:200px; height:200px;
    border-radius:50%;
    border:35px solid rgba(255,255,255,0.05);
    top:-60px; right:-60px;
}
.top-banner::after {
    content:'';
    position:absolute;
    width:140px; height:140px;
    border-radius:50%;
    border:25px solid rgba(255,255,255,0.05);
    bottom:-40px; left:-40px;
}
.icon-circle {
    width:72px; height:72px;
    border-radius:50%;
    background:rgba(255,255,255,0.12);
    border:2px solid rgba(255,255,255,0.2);
    display:flex; align-items:center; justify-content:center;
    font-size:32px;
    margin:0 auto 16px;
}
.top-banner h1 {
    font-size:22px; font-weight:700;
    color:white; margin-bottom:6px;
}
.top-banner p {
    font-size:13px;
    color:rgba(255,255,255,0.55);
}
.btn-section { padding:28px 30px; }
.btn-link {
    display:flex; align-items:center; justify-content:center;
    gap:10px;
    text-decoration:none;
    padding:14px;
    border-radius:10px;
    font-size:15px; font-weight:600;
    transition:all 0.2s;
    margin-bottom:14px;
}
.btn-primary {
    background:linear-gradient(135deg,#1a4a8a,#3b82f6);
    color:white;
    box-shadow:0 4px 15px rgba(59,130,246,0.4);
}
.btn-primary:hover {
    transform:translateY(-2px);
    box-shadow:0 6px 20px rgba(59,130,246,0.5);
}
.btn-outline {
    background:transparent;
    color:#1a4a8a;
    border:2px solid #1a4a8a;
}
.btn-outline:hover {
    background:#1a4a8a;
    color:white;
    transform:translateY(-2px);
}
.stats-bar {
    display:flex;
    background:#f8faff;
    border-top:1px solid #e8eef8;
    padding:16px 30px;
}
.stat { flex:1; text-align:center; }
.stat-num { font-size:20px; font-weight:700; color:#1a4a8a; }
.stat-lbl { font-size:11px; color:#888; margin-top:2px; }
</style>
</head>
<body>
<div class="container">
    <div class="top-banner">
        <div class="icon-circle">🎓</div>
        <h1>Student Management</h1>
        <p>Manage student records with ease</p>
    </div>
    <div class="btn-section">
        <a href="${pageContext.request.contextPath}/add" class="btn-link btn-primary">
            ➕ Add New Student
        </a>
        <a href="${pageContext.request.contextPath}/students" class="btn-link btn-outline">
            👥 View All Students
        </a>
    </div>
    <div class="stats-bar">
        <div class="stat">
            <div class="stat-num">128</div>
            <div class="stat-lbl">Students</div>
        </div>
        <div class="stat">
            <div class="stat-num">6</div>
            <div class="stat-lbl">Courses</div>
        </div>
        <div class="stat">
            <div class="stat-num">12</div>
            <div class="stat-lbl">This Month</div>
        </div>
    </div>
</div>
</body>
</html>