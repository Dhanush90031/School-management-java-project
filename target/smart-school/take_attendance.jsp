<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if(session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Take Attendance - Smart School</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="css/styles.css" rel="stylesheet">
            </head>

            <body>

                <div class="container mt-5">
                    <h2 class="mb-4">Take Attendance</h2>
                    <a href="teacher_dashboard.jsp" class="btn btn-secondary mb-3">&larr; Back to Dashboard</a>

                    <div class="card">
                        <div class="card-body">
                            <form action="attendance" method="post">
                                <div class="mb-3">
                                    <label>Select Date</label>
                                    <input type="date" name="date" class="form-control" required
                                        style="max-width: 200px;">
                                </div>

                                <table class="table table-bordered">
                                    <thead>
                                        <tr>
                                            <th>Roll No</th>
                                            <th>Student Name</th>
                                            <th>Status</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="student" items="${studentList}">
                                            <tr>
                                                <td>${student.rollNo}</td>
                                                <td>${student.name}</td>
                                                <td>
                                                    <input type="hidden" name="studentIds" value="${student.id}">
                                                    <div class="form-check form-check-inline">
                                                        <input class="form-check-input" type="radio"
                                                            name="status_${student.id}" value="Present" checked>
                                                        <label class="form-check-label text-success">Present</label>
                                                    </div>
                                                    <div class="form-check form-check-inline">
                                                        <input class="form-check-input" type="radio"
                                                            name="status_${student.id}" value="Absent">
                                                        <label class="form-check-label text-danger">Absent</label>
                                                    </div>
                                                    <div class="form-check form-check-inline">
                                                        <input class="form-check-input" type="radio"
                                                            name="status_${student.id}" value="Late">
                                                        <label class="form-check-label text-warning">Late</label>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                                <div class="text-end">
                                    <button type="submit" class="btn btn-primary btn-lg">Submit Attendance</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>

            </body>

            </html>