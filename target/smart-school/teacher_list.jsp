<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Teacher Management - Smart School</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
            <link href="css/styles.css" rel="stylesheet">
        </head>

        <body>
            <div class="container mt-5">
                <h2 class="mb-4">Teacher Management</h2>
                <a href="admin_dashboard.jsp" class="btn btn-secondary mb-3">&larr; Back to Dashboard</a>

                <div class="card mb-4">
                    <div class="card-header bg-primary text-white">Add New Teacher</div>
                    <div class="card-body">
                        <form action="teachers" method="post">
                            <input type="hidden" name="action" value="add">
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label>Name</label>
                                    <input type="text" name="name" class="form-control" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label>Email</label>
                                    <input type="email" name="email" class="form-control" required>
                                </div>
                                <div class="col-md-4 mb-3">
                                    <label>Specialty</label>
                                    <input type="text" name="subject" class="form-control" required>
                                </div>
                                <div class="col-md-4 mb-3">
                                    <label>Contact</label>
                                    <input type="text" name="contact" class="form-control" required>
                                </div>
                                <div class="col-md-4 mb-3">
                                    <label>Qualification</label>
                                    <input type="text" name="qualification" class="form-control" required>
                                </div>
                            </div>
                            <button type="submit" class="btn btn-success">Add Teacher</button>
                        </form>
                    </div>
                </div>

                <div class="card">
                    <div class="card-header">Teacher List</div>
                    <div class="card-body">
                        <table class="table table-striped">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Email</th>
                                    <th>Specialty</th>
                                    <th>Contact</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="teacher" items="${teacherList}">
                                    <tr>
                                        <td>${teacher.id}</td>
                                        <td>${teacher.name}</td>
                                        <td>${teacher.email}</td>
                                        <td>${teacher.subjectSpecialty}</td>
                                        <td>${teacher.contact}</td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </body>

        </html>