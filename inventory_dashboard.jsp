<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*, org.json.simple.JSONObject, org.json.simple.JSONArray" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modern Clarity - Inventory Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/inventory_style.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body>
    <%
        Connection conn = null; Statement stmt = null;
        List<Map<String, String>> products = new ArrayList<>();
        List<Map<String, String>> warehouses = new ArrayList<>();
        Map<String, Integer> inventoryData = new HashMap<>();
        Map<String, Integer> warehouseStockTotals = new LinkedHashMap<>();
        int highCount = 0, mediumCount = 0, lowCount = 0;
        JSONObject warehouseChartData = new JSONObject();
        JSONObject statusChartData = new JSONObject();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/oishi8622", "root", "oishi123");
            stmt = conn.createStatement();
            
            ResultSet rsProducts = stmt.executeQuery("SELECT id, name FROM product ORDER BY name");
            while(rsProducts.next()){
                Map<String, String> p = new HashMap<>(); p.put("id", rsProducts.getString("id")); p.put("name", rsProducts.getString("name")); products.add(p);
            }
            rsProducts.close();

            ResultSet rsWarehouses = stmt.executeQuery("SELECT id, name FROM warehouse ORDER BY name");
            while(rsWarehouses.next()){
                Map<String, String> w = new HashMap<>(); w.put("id", rsWarehouses.getString("id")); w.put("name", rsWarehouses.getString("name")); warehouses.add(w);
                warehouseStockTotals.put(rsWarehouses.getString("name"), 0);
            }
            rsWarehouses.close();

            ResultSet rsInventory = stmt.executeQuery("SELECT p.id as product_id, w.id as warehouse_id, w.name as warehouse_name, i.quantity FROM inventory i JOIN product p ON i.product_id = p.id JOIN warehouse w ON i.warehouse_id = w.id");
            while(rsInventory.next()){
                String key = rsInventory.getString("product_id") + "-" + rsInventory.getString("warehouse_id");
                int quantity = rsInventory.getInt("quantity");
                inventoryData.put(key, quantity);
                int currentTotal = warehouseStockTotals.get(rsInventory.getString("warehouse_name"));
                warehouseStockTotals.put(rsInventory.getString("warehouse_name"), currentTotal + quantity);
                double percentage = Math.min(((double)quantity / 1500) * 100, 100);
                if (percentage > 60) highCount++;
                else if (percentage > 15) mediumCount++;
                else if (quantity > 0) lowCount++;
            }
            rsInventory.close();

            JSONArray warehouseLabels = new JSONArray(); warehouseLabels.addAll(warehouseStockTotals.keySet());
            warehouseChartData.put("labels", warehouseLabels);
            JSONArray warehouseData = new JSONArray(); warehouseData.addAll(warehouseStockTotals.values());
            warehouseChartData.put("data", warehouseData);
            
            JSONArray statusData = new JSONArray();
            statusData.add(highCount); statusData.add(mediumCount); statusData.add(lowCount);
            statusChartData.put("data", statusData);

        } catch (Exception e) { e.printStackTrace(); } 
        finally { if(stmt != null) stmt.close(); if(conn != null) conn.close(); }
    %>

    <div class="main-container">
        <header>
            <div class="header-icon"><i class="fas fa-chart-pie"></i></div>
            <h1>Inventory Analytics</h1>
            <p>A Clear & Dynamic Overview of Your Stock Network</p>
            <div class="legend-container">
                <div class="legend-item"><span class="legend-color high"></span>Healthy (>60%)</div>
                <div class="legend-item"><span class="legend-color medium"></span>Low Stock (16-60%)</div>
                <div class="legend-item"><span class="legend-color low"></span>Critical (0-15%)</div>
            </div>
            <button id="live-sim-btn"><i class="fas fa-sync-alt"></i> Toggle Live Simulation</button>
        </header>

        <section class="summary-dashboard">
            <div class="chart-container">
                <h3>Stock Distribution</h3>
                <canvas id="warehousePieChart"></canvas>
            </div>
            <div class="chart-container">
                <h3>Inventory Health</h3>
                <canvas id="statusDoughnutChart"></canvas>
            </div>
            
    
        </section>

        <div class="product-grid">
           <% for(Map<String, String> product : products) { %>
                <div class="product-card">
                    <h2 class="product-title"><%= product.get("name") %></h2>
                    <div class="stock-list">
                        <% for(Map<String, String> warehouse : warehouses) {
                            String key = product.get("id") + "-" + warehouse.get("id");
                            int quantity = inventoryData.getOrDefault(key, 0);
                            int maxStock = 1500;
                            double percentage = Math.min(((double)quantity / maxStock) * 100, 100);
                            String barClass = "zero";
                            if (percentage > 60) barClass = "high";
                            else if (percentage > 15) barClass = "medium";
                            else if (quantity > 0) barClass = "low";
                        %>
                            <div class="stock-item" data-quantity="<%= quantity %>">
                                <span class="warehouse-name"><%= warehouse.get("name") %></span>
                                <div class="progress-container">
                                    <div class="progress-bar <%= barClass %>" style="width: <%= percentage %>%;"></div>
                                </div>
                                <span class="quantity-text <%= barClass %>"><%= quantity %></span>
                            </div>
                        <% } %>
                    </div>
                </div>
            <% } %>
        </div>
    </div>
    
    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const simButton = document.getElementById('live-sim-btn');
            let simInterval;
            let isSimulating = false;
            
            const cards = document.querySelectorAll('.product-card, .chart-container, .map-container');
            cards.forEach((card, index) => {
                card.style.animationDelay = `${index * 50}ms`;
            });

            simButton.addEventListener('click', () => {
                isSimulating = !isSimulating;
                if (isSimulating) {
                    simInterval = setInterval(updateRandomStock, 700);
                    simButton.classList.add('active');
                } else {
                    clearInterval(simInterval);
                    simButton.classList.remove('active');
                }
            });

            function updateRandomStock() {
                const items = document.querySelectorAll('.stock-item');
                const randomItem = items[Math.floor(Math.random() * items.length)];
                let currentQty = parseInt(randomItem.dataset.quantity);
                if (currentQty > 0) {
                    updateItemUI(randomItem, Math.max(0, currentQty - (Math.floor(Math.random() * 10) + 1)));
                }
            }

            function updateItemUI(item, newQty) {
                item.dataset.quantity = newQty;
                const qtyText = item.querySelector('.quantity-text');
                const progressBar = item.querySelector('.progress-bar');
                qtyText.textContent = newQty;
                const percentage = Math.min((newQty / 1500) * 100, 100);
                progressBar.style.width = percentage + '%';
                let newClass = 'zero';
                if (percentage > 60) newClass = 'high';
                else if (percentage > 15) newClass = 'medium';
                else if (newQty > 0) newClass = 'low';
                qtyText.className = 'quantity-text ' + newClass;
                progressBar.className = 'progress-bar ' + newClass;
                item.classList.add('updated');
                setTimeout(() => item.classList.remove('updated'), 600);
            }

            try {
                const warehouseChartData = JSON.parse('<%= warehouseChartData.toJSONString().replace("'", "\\'") %>');
                const statusChartData = JSON.parse('<%= statusChartData.toJSONString().replace("'", "\\'") %>');

                new Chart(document.getElementById('warehousePieChart'), {
                    type: 'pie',
                    data: {
                        labels: warehouseChartData.labels,
                        datasets: [{ data: warehouseChartData.data, backgroundColor: ['#007bff', '#17a2b8', '#28a745', '#ffc107', '#fd7e14', '#dc3545', '#6c757d', '#343a40', '#6610f2', '#20c997'], borderWidth: 2 }]
                    },
                    options: { responsive: true, plugins: { legend: { position: 'top', labels: { color: '#6c757d', boxWidth: 15, padding: 10 } } } }
                });

                new Chart(document.getElementById('statusDoughnutChart'), {
                    type: 'doughnut',
                    data: {
                        labels: ['Healthy', 'Low Stock', 'Critical'],
                        datasets: [{ data: statusChartData.data, backgroundColor: ['#28a745', '#ffc107', '#dc3545'], borderWidth: 2 }]
                    },
                    options: { responsive: true, plugins: { legend: { position: 'top', labels: { color: '#6c757d', boxWidth: 15, padding: 10 } } } }
                });
            } catch (e) { console.error("Error parsing or creating chart:", e); }
        });
    </script>
</body>
</html>