<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>NexaTrack | Order History</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Inter', sans-serif; background-color: #f8f9fc; }
        .sidebar { height: 100vh; background: #212529; color: white; position: fixed; width: 240px; }
        .main-content { margin-left: 240px; padding: 40px; }
        .nav-link { color: #adb5bd; margin-bottom: 10px; }
        .nav-link.active { background: #343a40; color: white; border-radius: 8px; }
        .card { border: none; border-radius: 12px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); }
    </style>
</head>
<body>

    <div class="sidebar p-4">
        <h4 class="mb-5 text-info fw-bold">NEXATRACK</h4>
        <nav class="nav flex-column">
            <a class="nav-link" href="dashboard">🏠 Dashboard</a>
            <a class="nav-link" href="inventory">📦 Inventory</a>
            <a class="nav-link active" href="orders">📜 Order History</a>
            <hr>
            <a class="nav-link text-danger" href="logout">🚪 Logout</a>
        </nav>
    </div>

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold">Sales History</h2>
            <button class="btn btn-primary btn-sm" onclick="window.print()">🖨️ Print Report</button>
        </div>

        <div class="card p-0 overflow-hidden">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-light">
                    <tr>
                        <th class="ps-4">Order ID</th>
                        <th>Product</th>
                        <th>Customer</th>
                        <th>Qty Sold</th>
                        <th>Date</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="o" items="${orderList}">
                        <tr>
                            <td class="ps-4 text-muted">#ORD-${o.orderId}</td>
                            <td><span class="fw-bold">${o.productName}</span></td>
                            <td>${o.customerName}</td>
                            <td><span class="badge bg-primary-subtle text-primary border border-primary">${o.quantity} Units</span></td>
                            <td class="small text-muted">${o.orderDate}</td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty orderList}">
                        <tr><td colspan="5" class="text-center py-5 text-muted">No sales recorded yet.</td></tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>

</body>
</html>