<%-- 
    Document   : viewSubjects
    Created on : May 19, 2026, 3:25:26 PM
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.lab.bean.StudentBean"%>
<%@page import="com.lab.bean.SubjectBean"%>
<%@page import="com.lab.dao.SubjectDAO"%>
<%@page import="java.util.List"%>
<%
    // Session Validation Security Check
    StudentBean user = (StudentBean) session.getAttribute("loggedUser");
    if (user == null) {
        response.sendRedirect("../login.html");
        return;
    }

    SubjectDAO dao = new SubjectDAO();
    List<SubjectBean> subjectList = dao.getSubjectsByStudent(user.getMatricNo());
%>
<!DOCTYPE html>
<html>
<head>
    <title>My Subjects</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h2 class="fw-bold text-dark">Subject Management</h2>
                <p class="text-muted m-0">Student: <%= user.getFullname() %> (<%= user.getMatricNo() %>)</p>
            </div>
            <div>
                <a href="registerSubject.jsp" class="btn btn-success fw-semibold">+ Register Subject</a>
                <a href="../dashboard.jsp" class="btn btn-dark fw-semibold">Profile Dashboard</a>
            </div>
        </div>

        <div class="card shadow border-0 rounded-3 overflow-hidden">
            <table class="table table-hover align-middle m-0">
                <thead class="table-success">
                    <tr>
                        <th style="width: 10%;">#</th>
                        <th style="width: 25%;">Subject Code</th>
                        <th style="width: 45%;">Subject Name</th>
                        <th style="width: 20%;" class="text-center">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (subjectList.isEmpty()) {
                    %>
                        <tr>
                            <td colspan="4" class="text-center text-muted py-4">No subjects registered yet.</td>
                        </tr>
                    <%
                        } else {
                            int count = 1;
                            for (SubjectBean subject : subjectList) {
                    %>
                        <tr>
                            <td><%= count++ %></td>
                            <td class="fw-bold text-secondary"><%= subject.getSubjectCode() %></td>
                            <td><%= subject.getSubjectName() %></td>
                            <td class="text-center">
                                <a href="updateSubject.jsp?id=<%= subject.getId() %>" class="btn btn-sm btn-warning fw-semibold px-3 me-1">Edit</a>
                                <a href="../SubjectServlet?action=delete&id=<%= subject.getId() %>" 
                                   onclick="return confirm('Remove this subject assignment?');" 
                                   class="btn btn-sm btn-danger fw-semibold px-3">Delete</a>
                            </td>
                        </tr>
                    <%
                            }
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>