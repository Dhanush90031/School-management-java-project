<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if(session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>My Routine</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="css/styles.css" rel="stylesheet">
            </head>

            <body>
                <div class="container mt-5">
                    <h2>My Routine</h2>
                    <a href="teacher_dashboard.jsp" class="btn btn-secondary mb-3">Back</a>

                    <div class="alert alert-info">
                        Displaying routine for current semester.
                    </div>

                    <table class="table table-bordered bg-white">
                        <thead>
                            <tr>
                                <th>Day</th>
                                <th>Time</th>
                                <th>Subject</th>
                                <th>Class</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>Monday</td>
                                <td>09:00 - 10:00</td>
                                <td>Mathematics</td>
                                <td>Class 10-A</td>
                            </tr>
                            <tr>
                                <td>Monday</td>
                                <td>10:00 - 11:00</td>
                                <td>Physics</td>
                                <td>Class 9-B</td>
                            </tr>
                            <tr>
                                <td>Tuesday</td>
                                <td>09:00 - 10:00</td>
                                <td>Mathematics</td>
                                <td>Class 10-A</td>
                            </tr>
                            <!-- Dynamic data would come from TimetableDAO filtering by Teacher ID -->
                        </tbody>
                    </table>
                </div>
            </body>

            </html>