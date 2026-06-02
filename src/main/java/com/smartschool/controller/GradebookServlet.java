package com.smartschool.controller;

import com.smartschool.dao.ExamDAO;
import com.smartschool.dao.StudentDAO;
import com.smartschool.model.Exam;
import com.smartschool.model.Student;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/gradebook")
public class GradebookServlet extends HttpServlet {
    private ExamDAO examDAO;
    private StudentDAO studentDAO;

    public void init() {
        examDAO = new ExamDAO();
        studentDAO = new StudentDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Exam> exams = examDAO.getAllExams();
        // in real app, we filter students by class of the selected exam
        List<Student> students = studentDAO.getAllStudents();

        request.setAttribute("examList", exams);
        request.setAttribute("studentList", students);
        request.getRequestDispatcher("gradebook.jsp").forward(request, response);
    }

    // doPost to save marks would go here (omitted for brevity but structure is
    // ready)
}
