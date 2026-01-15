<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.ArrayList, java.util.List" %>

<div class="card">
    <div class="card-header">
        <h3>Add New Product</h3>
    </div>
    <div class="card-body">
        <form action="process_product.jsp?action=add" method="POST" style="max-width: 700px; margin: auto;">
            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem;">
                <div>
                    <label>Product Name:</label>
                    <input type="text" name="name" class="search-input" style="width: 100%;" required>
                </div>
                <div>
                    <label>Price (per unit):</label>
                    <input type="number" step="0.01" name="price" class="search-input" style="width: 100%;" required>
                </div>
                <div>
                    <label>Unit (e.g., kg, dozen, pc):</label>
                    <input type="text" name="unit" value="kg" class="search-input" style="width: 100%;" required>
                </div>
                 <div>
                    <label>Weight (optional):</label>
                    <input type="number" step="0.001" name="weight" value="1.000" class="search-input" style="width: 100%;">
                </div>
                <div>
                    <label>Category:</label>
                    <select name="category_id" class="search-input" style="width: 100%;" required>
                        <%-- ক্যাটাগরিগুলো ডাটাবেস থেকে লোড হবে --%>
                    </select>
                </div>
                <div>
                    <label>Supplier:</label>
                    <select name="supplier_id" class="search-input" style="width: 100%;">
                         <%-- সাপ্লায়ারগুলো ডাটাবেস থেকে লোড হবে --%>
                    </select>
                </div>
            </div>
            <br>
            <button type="submit" class="add-new-btn" style="width: 100%;">Save Product</button>
        </form>
    </div>
</div>