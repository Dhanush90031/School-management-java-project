package com.smartschool.controller;

import com.smartschool.dao.TimetableDAO;
import com.smartschool.model.Timetable;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Time;
import java.util.List;

@WebServlet("/timetables")
public class TimetableServlet extends HttpServlet {
    private TimetableDAO timetableDAO;

    public void init() {
        timetableDAO = new TimetableDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Timetable> timetables = timetableDAO.getAllTimetables();
        request.setAttribute("timetableList", timetables);
        request.getRequestDispatcher("timetable.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            Timetable t = new Timetable();
            t.setClassId(Integer.parseInt(request.getParameter("class_id")));
            t.setDayOfWeek(request.getParameter("day"));
            t.setStartTime(Time.valueOf(request.getParameter("start_time") + ":00")); // format HH:MM:00
            t.setEndTime(Time.valueOf(request.getParameter("end_time") + ":00"));
            t.setSubjectId(Integer.parseInt(request.getParameter("subject_id")));
            timetableDAO.addTimetable(t);
        }
        response.sendRedirect("timetables");
    }
}
