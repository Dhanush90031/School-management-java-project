package com.smartschool.controller;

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

@WebServlet("/students")
public class StudentServlet extends HttpServlet {
    private StudentDAO studentDAO;

    public void init() {
        studentDAO = new StudentDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Student> students = studentDAO.getAllStudents();
        request.setAttribute("studentList", students);
        request.getRequestDispatcher("student_list.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            Student s = new Student();
            s.setName(request.getParameter("name"));
            s.setRollNo(request.getParameter("roll_no"));
            s.setClassId(Integer.parseInt(request.getParameter("class_id")));
            s.setSection(request.getParameter("section")); // In real app, section comes from class
            s.setDob(Date.valueOf(request.getParameter("dob")));
            s.setGender(request.getParameter("gender"));
            s.setContact(request.getParameter("contact"));
            s.setAddress(request.getParameter("address"));

            studentDAO.addStudent(s);
        }
        response.sendRedirect("students");
    }
}
