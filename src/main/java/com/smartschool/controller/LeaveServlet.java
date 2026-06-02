package com.smartschool.controller;

import com.smartschool.dao.LeaveDAO;
import com.smartschool.model.LeaveApplication;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/leaves")
public class LeaveServlet extends HttpServlet {
    private LeaveDAO leaveDAO;

    public void init() {
        leaveDAO = new LeaveDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<LeaveApplication> list = leaveDAO.getAllApplications();
        request.setAttribute("leaveList", list);
        request.getRequestDispatcher("leave_app.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            LeaveApplication la = new LeaveApplication();
            la.setApplicantId(1); // Dummy
            la.setRole("TEACHER");
            la.setReason(request.getParameter("reason"));
            la.setStartDate(Date.valueOf(request.getParameter("start_date")));
            la.setEndDate(Date.valueOf(request.getParameter("end_date")));
            leaveDAO.addApplication(la);
        }
        response.sendRedirect("leaves");
    }
}
