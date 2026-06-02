<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if(session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Subject Management - Smart School</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="css/styles.css" rel="stylesheet">
            </head>

            <body>

                <div class="container mt-5">
                    <h2 class="mb-4">Subject Management</h2>
                    <a href="admin_dashboard.jsp" class="btn btn-secondary mb-3">&larr; Back to Dashboard</a>

                    <div class="card mb-4">
                        <div class="card-header bg-primary text-white">Add New Subject</div>
                        <div class="card-body">
                            <form action="subjects" method="post">
                                <input type="hidden" name="action" value="add">
                                <div class="row">
                                    <div class="col-md-4 mb-3">
                                        <label>Subject Name</label>
                                        <input type="text" name="subject_name" class="form-control" required>
                                    </div>
                                    <div class="col-md-4 mb-3">
                                        <label>Class ID</label>
                                        <input type="number" name="class_id" class="form-control" required>
                                    </div>
                                    <div class="col-md-4 mb-3">
                                        <label>Teacher ID</label>
                                        <input type="number" name="teacher_id" class="form-control" required>
                                    </div>
                                </div>
                                <button type="submit" class="btn btn-success">Assign Subject</button>
                            </form>
                        </div>
                    </div>

                    <div class="card">
                        <div class="card-header">Subject Assignments</div>
                        <div class="card-body">
                            <table class="table table-striped">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Subject</th>
                                        <th>Class ID</th>
                                        <th>Teacher ID</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="sub" items="${subjectList}">
                                        <tr>
                                            <td>${sub.id}</td>
                                            <td>${sub.subjectName}</td>
                                            <td>${sub.classId}</td>
                                            <td>${sub.teacherId}</td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

            </body>

            </html>