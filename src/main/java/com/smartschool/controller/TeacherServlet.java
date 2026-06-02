package com.smartschool.controller;

import com.smartschool.dao.TeacherDAO;
import com.smartschool.model.Teacher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/teachers")
public class TeacherServlet extends HttpServlet {
    private TeacherDAO teacherDAO;

    public void init() {
        teacherDAO = new TeacherDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Teacher> teachers = teacherDAO.getAllTeachers();
        request.setAttribute("teacherList", teachers);
        request.getRequestDispatcher("teacher_list.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            Teacher t = new Teacher();
            // Assuming user_id is handled or passed. For demo, using dummy or 0
            t.setUserId(0); // Needs logic to create User account first ideally
            t.setName(request.getParameter("name"));
            t.setEmail(request.getParameter("email"));
            t.setSubjectSpecialty(request.getParameter("subject"));
            t.setContact(request.getParameter("contact"));
            t.setQualification(request.getParameter("qualification"));
            t.setJoinDate(new Date(System.currentTimeMillis()));

            teacherDAO.addTeacher(t);
        }
        response.sendRedirect("teachers");
    }
}
