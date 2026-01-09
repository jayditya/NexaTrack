<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>NexaTrack | Inventory</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Inter', sans-serif; background-color: #f8f9fc; }
        .sidebar { height: 100vh; background: #212529; color: white; position: fixed; width: 240px; }
        .main-content { margin-left: 240px; padding: 40px; }
        .nav-link { color: #adb5bd; margin-bottom: 10px; }
        .nav-link.active { background: #343a40; color: white; border-radius: 8px; }
        .card { border: none; border-radius: 12px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); }
        .badge-stock { padding: 5px 12px; border-radius: 20px; font-weight: 600; }
    </style>
</head>
<body>

    <div class="sidebar p-4">
        <h4 class="mb-5 text-info fw-bold">NEXATRACK</h4>
        <nav class="nav flex-column">
            <a class="nav-link" href="dashboard">🏠 Dashboard</a>
            <a class="nav-link active" href="inventory">📦 Inventory</a>
            <a class="nav-link" href="orders">📜 Order History</a>
            <hr>
            <a class="nav-link text-danger" href="logout">🚪 Logout</a>
        </nav>
    </div>

    <div class="main-content">
        <h2 class="fw-bold mb-4">Inventory Management</h2>

        <div class="card p-4 mb-4">
            <h6 class="text-uppercase text-muted fw-bold mb-3 small">Add New Inventory Item</h6>
            <form action="inventory" method="post" class="row g-3">
                <div class="col-md-3"><input type="text" name="name" class="form-control" placeholder="Product Name" required></div>
                <div class="col-md-2"><input type="text" name="category" class="form-control" placeholder="Category" required></div>
                <div class="col-md-2"><input type="number" step="0.01" name="price" class="form-control" placeholder="Price ($)" required></div>
                <div class="col-md-2"><input type="number" name="stock" class="form-control" placeholder="Qty" required></div>
                <div class="col-md-3"><button type="submit" class="btn btn-primary w-100 fw-bold">Add Product</button></div>
            </form>
        </div>

        <div class="card p-0 overflow-hidden shadow-sm">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-light">
                    <tr>
                        <th class="ps-4">Product</th>
                        <th>Category</th>
                        <th>Price</th>
                        <th>In Stock</th>
                        <th class="text-center">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="p" items="${products}">
                        <tr>
                            <td class="ps-4"><strong>${p.name}</strong></td>
                            <td><span class="badge bg-light text-dark border">${p.category}</span></td>
                            <td>$${p.price}</td>
                            <td>
                                <span class="badge-stock ${p.stockQuantity < 5 ? 'bg-danger-subtle text-danger' : 'bg-success-subtle text-success'}">
                                    ${p.stockQuantity} Units
                                </span>
                            </td>
                            <td class="text-center">
                                <div class="btn-group">
                                    <button class="btn btn-sm btn-success px-3" data-bs-toggle="modal" data-bs-target="#sellModal${p.productId}">
                                        💸 Sell
                                    </button>
                                    
                                    <c:if test="${sessionScope.role == 'admin'}">
                                        <a href="inventory?action=delete&id=${p.productId}" 
                                           class="btn btn-sm btn-outline-danger" 
                                           onclick="return confirm('Delete this product?')">Delete</a>
                                    </c:if>
                                </div>
                            </td>
                        </tr>

                        <div class="modal fade" id="sellModal${p.productId}" tabindex="-1" aria-hidden="true">
                            <div class="modal-dialog">
                                <div class="modal-content shadow-lg border-0">
                                    <div class="modal-header bg-success text-white">
                                        <h5 class="modal-title">New Sale: ${p.name}</h5>
                                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                                    </div>
                                    <form action="orders" method="post">
                                        <div class="modal-body p-4">
                                            <input type="hidden" name="productId" value="${p.productId}">
                                            <div class="mb-3">
                                                <label class="form-label fw-bold small">Customer Name</label>
                                                <input type="text" name="customerName" class="form-control" placeholder="E.g. John Doe" required>
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label fw-bold small">Quantity (Available: ${p.stockQuantity})</label>
                                                <input type="number" name="quantity" class="form-control" min="1" max="${p.stockQuantity}" required>
                                            </div>
                                        </div>
                                        <div class="modal-footer border-0 p-4 pt-0">
                                            <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                                            <button type="submit" class="btn btn-success px-4">Complete Sale</button>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>