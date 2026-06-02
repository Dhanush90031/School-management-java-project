<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if(session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>My Classes - Smart School</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="css/styles.css" rel="stylesheet">
            </head>

            <body>

                <div class="container mt-5">
                    <h2 class="mb-4">My Assigned Classes</h2>
                    <a href="teacher_dashboard.jsp" class="btn btn-secondary mb-3">&larr; Back to Dashboard</a>

                    <div class="row">
                        <c:if test="${empty classList}">
                            <div class="col-12">
                                <div class="alert alert-info">No classes assigned to you yet.</div>
                            </div>
                        </c:if>

                        <c:forEach var="cls" items="${classList}">
                            <div class="col-md-4">
                                <div class="card card-custom p-3 bg-white">
                                    <div class="card-body">
                                        <h5 class="card-title text-primary">Class: ${cls.className}</h5>
                                        <h6 class="card-subtitle mb-2 text-muted">Section: ${cls.section}</h6>
                                        <p class="card-text">Manage students, attendance, and more for this class.</p>
                                        <a href="#" class="btn btn-primary btn-sm">View Details</a>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>

            </body>

            </html>