package com.smartschool.controller;

import com.smartschool.dao.ExamDAO;
import com.smartschool.model.Exam;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/exams")
public class ExamResultServlet extends HttpServlet {
    private ExamDAO examDAO;

    public void init() {
        examDAO = new ExamDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Exam> exams = examDAO.getAllExams();
        request.setAttribute("examList", exams);
        request.getRequestDispatcher("exam_results.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            Exam e = new Exam();
            e.setExamName(request.getParameter("exam_name"));
            e.setStartDate(Date.valueOf(request.getParameter("start_date")));
            e.setEndDate(Date.valueOf(request.getParameter("end_date")));
            e.setClassId(Integer.parseInt(request.getParameter("class_id")));
            examDAO.addExam(e);
        }
        response.sendRedirect("exams");
    }
}
