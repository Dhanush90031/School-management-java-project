<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if(session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Gradebook</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="css/styles.css" rel="stylesheet">
            </head>

            <body>
                <div class="container mt-5">
                    <h2>Gradebook</h2>
                    <a href="teacher_dashboard.jsp" class="btn btn-secondary mb-3">Back</a>

                    <div class="card">
                        <div class="card-body">
                            <form>
                                <div class="row mb-3">
                                    <div class="col-md-4">
                                        <label>Select Exam</label>
                                        <select class="form-control">
                                            <c:forEach var="e" items="${examList}">
                                                <option value="${e.id}">${e.examName}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <div class="col-md-4">
                                        <label>Subject</label>
                                        <select class="form-control">
                                            <option>Math</option>
                                            <option>Science</option>
                                            <option>English</option>
                                        </select>
                                    </div>
                                </div>

                                <table class="table table-bordered">
                                    <thead>
                                        <tr>
                                            <th>Roll No</th>
                                            <th>Student Name</th>
                                            <th>Marks Obtained</th>
                                            <th>Total Marks</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="s" items="${studentList}">
                                            <tr>
                                                <td>${s.rollNo}</td>
                                                <td>${s.name}</td>
                                                <td><input type="number" class="form-control" name="marks_${s.id}"></td>
                                                <td><input type="number" class="form-control" value="100" readonly></td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                                <button class="btn btn-primary float-end">Save Marks</button>
                            </form>
                        </div>
                    </div>
                </div>
            </body>

            </html>