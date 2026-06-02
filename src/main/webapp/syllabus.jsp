<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if(session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Syllabus Management</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="css/styles.css" rel="stylesheet">
            </head>

            <body>
                <div class="container mt-5">
                    <h2>Syllabus Management</h2>
                    <a href="teacher_dashboard.jsp" class="btn btn-secondary mb-3">Back</a>

                    <div class="card mb-3">
                        <div class="card-body">
                            <form action="syllabus" method="post">
                                <input type="hidden" name="action" value="add">
                                <div class="row">
                                    <div class="col-md-3"><input type="number" name="class_id" placeholder="Class ID"
                                            class="form-control" required></div>
                                    <div class="col-md-3"><input type="number" name="subject_id"
                                            placeholder="Subject ID" class="form-control" required></div>
                                    <div class="col-md-6"><input type="text" name="topic" placeholder="Topic"
                                            class="form-control" required></div>
                                    <div class="col-md-12 mt-2"><textarea name="description" placeholder="Description"
                                            class="form-control"></textarea></div>
                                </div>
                                <button class="btn btn-success mt-2">Add Topic</button>
                            </form>
                        </div>
                    </div>

                    <table class="table table-bordered bg-white">
                        <tr>
                            <th>Topic</th>
                            <th>Description</th>
                            <th>Status</th>
                        </tr>
                        <c:forEach var="s" items="${syllabusList}">
                            <tr>
                                <td>${s.topic}</td>
                                <td>${s.description}</td>
                                <td>${s.status}</td>
                            </tr>
                        </c:forEach>
                    </table>
                </div>
            </body>

            </html>