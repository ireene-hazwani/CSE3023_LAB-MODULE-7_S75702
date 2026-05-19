/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.lab.controller;

import com.lab.bean.StudentBean;  // Importing your StudentBean safely
import com.lab.bean.SubjectBean;  // Importing SubjectBean
import com.lab.dao.SubjectDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class SubjectServlet extends HttpServlet {
    private SubjectDAO subjectDAO = new SubjectDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        // 1. Session Validation Security Check
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect("login.html");
            return;
        }
        
        // Retrieve the loggedUser from session and typecast it to StudentBean
        StudentBean loggedUser = (StudentBean) session.getAttribute("loggedUser");
        
        // Read the hidden parameter to decide which action to execute
        String action = request.getParameter("action");

        if ("add".equals(action)) {
            // --- 1. HANDLE SUBJECT REGISTRATION ---
            SubjectBean subject = new SubjectBean();
            subject.setMatricNo(loggedUser.getMatricNo()); // Get matric from logged in user session
            subject.setSubjectCode(request.getParameter("subjectCode"));
            subject.setSubjectName(request.getParameter("subjectName"));

            boolean success = subjectDAO.addSubject(subject);
            if (success) {
                response.sendRedirect("subject/viewSubjects.jsp");
            } else {
                response.getWriter().println("Failed to register subject. <a href='subject/registerSubject.jsp'>Try again</a>");
            }
        } 
        else if ("update".equals(action)) {
            // --- 2. HANDLE SUBJECT UPDATE ---
            SubjectBean subject = new SubjectBean();
            subject.setId(Integer.parseInt(request.getParameter("id")));
            subject.setMatricNo(loggedUser.getMatricNo());
            subject.setSubjectCode(request.getParameter("subjectCode"));
            subject.setSubjectName(request.getParameter("subjectName"));

            boolean success = subjectDAO.updateSubject(subject);
            if (success) {
                response.sendRedirect("subject/viewSubjects.jsp");
            } else {
                response.getWriter().println("Failed to update subject. <a href='subject/viewSubjects.jsp'>Back to list</a>");
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        // 1. Session Validation Security Check
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect("login.html");
            return;
        }

        StudentBean loggedUser = (StudentBean) session.getAttribute("loggedUser");
        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            // --- 3. HANDLE SUBJECT DELETION ---
            int id = Integer.parseInt(request.getParameter("id"));
            
            // Delete subject checking both id and user's logged-in matric number for security
            boolean success = subjectDAO.deleteSubject(id, loggedUser.getMatricNo());
            response.sendRedirect("subject/viewSubjects.jsp");
        }
    }
}