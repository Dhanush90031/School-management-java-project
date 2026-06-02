<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if(session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Student Management - Smart School</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="css/styles.css" rel="stylesheet">
            </head>

            <body>

                <div class="container mt-5">
                    <h2 class="mb-4">Student Management</h2>
                    <a href="admin_dashboard.jsp" class="btn btn-secondary mb-3">&larr; Back to Dashboard</a>

                    <div class="card mb-4">
                        <div class="card-header bg-primary text-white">Add New Student</div>
                        <div class="card-body">
                            <form action="students" method="post">
                                <input type="hidden" name="action" value="add">
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label>Name</label>
                                        <input type="text" name="name" class="form-control" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label>Roll Number</label>
                                        <input type="text" name="roll_no" class="form-control" required>
                                    </div>
                                    <div class="col-md-4 mb-3">
                                        <label>Class ID (Dummy)</label>
                                        <input type="number" name="class_id" class="form-control" value="1" required>
                                    </div>
                                    <div class="col-md-4 mb-3">
                                        <label>Section</label>
                                        <select name="section" class="form-control">
                                            <option value="A">A</option>
                                            <option value="B">B</option>
                                        </select>
                                    </div>
                                    <div class="col-md-4 mb-3">
                                        <label>Date of Birth</label>
                                        <input type="date" name="dob" class="form-control" required>
                                    </div>
                                    <div class="col-md-4 mb-3">
                                        <label>Gender</label>
                                        <select name="gender" class="form-control">
                                            <option value="Male">Male</option>
                                            <option value="Female">Female</option>
                                        </select>
                                    </div>
                                    <div class="col-md-4 mb-3">
                                        <label>Contact</label>
                                        <input type="text" name="contact" class="form-control" required>
                                    </div>
                                    <div class="col-md-12 mb-3">
                                        <label>Address</label>
                                        <textarea name="address" class="form-control"></textarea>
                                    </div>
                                </div>
                                <button type="submit" class="btn btn-success">Add Student</button>
                            </form>
                        </div>
                    </div>

                    <div class="card">
                        <div class="card-header">Student List</div>
                        <div class="card-body">
                            <table class="table table-striped">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Name</th>
                                        <th>Roll No</th>
                                        <th>Section</th>
                                        <th>Contact</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="student" items="${studentList}">
                                        <tr>
                                            <td>${student.id}</td>
                                            <td>${student.name}</td>
                                            <td>${student.rollNo}</td>
                                            <td>${student.section}</td>
                                            <td>${student.contact}</td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

            </body>

            </html>