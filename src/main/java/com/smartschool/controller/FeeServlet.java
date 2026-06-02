package com.smartschool.controller;

import com.smartschool.dao.FeeDAO;
import com.smartschool.model.Fee;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/fees")
public class FeeServlet extends HttpServlet {
    private FeeDAO feeDAO;

    public void init() {
        feeDAO = new FeeDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Fee> fees = feeDAO.getAllFees();
        request.setAttribute("feeList", fees);
        request.getRequestDispatcher("fee_list.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            Fee f = new Fee();
            f.setStudentId(Integer.parseInt(request.getParameter("student_id")));
            f.setAmount(Double.parseDouble(request.getParameter("amount")));
            f.setStatus(request.getParameter("status"));
            f.setDueDate(Date.valueOf(request.getParameter("due_date")));
            feeDAO.addFee(f);
        }
        response.sendRedirect("fees");
    }
}
