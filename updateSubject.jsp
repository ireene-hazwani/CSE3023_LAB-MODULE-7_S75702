<%-- 
    Document   : updateSubject
    Created on : May 19, 2026, 3:27:33 PM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.lab.bean.StudentBean"%>
<%@page import="com.lab.bean.SubjectBean"%>
<%@page import="com.lab.dao.SubjectDAO"%>
<%
    // Session Validation Security Check
    StudentBean user = (StudentBean) session.getAttribute("loggedUser");
    if (user == null) {
        response.sendRedirect("../login.html");
        return;
    }

    String idParam = request.getParameter("id");
    if (idParam == null) {
        response.sendRedirect("viewSubjects.jsp");
        return;
    }

    SubjectDAO dao = new SubjectDAO();
    SubjectBean subject = dao.getSubjectById(Integer.parseInt(idParam));

    // Security Check: Verify that the subject record belongs to the logged-in user
    if (subject == null || !subject.getMatricNo().equals(user.getMatricNo())) {
        response.sendRedirect("viewSubjects.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Subject</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5" style="max-width: 500px;">
        <div class="card shadow border-0 rounded-3 p-4">
            <h3 class="mb-4 text-center fw-bold text-warning">Update Subject Details</h3>
            <form action="../SubjectServlet" method="POST">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="id" value="<%= subject.getId() %>">
                
                <div class="mb-3">
                    <label class="form-label fw-semibold">Subject Code</label>
                    <input type="text" name="subjectCode" class="form-control" value="<%= subject.getSubjectCode() %>" required>
                </div>
                
                <div class="mb-3">
                    <label class="form-label fw-semibold">Subject Name</label>
                    <input type="text" name="subjectName" class="form-control" value="<%= subject.getSubjectName() %>" required>
                </div>
                
                <div class="d-grid gap-2">
                    <button type="submit" class="btn btn-warning fw-semibold text-dark">Save Updates</button>
                    <a href="viewSubjects.jsp" class="btn btn-outline-secondary">Cancel</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
