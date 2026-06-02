<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if(session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Leave Application</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="css/styles.css" rel="stylesheet">
            </head>

            <body>
                <div class="container mt-5">
                    <h2>Apply for Leave</h2>
                    <a href="teacher_dashboard.jsp" class="btn btn-secondary mb-3">Back</a>

                    <div class="card mb-3">
                        <div class="card-body">
                            <form action="leaves" method="post">
                                <input type="hidden" name="action" value="add">
                                <div class="row">
                                    <div class="col-md-6"><label>Start Date</label><input type="date" name="start_date"
                                            class="form-control" required></div>
                                    <div class="col-md-6"><label>End Date</label><input type="date" name="end_date"
                                            class="form-control" required></div>
                                    <div class="col-md-12 mt-2"><textarea name="reason" placeholder="Reason for leave"
                                            class="form-control" required></textarea></div>
                                </div>
                                <button class="btn btn-warning mt-2">Apply</button>
                            </form>
                        </div>
                    </div>

                    <table class="table table-bordered bg-white">
                        <tr>
                            <th>Reason</th>
                            <th>Start</th>
                            <th>End</th>
                            <th>Status</th>
                        </tr>
                        <c:forEach var="l" items="${leaveList}">
                            <tr>
                                <td>${l.reason}</td>
                                <td>${l.startDate}</td>
                                <td>${l.endDate}</td>
                                <td><span class="badge bg-secondary">${l.status}</span></td>
                            </tr>
                        </c:forEach>
                    </table>
                </div>
            </body>

            </html>