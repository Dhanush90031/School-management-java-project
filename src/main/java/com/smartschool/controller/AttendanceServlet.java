package com.smartschool.controller;

import com.smartschool.dao.AttendanceDAO;
import com.smartschool.dao.StudentDAO;
import com.smartschool.model.Student;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.util.List;
import java.util.Map;

@WebServlet("/attendance")
public class AttendanceServlet extends HttpServlet {
    private StudentDAO studentDAO;
    private AttendanceDAO attendanceDAO;

    public void init() {
        studentDAO = new StudentDAO();
        attendanceDAO = new AttendanceDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String type = request.getParameter("type");
        if ("report".equals(type)) {
            Map<String, Integer> stats = attendanceDAO.getAttendanceStats();
            request.setAttribute("stats", stats);
            request.getRequestDispatcher("attendance_report.jsp").forward(request, response);
        } else {
            List<Student> students = studentDAO.getAllStudents();
            request.setAttribute("studentList", students);
            request.getRequestDispatcher("take_attendance.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String[] studentIds = request.getParameterValues("studentIds");
        String dateStr = request.getParameter("date");
        Date date = Date.valueOf(dateStr);

        if (studentIds != null) {
            for (String sid : studentIds) {
                String status = request.getParameter("status_" + sid);
                attendanceDAO.markAttendance(Integer.parseInt(sid), date, status, 1);
            }
        }
        response.sendRedirect("teacher_dashboard.jsp?msg=Attendance Recorded");
    }
}
