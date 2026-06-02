<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if(session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Fee Management - Smart School</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="css/styles.css" rel="stylesheet">
            </head>

            <body>

                <div class="container mt-5">
                    <h2 class="mb-4">Fee Management</h2>
                    <a href="admin_dashboard.jsp" class="btn btn-secondary mb-3">&larr; Back to Dashboard</a>

                    <div class="card mb-4">
                        <div class="card-header bg-primary text-white">Add Fee Record</div>
                        <div class="card-body">
                            <form action="fees" method="post">
                                <input type="hidden" name="action" value="add">
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label>Student ID</label>
                                        <input type="number" name="student_id" class="form-control" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label>Amount</label>
                                        <input type="number" step="0.01" name="amount" class="form-control" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label>Status</label>
                                        <select name="status" class="form-control">
                                            <option value="Pending">Pending</option>
                                            <option value="Paid">Paid</option>
                                            <option value="Overdue">Overdue</option>
                                        </select>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label>Due Date</label>
                                        <input type="date" name="due_date" class="form-control" required>
                                    </div>
                                </div>
                                <button type="submit" class="btn btn-success">Add Record</button>
                            </form>
                        </div>
                    </div>

                    <div class="card">
                        <div class="card-header">Fee Records</div>
                        <div class="card-body">
                            <table class="table table-striped">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Student ID</th>
                                        <th>Amount</th>
                                        <th>Status</th>
                                        <th>Due Date</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="fee" items="${feeList}">
                                        <tr>
                                            <td>${fee.id}</td>
                                            <td>${fee.studentId}</td>
                                            <td>$${fee.amount}</td>
                                            <td>
                                                <span
                                                    class="badge ${fee.status == 'Paid' ? 'bg-success' : 'bg-warning'}">
                                                    ${fee.status}
                                                </span>
                                            </td>
                                            <td>${fee.dueDate}</td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

            </body>

            </html>