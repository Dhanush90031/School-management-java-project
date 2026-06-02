<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if(session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Exams & Results - Smart School</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="css/styles.css" rel="stylesheet">
            </head>

            <body>

                <div class="container mt-5">
                    <h2 class="mb-4">Exams & Results Management</h2>
                    <a href="admin_dashboard.jsp" class="btn btn-secondary mb-3">&larr; Back to Dashboard</a>

                    <div class="card mb-4">
                        <div class="card-header bg-primary text-white">Schedule New Exam</div>
                        <div class="card-body">
                            <form action="exams" method="post">
                                <input type="hidden" name="action" value="add">
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label>Exam Name</label>
                                        <input type="text" name="exam_name" class="form-control" required>
                                    </div>
                                    <div class="col-md-3 mb-3">
                                        <label>Start Date</label>
                                        <input type="date" name="start_date" class="form-control" required>
                                    </div>
                                    <div class="col-md-3 mb-3">
                                        <label>End Date</label>
                                        <input type="date" name="end_date" class="form-control" required>
                                    </div>
                                    <div class="col-md-12 mb-3">
                                        <label>Class ID</label>
                                        <input type="number" name="class_id" class="form-control" required>
                                    </div>
                                </div>
                                <button type="submit" class="btn btn-success">Create Schedule</button>
                            </form>
                        </div>
                    </div>

                    <div class="card">
                        <div class="card-header">Exam Schedules</div>
                        <div class="card-body">
                            <table class="table table-striped">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Exam Name</th>
                                        <th>Start Date</th>
                                        <th>End Date</th>
                                        <th>Class ID</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="exam" items="${examList}">
                                        <tr>
                                            <td>${exam.id}</td>
                                            <td>${exam.examName}</td>
                                            <td>${exam.startDate}</td>
                                            <td>${exam.endDate}</td>
                                            <td>${exam.classId}</td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

            </body>

            </html>