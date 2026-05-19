<%-- 
    Document   : registerSubject
    Created on : May 19, 2026, 3:24:23 PM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.lab.bean.StudentBean"%>
<%
    // Session Validation Security Check
    StudentBean user = (StudentBean) session.getAttribute("loggedUser");
    if (user == null) {
        response.sendRedirect("../login.html");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Register Subject</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5" style="max-width: 500px;">
        <div class="card shadow border-0 rounded-3 p-4">
            <h3 class="mb-4 text-center fw-bold text-success">Register New Subject</h3>
            <form action="../SubjectServlet" method="POST">
                <input type="hidden" name="action" value="add">
                
                <div class="mb-3">
                    <label class="form-label fw-semibold">Subject Code</label>
                    <input type="text" name="subjectCode" class="form-control" placeholder="e.g., CSM3023" required>
                </div>
                
                <div class="mb-3">
                    <label class="form-label fw-semibold">Subject Name</label>
                    <input type="text" name="subjectName" class="form-control" placeholder="e.g., Web App Development" required>
                </div>
                
                <div class="d-grid gap-2">
                    <button type="submit" class="btn btn-success fw-semibold">Add Subject</button>
                    <a href="viewSubjects.jsp" class="btn btn-outline-secondary">Cancel & Back</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
