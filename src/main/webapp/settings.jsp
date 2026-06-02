<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <% if(session.getAttribute("user")==null) { response.sendRedirect("login.jsp"); return; } %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Settings</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
            <link href="css/styles.css" rel="stylesheet">
        </head>

        <body>
            <div class="container mt-5">
                <h2>System Settings</h2>
                <a href="admin_dashboard.jsp" class="btn btn-secondary mb-3">Back</a>

                <div class="card">
                    <div class="card-body">
                        <form>
                            <div class="mb-3">
                                <label>School Name</label>
                                <input type="text" class="form-control" value="Smart School">
                            </div>
                            <div class="mb-3">
                                <label>Academic Year</label>
                                <input type="text" class="form-control" value="2023-2024">
                            </div>
                            <div class="form-check form-switch mb-3">
                                <input class="form-check-input" type="checkbox" checked>
                                <label class="form-check-label">Enable Maintenance Mode</label>
                            </div>
                            <div class="form-check form-switch mb-3">
                                <input class="form-check-input" type="checkbox" checked>
                                <label class="form-check-label">Allow Student Login</label>
                            </div>
                            <button class="btn btn-primary">Save Settings</button>
                        </form>
                    </div>
                </div>
            </div>
        </body>

        </html>