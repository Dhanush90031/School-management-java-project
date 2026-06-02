<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if(session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Student Directory</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="css/styles.css" rel="stylesheet">
            </head>

            <body>
                <div class="container mt-5">
                    <h2>Student Directory</h2>
                    <a href="teacher_dashboard.jsp" class="btn btn-secondary mb-3">Back</a>

                    <div class="row">
                        <c:forEach var="s" items="${studentList}">
                            <div class="col-md-4 mb-4">
                                <div class="card h-100">
                                    <div class="card-body text-center">
                                        <img src="https://via.placeholder.com/100" class="rounded-circle mb-3"
                                            alt="Student">
                                        <h5>${s.name}</h5>
                                        <p class="text-muted">Class: ${s.classId} | Roll: ${s.rollNo}</p>
                                        <p>${s.contact}</p>
                                        <button class="btn btn-sm btn-outline-primary">View Profile</button>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </body>

            </html>