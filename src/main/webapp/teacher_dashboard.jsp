<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if(session.getAttribute("user")==null ||
            !"TEACHER".equals(((com.smartschool.model.User)session.getAttribute("user")).getRole())) {
            response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Teacher Dashboard - Smart School</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
                <link href="css/styles.css" rel="stylesheet">
            </head>

            <body>

                <!-- Sidebar -->
                <div class="sidebar">
                    <div class="text-center mb-4">
                        <h4>Smart School</h4>
                        <small>Teacher Panel</small>
                    </div>
                    <a href="teacher_dashboard.jsp" class="active"><i class="fas fa-home me-2"></i> Dashboard</a>
                    <a href="my-classes"><i class="fas fa-chalkboard me-2"></i> My Classes</a>
                    <a href="attendance"><i class="fas fa-user-check me-2"></i> Attendance</a>
                    <a href="gradebook"><i class="fas fa-marker me-2"></i> Gradebook</a>
                    <a href="logout"><i class="fas fa-sign-out-alt me-2"></i> Logout</a>
                </div>

                <!-- Main Content -->
                <div class="main-content">
                    <div class="container-fluid">
                        <h2 class="mb-4">Welcome, Teacher</h2>

                        <h4 class="mb-3">My Tools (10 Use Cases)</h4>

                        <div class="row">
                            <!-- Use Case 1: My Classes -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-users card-icon"></i>
                                    <h5>My Classes</h5>
                                    <a href="my-classes" class="btn btn-sm btn-outline-primary mt-2">View</a>
                                </div>
                            </div>

                            <!-- Use Case 2: Take Attendance -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-tasks card-icon"></i>
                                    <h5>Take Attendance</h5>
                                    <a href="attendance" class="btn btn-sm btn-outline-primary mt-2">Start</a>
                                </div>
                            </div>

                            <!-- Use Case 3: Gradebook -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-star card-icon"></i>
                                    <h5>Gradebook</h5>
                                    <a href="gradebook" class="btn btn-sm btn-outline-primary mt-2">Enter Marks</a>
                                </div>
                            </div>

                            <!-- Use Case 4: Class Routine -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-clock card-icon"></i>
                                    <h5>My Routine</h5>
                                    <a href="teacher_routine.jsp" class="btn btn-sm btn-outline-primary mt-2">View</a>
                                </div>
                            </div>

                            <!-- Use Case 5: Syllabus -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-list-alt card-icon"></i>
                                    <h5>Syllabus</h5>
                                    <a href="syllabus" class="btn btn-sm btn-outline-primary mt-2">Update</a>
                                </div>
                            </div>

                            <!-- Use Case 6: Assignments -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-laptop-code card-icon"></i>
                                    <h5>Assignments</h5>
                                    <a href="assignments" class="btn btn-sm btn-outline-primary mt-2">Manage</a>
                                </div>
                            </div>

                            <!-- Use Case 7: Student Directory -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-address-book card-icon"></i>
                                    <h5>Students</h5>
                                    <a href="student-directory" class="btn btn-sm btn-outline-primary mt-2">Lookup</a>
                                </div>
                            </div>

                            <!-- Use Case 8: Leave Application -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-envelope-open-text card-icon"></i>
                                    <h5>Apply Leave</h5>
                                    <a href="leaves" class="btn btn-sm btn-outline-primary mt-2">Apply</a>
                                </div>
                            </div>

                            <!-- Use Case 9: Library -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-book-reader card-icon"></i>
                                    <h5>Library</h5>
                                    <a href="library" class="btn btn-sm btn-outline-primary mt-2">Search</a>
                                </div>
                            </div>

                            <!-- Use Case 10: My Profile -->
                            <div class="col-md-4 col-lg-3">
                                <div class="card card-custom p-4 text-center">
                                    <i class="fas fa-id-card card-icon"></i>
                                    <h5>Profile</h5>
                                    <a href="profile.jsp" class="btn btn-sm btn-outline-primary mt-2">Edit</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </body>

            </html>