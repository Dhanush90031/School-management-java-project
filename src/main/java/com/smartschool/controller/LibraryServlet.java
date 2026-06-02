package com.smartschool.controller;

import com.smartschool.dao.LibraryDAO;
import com.smartschool.model.Book;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/library")
public class LibraryServlet extends HttpServlet {
    private LibraryDAO libraryDAO;

    public void init() {
        libraryDAO = new LibraryDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Book> list = libraryDAO.getAllBooks();
        request.setAttribute("bookList", list);
        request.getRequestDispatcher("library.jsp").forward(request, response);
    }
}
