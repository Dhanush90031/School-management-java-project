<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if(session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Attendance Report</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="css/styles.css" rel="stylesheet">
                <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
            </head>

            <body>
                <div class="container mt-5">
                    <h2>Attendance Report</h2>
                    <a href="admin_dashboard.jsp" class="btn btn-secondary mb-3">Back</a>

                    <div class="row">
                        <div class="col-md-6">
                            <div class="card">
                                <div class="card-header">Overall Attendance Stats</div>
                                <div class="card-body">
                                    <canvas id="attendanceChart"></canvas>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="card">
                                <div class="card-header">Summary</div>
                                <div class="card-body">
                                    <ul>
                                        <li>Present: ${stats['Present'] != null ? stats['Present'] : 0}</li>
                                        <li>Absent: ${stats['Absent'] != null ? stats['Absent'] : 0}</li>
                                        <li>Late: ${stats['Late'] != null ? stats['Late'] : 0}</li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <script>
                    const ctx = document.getElementById('attendanceChart').getContext('2d');
                    const myChart = new Chart(ctx, {
                        type: 'pie',
                        data: {
                            labels: ['Present', 'Absent', 'Late'],
                            datasets: [{
                                label: '# of Votes',
                                data: [
                                    ${ stats['Present'] != null ? stats['Present'] : 0 },
                                    ${ stats['Absent'] != null ? stats['Absent'] : 0 },
                                    ${ stats['Late'] != null ? stats['Late'] : 0 }
                                ],
                                backgroundColor: [
                                    'rgba(75, 192, 192, 0.2)',
                                    'rgba(255, 99, 132, 0.2)',
                                    'rgba(255, 206, 86, 0.2)'
                                ],
                                borderColor: [
                                    'rgba(75, 192, 192, 1)',
                                    'rgba(255, 99, 132, 1)',
                                    'rgba(255, 206, 86, 1)'
                                ],
                                borderWidth: 1
                            }]
                        }
                    });
                </script>
            </body>

            </html>