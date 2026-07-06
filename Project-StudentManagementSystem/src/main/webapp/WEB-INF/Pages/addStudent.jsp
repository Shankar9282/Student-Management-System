<%@ page language="java" contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Student</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
<style>
* { margin:0; padding:0; box-sizing:border-box; }
body {
    font-family:'Poppins',sans-serif;
    min-height:100vh;
    display:flex; align-items:center; justify-content:center;
    background:linear-gradient(135deg,#0f2744 0%,#1a4a8a 100%);
}
.card {
    width:440px;
    background:white;
    border-radius:16px;
    overflow:hidden;
    box-shadow:0 25px 60px rgba(0,0,0,0.4);
}
.card-header {
    background:linear-gradient(135deg,#0f2744,#1a4a8a);
    padding:24px 28px;
    display:flex; align-items:center; gap:14px;
}
.header-icon {
    width:44px; height:44px;
    background:rgba(255,255,255,0.15);
    border-radius:10px;
    display:flex; align-items:center; justify-content:center;
    font-size:20px;
}
.header-title { color:white; font-size:17px; font-weight:600; }
.header-sub { color:rgba(255,255,255,0.55); font-size:12px; }
.card-body { padding:28px; }
.error-box {
    background:#fef2f2;
    border:1px solid #fecaca;
    color:#dc2626;
    padding:10px 14px;
    border-radius:8px;
    font-size:13px;
    margin-bottom:18px;
    display:none;
}
.field { margin-bottom:18px; }
.field label {
    display:flex; align-items:center; gap:6px;
    font-size:13px; font-weight:600; color:#374151;
    margin-bottom:7px;
}
.field label span { color:#dc2626; }
.input-group {
    display:flex;
    border:1.5px solid #e2e8f0;
    border-radius:9px;
    overflow:hidden;
    transition:border-color 0.2s;
}
.input-group:focus-within { border-color:#3b82f6; }
.input-prefix {
    width:42px;
    background:#f0f6ff;
    display:flex; align-items:center; justify-content:center;
    border-right:1.5px solid #e2e8f0;
    font-size:16px; color:#3b82f6;
    flex-shrink:0;
}
.input-group input {
    flex:1; padding:11px 14px;
    border:none; outline:none;
    font-size:14px; font-family:'Poppins',sans-serif;
    background:white; color:#1e293b;
}
.submit-btn {
    width:100%; padding:13px;
    background:linear-gradient(135deg,#1a4a8a,#3b82f6);
    color:white; border:none;
    border-radius:10px; font-size:15px; font-weight:600;
    cursor:pointer; font-family:'Poppins',sans-serif;
    transition:all 0.2s;
    box-shadow:0 4px 15px rgba(59,130,246,0.4);
    margin-top:6px;
}
.submit-btn:hover {
    transform:translateY(-2px);
    box-shadow:0 6px 20px rgba(59,130,246,0.5);
}
.back-link {
    text-align:center; margin-top:16px;
    font-size:13px; color:#888;
}
.back-link a {
    color:#3b82f6; text-decoration:none; font-weight:500;
}
.back-link a:hover { text-decoration:underline; }
</style>
</head>
<body>
<div class="card">
    <div class="card-header">
        <div class="header-icon">📝</div>
        <div>
            <div class="header-title">Add New Student</div>
            <div class="header-sub">Fill in the student details below</div>
        </div>
    </div>
    <div class="card-body">
        <!-- Show error if exists -->
        <c:if test="${not empty error}">
            <div class="error-box" style="display:block">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/save" method="post">

            <div class="field">
                <label>👤 Full Name <span>*</span></label>
                <div class="input-group">
                    <div class="input-prefix">👤</div>
                    <input type="text" name="name" placeholder="e.g. Rahul Sharma" required>
                </div>
            </div>

            <div class="field">
                <label>📧 Email Address <span>*</span></label>
                <div class="input-group">
                    <div class="input-prefix">📧</div>
                    <input type="email" name="email" placeholder="e.g. rahul@email.com" required>
                </div>
            </div>

            <div class="field">
                <label>📚 Course <span>*</span></label>
                <div class="input-group">
                    <div class="input-prefix">📚</div>
                    <input type="text" name="course" placeholder="e.g. Computer Science" required>
                </div>
            </div>

            <button type="submit" class="submit-btn">💾 Save Student</button>
        </form>

        <div class="back-link">
            ← <a href="${pageContext.request.contextPath}/">Back to Home</a>
        </div>
    </div>
</div>
</body>
</html>