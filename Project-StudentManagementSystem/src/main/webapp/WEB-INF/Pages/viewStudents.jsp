<%@ page language="java" contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Students</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
* { margin:0; padding:0; box-sizing:border-box; }
body {
    font-family:'Poppins',sans-serif;
    min-height:100vh;
    background:linear-gradient(135deg,#0f2744,#1a4a8a);
    padding:30px;
}
.page-header {
    display:flex; align-items:center;
    justify-content:space-between;
    margin-bottom:20px;
}
.page-title {
    font-size:20px; font-weight:700;
    color:white;
    display:flex; align-items:center; gap:10px;
}
.record-badge {
    background:rgba(255,255,255,0.15);
    padding:3px 12px;
    border-radius:20px;
    font-size:13px;
}
.add-btn {
    background:#3b82f6;
    color:white; text-decoration:none;
    padding:10px 20px;
    border-radius:9px;
    font-size:14px; font-weight:600;
    transition:all 0.2s;
}
.add-btn:hover {
    background:#2563eb;
    transform:translateY(-1px);
}
.table-card {
    background:white;
    border-radius:14px;
    overflow:hidden;
    box-shadow:0 10px 40px rgba(0,0,0,0.2);
}
table { width:100%; border-collapse:collapse; }
thead tr {
    background:linear-gradient(135deg,#0f2744,#1a4a8a);
}
thead th {
    padding:14px 18px;
    color:rgba(255,255,255,0.85);
    font-size:12px; font-weight:600;
    text-transform:uppercase;
    letter-spacing:0.05em;
    text-align:left;
}
tbody tr { transition:background 0.15s; }
tbody tr:hover { background:#f0f6ff; }
tbody td {
    padding:13px 18px;
    font-size:13px; color:#334155;
    border-bottom:1px solid #f1f5f9;
}
tbody tr:last-child td { border-bottom:none; }
.id-badge {
    background:#f1f5f9; color:#64748b;
    padding:3px 9px; border-radius:6px;
    font-size:12px; font-weight:600;
}
.name-cell {
    display:flex; align-items:center; gap:10px;
}
.avatar {
    width:34px; height:34px;
    border-radius:50%;
    background:#dbeafe; color:#1d4ed8;
    display:flex; align-items:center;
    justify-content:center;
    font-size:15px; font-weight:700;
    flex-shrink:0;
}
.email-text { color:#64748b; font-size:12px; }
.course-badge {
    padding:4px 12px; border-radius:20px;
    font-size:12px; font-weight:500;
    background:#ede9fe; color:#5b21b6;
}
.action-wrap { display:flex; gap:8px; }
.edit-btn {
    background:#eff6ff; color:#2563eb;
    border:1px solid #bfdbfe;
    padding:6px 13px; border-radius:7px;
    font-size:12px; font-weight:500;
    text-decoration:none; transition:all 0.15s;
}
.edit-btn:hover { background:#dbeafe; }
.del-btn {
    background:#fef2f2; color:#dc2626;
    border:1px solid #fecaca;
    padding:6px 13px; border-radius:7px;
    font-size:12px; font-weight:500;
    text-decoration:none; transition:all 0.15s;
}
.del-btn:hover { background:#fee2e2; }
.empty-row td {
    text-align:center; padding:50px;
    color:#94a3b8; font-size:15px;
}
.footer-bar {
    background:#f8faff;
    padding:14px 20px;
    border-top:1px solid #e8eef8;
    display:flex; align-items:center;
    justify-content:space-between;
}
.footer-text { font-size:12px; color:#888; }
.home-link {
    font-size:13px; color:#3b82f6;
    text-decoration:none; font-weight:500;
}
.home-link:hover { text-decoration:underline; }
</style>
</head>
<body>

<div class="page-header">
    <div class="page-title">
        👥 All Students
        <span class="record-badge">${students.size()} records</span>
    </div>
    <a href="${pageContext.request.contextPath}/add" class="add-btn">
        ➕ Add Student
    </a>
</div>

<div class="table-card">
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Course</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>

            <c:choose>

                <c:when test="${empty students}">
                    <tr class="empty-row">
                        <td colspan="5">
                            😕 No students found. Add one!
                        </td>
                    </tr>
                </c:when>

                <c:otherwise>
                    <c:forEach var="s" items="${students}">
                    <tr>
                        <td>
                            <span class="id-badge">#${s.id}</span>
                        </td>

                        <td>
                            <div class="name-cell">
                                <div class="avatar">👤</div>
                                ${s.name}
                            </div>
                        </td>

                        <td class="email-text">${s.email}</td>

                        <td>
                            <span class="course-badge">
                                ${s.course}
                            </span>
                        </td>

                        <td>
                            <div class="action-wrap">
                                <a href="${pageContext.request.contextPath}/edit/${s.id}"
                                   class="edit-btn">
                                    ✏️ Edit
                                </a>
                                <a href="${pageContext.request.contextPath}/delete/${s.id}"
                                   class="del-btn"
                                   onclick="return confirm('Are you sure you want to delete ${s.name}?')">
                                    🗑️ Delete
                                </a>
                            </div>
                        </td>
                    </tr>
                    </c:forEach>
                </c:otherwise>

            </c:choose>

        </tbody>
    </table>

    <div class="footer-bar">
        <span class="footer-text">
            Showing all ${students.size()} student records
        </span>
        <a href="${pageContext.request.contextPath}/"
           class="home-link">
            ← Back to Home
        </a>
    </div>
</div>

</body>
</html>