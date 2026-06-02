package com.smartschool.controller;

import com.smartschool.dao.AssignmentDAO;
import com.smartschool.model.Assignment;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/assignments")
public class AssignmentServlet extends HttpServlet {
    private AssignmentDAO assignmentDAO;

    public void init() {
        assignmentDAO = new AssignmentDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Assignment> list = assignmentDAO.getAllAssignments();
        request.setAttribute("assignmentList", list);
        request.getRequestDispatcher("assignments.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            Assignment a = new Assignment();
            a.setClassId(Integer.parseInt(request.getParameter("class_id")));
            a.setSubjectId(Integer.parseInt(request.getParameter("subject_id")));
            a.setTitle(request.getParameter("title"));
            a.setDescription(request.getParameter("description"));
            a.setDeadline(Date.valueOf(request.getParameter("deadline")));
            a.setPostedBy(1); // Dummy
            assignmentDAO.addAssignment(a);
        }
        response.sendRedirect("assignments");
    }
}
