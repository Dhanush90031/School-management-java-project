<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if(session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Class Management - Smart School</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="css/styles.css" rel="stylesheet">
            </head>

            <body>

                <div class="container mt-5">
                    <h2 class="mb-4">Class Management</h2>
                    <a href="admin_dashboard.jsp" class="btn btn-secondary mb-3">&larr; Back to Dashboard</a>

                    <div class="card mb-4">
                        <div class="card-header bg-primary text-white">Add New Class</div>
                        <div class="card-body">
                            <form action="classes" method="post">
                                <input type="hidden" name="action" value="add">
                                <div class="row">
                                    <div class="col-md-4 mb-3">
                                        <label>Class Name</label>
                                        <select name="class_name" class="form-control">
                                            <option value="Class 1">Class 1</option>
                                            <option value="Class 2">Class 2</option>
                                            <option value="Class 3">Class 3</option>
                                            <option value="Class 4">Class 4</option>
                                            <option value="Class 5">Class 5</option>
                                            <option value="Class 6">Class 6</option>
                                            <option value="Class 7">Class 7</option>
                                            <option value="Class 8">Class 8</option>
                                            <option value="Class 9">Class 9</option>
                                            <option value="Class 10">Class 10</option>
                                        </select>
                                    </div>
                                    <div class="col-md-4 mb-3">
                                        <label>Section</label>
                                        <select name="section" class="form-control">
                                            <option value="A">A</option>
                                            <option value="B">B</option>
                                            <option value="C">C</option>
                                        </select>
                                    </div>
                                    <div class="col-md-4 mb-3">
                                        <label>Class Teacher ID</label>
                                        <input type="number" name="teacher_id" class="form-control" required
                                            placeholder="Enter Teacher ID">
                                    </div>
                                </div>
                                <button type="submit" class="btn btn-success">Add Class</button>
                            </form>
                        </div>
                    </div>

                    <div class="card">
                        <div class="card-header">Class List</div>
                        <div class="card-body">
                            <table class="table table-striped">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Class Name</th>
                                        <th>Section</th>
                                        <th>Class Teacher ID</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="cls" items="${classList}">
                                        <tr>
                                            <td>${cls.id}</td>
                                            <td>${cls.className}</td>
                                            <td>${cls.section}</td>
                                            <td>${cls.teacherId}</td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

            </body>

            </html>