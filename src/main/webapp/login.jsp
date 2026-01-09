<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>NexaTrack ERP | Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Inter', sans-serif; background-color: #f8f9fc; height: 100vh; display: flex; align-items: center; justify-content: center; }
        .login-container { display: flex; width: 850px; height: 500px; box-shadow: 0 15px 35px rgba(0,0,0,0.1); border-radius: 15px; overflow: hidden; }
        .login-brand { background: #212529; color: white; width: 40%; padding: 40px; display: flex; flex-column; justify-content: center; }
        .login-form-section { background: white; width: 60%; padding: 60px; }
        .btn-primary { background: #0d6efd; border: none; padding: 12px; font-weight: 600; }
        .form-control { padding: 12px; border-radius: 8px; background-color: #f8f9fa; }
    </style>
</head>
<body>

    <div class="login-container">
        <div class="login-brand d-flex flex-column justify-content-center text-center">
            <h2 class="fw-bold mb-3 text-info">NexaTrack ERP</h2>
            <p class="text-white-50">Secure Inventory & Order Management System</p>
        </div>

        <div class="login-form-section">
            <h3 class="fw-bold mb-4">Welcome Back</h3>
            
            <% if("1".equals(request.getParameter("error"))) { %>
                <div class="alert alert-danger py-2 small border-0">Invalid credentials. Please try again.</div>
            <% } %>

            <form action="login" method="post">
                <div class="mb-3">
                    <label class="form-label small fw-bold">Username</label>
                    <input type="text" name="username" class="form-control" placeholder="Enter username" required>
                </div>
                <div class="mb-4">
                    <label class="form-label small fw-bold">Password</label>
                    <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                </div>
                <button type="submit" class="btn btn-primary w-100 mb-3">Sign In</button>
            </form>
            <p class="text-center small text-muted">New user? <a href="register.jsp" class="text-decoration-none">Create account</a></p>
        </div>
    </div>

</body>
</html>