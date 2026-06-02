package com.smartschool.controller;

import com.smartschool.dao.SubjectDAO;
import com.smartschool.model.Subject;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/subjects")
public class SubjectServlet extends HttpServlet {
    private SubjectDAO subjectDAO;

    public void init() {
        subjectDAO = new SubjectDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Subject> subjects = subjectDAO.getAllSubjects();
        request.setAttribute("subjectList", subjects);
        request.getRequestDispatcher("subject_list.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            Subject s = new Subject();
            s.setSubjectName(request.getParameter("subject_name"));
            s.setClassId(Integer.parseInt(request.getParameter("class_id")));
            s.setTeacherId(Integer.parseInt(request.getParameter("teacher_id")));
            subjectDAO.addSubject(s);
        }
        response.sendRedirect("subjects");
    }
}
