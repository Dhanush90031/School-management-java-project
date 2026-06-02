package com.smartschool.controller;

import com.smartschool.dao.SyllabusDAO;
import com.smartschool.model.Syllabus;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/syllabus")
public class SyllabusServlet extends HttpServlet {
    private SyllabusDAO syllabusDAO;

    public void init() {
        syllabusDAO = new SyllabusDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Syllabus> list = syllabusDAO.getAllSyllabus();
        request.setAttribute("syllabusList", list);
        request.getRequestDispatcher("syllabus.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            Syllabus s = new Syllabus();
            s.setClassId(Integer.parseInt(request.getParameter("class_id")));
            s.setSubjectId(Integer.parseInt(request.getParameter("subject_id")));
            s.setTopic(request.getParameter("topic"));
            s.setDescription(request.getParameter("description"));
            s.setStatus("Pending");
            syllabusDAO.addSyllabus(s);
        }
        response.sendRedirect("syllabus");
    }
}
