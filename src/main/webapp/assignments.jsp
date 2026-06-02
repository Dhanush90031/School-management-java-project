<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if(session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Assignments</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="css/styles.css" rel="stylesheet">
            </head>

            <body>
                <div class="container mt-5">
                    <h2>Assignments</h2>
                    <a href="teacher_dashboard.jsp" class="btn btn-secondary mb-3">Back</a>

                    <div class="card mb-3">
                        <div class="card-body">
                            <form action="assignments" method="post">
                                <input type="hidden" name="action" value="add">
                                <div class="row">
                                    <div class="col-md-3"><input type="number" name="class_id" placeholder="Class ID"
                                            class="form-control" required></div>
                                    <div class="col-md-3"><input type="number" name="subject_id"
                                            placeholder="Subject ID" class="form-control" required></div>
                                    <div class="col-md-6"><input type="text" name="title" placeholder="Title"
                                            class="form-control" required></div>
                                    <div class="col-md-6 mt-2"><input type="date" name="deadline" class="form-control"
                                            required></div>
                                    <div class="col-md-12 mt-2"><textarea name="description" placeholder="Description"
                                            class="form-control"></textarea></div>
                                </div>
                                <button class="btn btn-primary mt-2">Post Assignment</button>
                            </form>
                        </div>
                    </div>

                    <table class="table table-bordered bg-white">
                        <tr>
                            <th>Title</th>
                            <th>Deadline</th>
                            <th>Class ID</th>
                        </tr>
                        <c:forEach var="a" items="${assignmentList}">
                            <tr>
                                <td>${a.title}</td>
                                <td>${a.deadline}</td>
                                <td>${a.classId}</td>
                            </tr>
                        </c:forEach>
                    </table>
                </div>
            </body>

            </html>