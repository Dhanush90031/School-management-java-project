<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <% if(session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>My Profile</title>
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="css/styles.css" rel="stylesheet">
            </head>

            <body>
                <div class="container mt-5">
                    <h2>My Profile</h2>
                    <a href="teacher_dashboard.jsp" class="btn btn-secondary mb-3">Back</a>

                    <div class="card">
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-4 text-center">
                                    <img src="https://via.placeholder.com/150" class="rounded-circle mb-3">
                                    <h4>${sessionScope.user.username}</h4>
                                    <span class="badge bg-primary">${sessionScope.user.role}</span>
                                </div>
                                <div class="col-md-8">
                                    <h4>About Me</h4>
                                    <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor
                                        incididunt ut labore et dolore magna aliqua.</p>
                                    <hr>
                                    <div class="row">
                                        <div class="col-md-6"><strong>Email:</strong> teacher@school.com</div>
                                        <div class="col-md-6"><strong>Phone:</strong> +123 456 7890</div>
                                        <div class="col-md-6 mt-2"><strong>Department:</strong> Science</div>
                                        <div class="col-md-6 mt-2"><strong>Joined:</strong> 2020</div>
                                    </div>
                                    <button class="btn btn-info mt-3">Edit Profile</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </body>

            </html>