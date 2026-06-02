package com.smartschool.controller;

import com.smartschool.dao.NoticeDAO;
import com.smartschool.model.Notice;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/notices")
public class NoticeServlet extends HttpServlet {
    private NoticeDAO noticeDAO;

    public void init() {
        noticeDAO = new NoticeDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Notice> notices = noticeDAO.getAllNotices();
        request.setAttribute("noticeList", notices);
        request.getRequestDispatcher("notice_board.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            Notice n = new Notice();
            n.setTitle(request.getParameter("title"));
            n.setMessage(request.getParameter("message"));
            n.setPostedBy(1); // Dummy User ID
            n.setTargetAudience(request.getParameter("target_audience"));
            noticeDAO.addNotice(n);
        }
        response.sendRedirect("notices");
    }
}
