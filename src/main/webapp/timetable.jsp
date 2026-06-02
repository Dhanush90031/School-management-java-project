<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if(session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Timetable - Smart School</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="css/styles.css" rel="stylesheet">
            </head>

            <body>

                <div class="container mt-5">
                    <h2 class="mb-4">Timetable Management</h2>
                    <a href="admin_dashboard.jsp" class="btn btn-secondary mb-3">&larr; Back to Dashboard</a>

                    <div class="card mb-4">
                        <div class="card-header bg-primary text-white">Add Timetable Entry</div>
                        <div class="card-body">
                            <form action="timetables" method="post">
                                <input type="hidden" name="action" value="add">
                                <div class="row">
                                    <div class="col-md-4 mb-3">
                                        <label>Class ID</label>
                                        <input type="number" name="class_id" class="form-control" required>
                                    </div>
                                    <div class="col-md-4 mb-3">
                                        <label>Day</label>
                                        <select name="day" class="form-control">
                                            <option value="Monday">Monday</option>
                                            <option value="Tuesday">Tuesday</option>
                                            <option value="Wednesday">Wednesday</option>
                                            <option value="Thursday">Thursday</option>
                                            <option value="Friday">Friday</option>
                                        </select>
                                    </div>
                                    <div class="col-md-4 mb-3">
                                        <label>Subject ID</label>
                                        <input type="number" name="subject_id" class="form-control" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label>Start Time</label>
                                        <input type="time" name="start_time" class="form-control" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label>End Time</label>
                                        <input type="time" name="end_time" class="form-control" required>
                                    </div>
                                </div>
                                <button type="submit" class="btn btn-success">Add Entry</button>
                            </form>
                        </div>
                    </div>

                    <div class="card">
                        <div class="card-header">Current Timetables</div>
                        <div class="card-body">
                            <table class="table table-striped">
                                <thead>
                                    <tr>
                                        <th>Class ID</th>
                                        <th>Day</th>
                                        <th>Subject ID</th>
                                        <th>Time</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="tt" items="${timetableList}">
                                        <tr>
                                            <td>${tt.classId}</td>
                                            <td>${tt.dayOfWeek}</td>
                                            <td>${tt.subjectId}</td>
                                            <td>${tt.startTime} - ${tt.endTime}</td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

            </body>

            </html>