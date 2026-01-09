<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>NexaTrack ERP | Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Inter', sans-serif; background-color: #f8f9fc; }
        .sidebar { height: 100vh; background: #212529; color: white; position: fixed; width: 240px; }
        .main-content { margin-left: 240px; padding: 40px; }
        .card { border: none; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
        .nav-link { color: #adb5bd; margin-bottom: 5px; }
        .nav-link.active { background: #343a40; color: white; border-radius: 5px; }
    </style>
</head>
<body>

    <div class="sidebar p-4">
        <h4 class="mb-5 fw-bold">NexaTrack ERP</h4>
        <nav class="nav flex-column">
            <a class="nav-link active" href="dashboard">🏠 Dashboard</a>
            <a class="nav-link" href="inventory">📦 Inventory</a>
            <a class="nav-link" href="orders">📜 Order History</a>
            <hr>
            <a class="nav-link text-danger fw-bold" href="logout">🚪 Logout</a>
        </nav>
    </div>

    <div class="main-content">
        <h2 class="mb-4">Operational Overview</h2>
        
        <div class="row g-4">
            <div class="col-md-4">
                <div class="card p-4 bg-primary text-white">
                    <h6>TOTAL PRODUCTS</h6>
                    <h2>${totalProducts}</h2>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card p-4 bg-success text-white">
                    <h6>TOTAL ORDERS</h6>
                    <h2>${totalOrders}</h2>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card p-4 ${lowStock > 0 ? 'bg-danger' : 'bg-info'} text-white">
                    <h6>LOW STOCK ITEMS</h6>
                    <h2>${lowStock}</h2>
                </div>
            </div>
        </div>

        <div class="mt-5">
            <h5>System Quick Links</h5>
            <div class="d-flex gap-3 mt-3">
                <a href="inventory" class="btn btn-outline-dark px-4">Manage Inventory</a>
                <a href="orders" class="btn btn-outline-dark px-4">Sales Reports</a>
            </div>
        </div>
    </div>

</body>
</html>