<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Smart School - Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/styles.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container">
    <div class="login-container">
        <div class="text-center mb-4">
            <h2 class="text-primary fw-bold">Smart School</h2>
            <p class="text-muted">Management System</p>
        </div>
        
        <% if(request.getParameter("error") != null) { %>
            <div class="alert alert-danger">
                <%= request.getParameter("error") %>
            </div>
        <% } %>
        
        <form action="login" method="post">
            <div class="mb-3">
                <label class="form-label">Username</label>
                <input type="text" name="username" class="form-control" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" required>
            </div>
            <div class="d-grid">
                <button type="submit" class="btn btn-primary btn-lg">Login</button>
            </div>
        </form>
        
        <div class="mt-3 text-center">
            <small class="text-muted">Default Admin: admin / admin123</small><br>
            <small class="text-muted">Default Teacher: teacher1 / teacher123</small>
        </div>
    </div>
</div>

</body>
</html>
