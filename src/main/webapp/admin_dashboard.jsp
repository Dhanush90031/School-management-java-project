<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if(session.getAttribute("user")==null ||
            !"ADMIN".equals(((com.smartschool.model.User)session.getAttribute("user")).getRole())) {
            response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Admin Dashboard - Smart School</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
                <link href="css/styles.css" rel="stylesheet">
            </head>

            <body>

                <!-- Sidebar -->
                <div class="sidebar">
                    <div class="text-center mb-4">
                        <h4>Smart School</h4>
                        <small>Admin Panel</small>
                    </div>
                    <a href="admin_dashboard.jsp" class="active"><i class="fas fa-home me-2"></i> Dashboard</a>
                    <a href="students"><i class="fas fa-user-graduate me-2"></i> Students</a>
                    <a href="teachers"><i class="fas fa-chalkboard-teacher me-2"></i> Teachers</a>
                    <a href="classes"><i class="fas fa-school me-2"></i> Classes</a>
                    <a href="fees"><i class="fas fa-money-bill-wave me-2"></i> Fees</a>
                    <a href="logout"><i class="fas fa-sign-out-alt me-2"></i> Logout</a>
                </div>

                <!-- Main Content -->
                <div class="main-content">
                    <div class="container-fluid">
                        <h2 class="mb-4">Admin Dashboard</h2>

                        <div class="row mb-4">
                            <div class="col-md-3">
                                <div class="stat-card bg-blue">
                                    <h3>1500</h3>
                                    <p>Total Students</p>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="stat-card bg-green">
                                    <h3>85</h3>
                                    <p>Teachers</p>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="stat-card bg-orange">
                                    <h3>42</h3>
                                    <p>Classes</p>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="stat-card bg-red">
                                    <h3>$50k</h3>
                                    <p>Fees Collected</p>
                                </div>
                            </div>
                        </div>

                        <h4 class="mb-3">Quick Actions (10 Use Cases)</h4>
                        <div class="row">
                            <!-- Use Case 1: Student Admission -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-user-plus card-icon"></i>
                                    <h5>Student Admission</h5>
                                    <a href="students" class="btn btn-sm btn-outline-primary mt-2">Manage</a>
                                </div>
                            </div>

                            <!-- Use Case 2: Teacher Management -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-chalkboard-teacher card-icon"></i>
                                    <h5>Teacher Mgmt</h5>
                                    <a href="teachers" class="btn btn-sm btn-outline-primary mt-2">Manage</a>
                                </div>
                            </div>

                            <!-- Use Case 3: Class Management -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-layer-group card-icon"></i>
                                    <h5>Classes</h5>
                                    <a href="classes" class="btn btn-sm btn-outline-primary mt-2">Manage</a>
                                </div>
                            </div>

                            <!-- Use Case 4: Subject Management -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-book card-icon"></i>
                                    <h5>Subjects</h5>
                                    <a href="subjects" class="btn btn-sm btn-outline-primary mt-2">Manage</a>
                                </div>
                            </div>

                            <!-- Use Case 5: Fee Management -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-file-invoice-dollar card-icon"></i>
                                    <h5>Fee Management</h5>
                                    <a href="fees" class="btn btn-sm btn-outline-primary mt-2">Manage</a>
                                </div>
                            </div>

                            <!-- Use Case 6: Timetable -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-calendar-alt card-icon"></i>
                                    <h5>Timetable</h5>
                                    <a href="timetables" class="btn btn-sm btn-outline-primary mt-2">Manage</a>
                                </div>
                            </div>

                            <!-- Use Case 7: Attendance Reports -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-clipboard-list card-icon"></i>
                                    <h5>Attendance</h5>
                                    <a href="attendance?type=report"
                                        class="btn btn-sm btn-outline-primary mt-2">View</a>
                                </div>
                            </div>

                            <!-- Use Case 8: Exams & Results -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-poll card-icon"></i>
                                    <h5>Exams & Results</h5>
                                    <a href="exams" class="btn btn-sm btn-outline-primary mt-2">Manage</a>
                                </div>
                            </div>

                            <!-- Use Case 9: Notice Board -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-bullhorn card-icon"></i>
                                    <h5>Notice Board</h5>
                                    <a href="notices" class="btn btn-sm btn-outline-primary mt-2">Post</a>
                                </div>
                            </div>

                            <!-- Use Case 10: System Settings -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-cogs card-icon"></i>
                                    <h5>Settings</h5>
                                    <a href="settings.jsp" class="btn btn-sm btn-outline-primary mt-2">Configure</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </body>

            </html>