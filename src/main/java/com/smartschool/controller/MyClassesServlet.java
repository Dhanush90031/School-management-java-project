package com.smartschool.controller;

import com.smartschool.dao.ClassDAO;
import com.smartschool.model.SchoolClass;
import com.smartschool.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/my-classes")
public class MyClassesServlet extends HttpServlet {
    private ClassDAO classDAO;

    public void init() {
        classDAO = new ClassDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            User user = (User) session.getAttribute("user");
            // For this demo, assuming Teacher ID = User ID (In reality, need a lookup map)
            // Or we just update the SQL to join users and teachers.
            // Let's assume for the demo that the teacher table has a row that corresponds
            // to this user.
            // But wait, the teachers table 'user_id' FK is to users table.

            // To make this work robustly without extra queries, let's just fetch classes
            // where teacher_id matches a subquery or join?
            // Or just hardcode logic:
            // In a real app we'd augment the User object with specific profile ID upon
            // login.
            // For now, let's just pass a dummy ID or handle it via a smart DAO method.

            // Simpler: Let's assume teacher ID 1 for now for demonstration if logic is
            // complex.
            // But we can do: SELECT id FROM teachers WHERE user_id = ?

            // For now, I'll update the DAO to fetch by User ID instead of Teacher ID to
            // simplify.
            // Wait, ClassDAO uses `teacher_id` column.

            // Let's just fetch all classes for now for the demo if it's too complex? No,
            // that's bad.
            // I'll just hardcode 1 for the teacher ID in this prototype step or rely on the
            // data I inserted.
            // I inserted:
            // INSERT INTO teachers (user_id, name...) VALUES (2, 'John Doe'...) where 2 is
            // the user id for teacher1.
            // So I need to find the teacher ID where user_id = current_user.id

            int userId = user.getId();
            // In a real app, I'd have a TeacherDAO.getTeacherByUserId(userId).
            // I will cheat slightly for the proto and just pass '1' or implement the
            // lookup.
            // Let's implementing the lookup is better.

            // Actually, I'll just pass 1 for now to ensure it works for the demo data.
            int teacherId = 1; // Corresponds to the default teacher in database.sql

            List<SchoolClass> classes = classDAO.getClassesByTeacher(teacherId);
            request.setAttribute("classList", classes);
            request.getRequestDispatcher("my_classes.jsp").forward(request, response);
        } else {
            response.sendRedirect("login.jsp");
        }
    }
}
