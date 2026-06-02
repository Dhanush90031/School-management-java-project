package com.smartschool.controller;

import com.smartschool.dao.ClassDAO;
import com.smartschool.model.SchoolClass;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/classes")
public class ClassServlet extends HttpServlet {
    private ClassDAO classDAO;

    public void init() {
        classDAO = new ClassDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<SchoolClass> classes = classDAO.getAllClasses();
        request.setAttribute("classList", classes);
        request.getRequestDispatcher("class_list.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            SchoolClass c = new SchoolClass();
            c.setClassName(request.getParameter("class_name"));
            c.setSection(request.getParameter("section"));
            c.setTeacherId(Integer.parseInt(request.getParameter("teacher_id")));
            classDAO.addClass(c);
        }
        response.sendRedirect("classes");
    }
}
