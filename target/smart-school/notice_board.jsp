<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% // Notices can be viewed as Guest too? Let's restrict to logged in. if(session.getAttribute("user")==null) {
            response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Notice Board - Smart School</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="css/styles.css" rel="stylesheet">
            </head>

            <body>

                <div class="container mt-5">
                    <h2 class="mb-4">Notice Board</h2>
                    <a href="admin_dashboard.jsp" class="btn btn-secondary mb-3">&larr; Back to Dashboard</a>

                    <div class="card mb-4">
                        <div class="card-header bg-primary text-white">Post New Notice</div>
                        <div class="card-body">
                            <form action="notices" method="post">
                                <input type="hidden" name="action" value="add">
                                <div class="mb-3">
                                    <label>Title</label>
                                    <input type="text" name="title" class="form-control" required>
                                </div>
                                <div class="mb-3">
                                    <label>Message</label>
                                    <textarea name="message" class="form-control" rows="3" required></textarea>
                                </div>
                                <div class="mb-3">
                                    <label>Target Audience</label>
                                    <select name="target_audience" class="form-control">
                                        <option value="All">All</option>
                                        <option value="Students">Students</option>
                                        <option value="Teachers">Teachers</option>
                                    </select>
                                </div>
                                <button type="submit" class="btn btn-success">Post Notice</button>
                            </form>
                        </div>
                    </div>

                    <div class="card">
                        <div class="card-header">Latest Notices</div>
                        <div class="card-body">
                            <c:forEach var="notice" items="${noticeList}">
                                <div class="alert alert-info">
                                    <h5>${notice.title} <span
                                            class="badge bg-secondary float-end">${notice.postedDate}</span></h5>
                                    <p>${notice.message}</p>
                                    <small class="text-muted">Target: ${notice.targetAudience}</small>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </div>

            </body>

            </html>