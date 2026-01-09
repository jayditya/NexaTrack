<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>NexaTrack ERP | Register</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Inter', sans-serif; background-color: #f8f9fc; height: 100vh; display: flex; align-items: center; justify-content: center; }
        .reg-container { display: flex; width: 850px; height: 550px; box-shadow: 0 15px 35px rgba(0,0,0,0.1); border-radius: 15px; overflow: hidden; }
        .reg-brand { background: #212529; color: white; width: 40%; padding: 40px; display: flex; flex-column; justify-content: center; }
        .reg-form-section { background: white; width: 60%; padding: 50px; }
        .btn-success { padding: 12px; font-weight: 600; }
        .form-control { padding: 10px; background-color: #f8f9fa; }
    </style>
</head>
<body>

    <div class="reg-container">
        <div class="reg-brand d-flex flex-column justify-content-center text-center">
            <h2 class="fw-bold mb-3 text-info">JOIN US</h2>
            <p class="text-white-50">Create an account to start managing your enterprise data.</p>
        </div>

        <div class="reg-form-section">
            <h3 class="fw-bold mb-4">Create Account</h3>
            <form action="register" method="post">
                <div class="mb-3">
                    <label class="form-label small fw-bold">Full Name</label>
                    <input type="text" name="full_name" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label class="form-label small fw-bold">Username</label>
                    <input type="text" name="username" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label class="form-label small fw-bold">Password</label>
                    <input type="password" name="password" class="form-control" required>
                </div>
                <button type="submit" class="btn btn-dark w-100 mb-3">Register Now</button>
            </form>
            <p class="text-center small text-muted">Already have an account? <a href="login.jsp" class="text-decoration-none">Login</a></p>
        </div>
    </div>

</body>
</html>