<%@ page import="java.util.List" %>
<%@ page import="com.grocify.models.Order" %>
<%@ page import="com.grocify.dao.OrderDAO" %>


<%
    // Get the deliverer ID from session
    Integer delivererId = (Integer) session.getAttribute("delivererId");
    if (delivererId == null) {
        response.sendRedirect("driverLogin.jsp");
        return;
    }

    OrderDAO orderDAO = new OrderDAO();

    // Fetch pending orders (available to pick)
    List<Order> pendingOrders = orderDAO.getPendingOrders();

    // Fetch picked up orders by this deliverer
    List<Order> pickedUpOrders = orderDAO.getPickedUpOrdersByDeliverer(delivererId);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Deliverer Dashboard | Grocify</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/deliverer-dashboard.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</head>
<body class="form-page">
    <!-- Header Section -->
    <header>
    <nav class="navbar">
        <div class="container">
            <div class="logo">
                <a href="index.jsp">
                    <img src="${pageContext.request.contextPath}/images/Grocify2.jpg" alt="Grocify - Online Grocery Store" class="logo-img">
                </a>
            </div>
            <div class="search-bar">
                <input type="text" placeholder="Search for products...">
                <button><i class="fas fa-search"></i></button>
            </div>
            <div class="nav-links">
                <ul>
                    <li><a href="index.jsp" class="active">Home</a></li>
                    <li><a href="#">Shop</a></li>
                    <li><a href="#">Categories</a></li>
                    <li><a href="#">About</a></li>
                    <li><a href="#">Contact</a></li>
                </ul>
            </div>

            <!-- Conditionally Render Auth Buttons -->
            <div class="auth-buttons">
                <% if (session.getAttribute("Id") == null && session.getAttribute("delivererId") == null) { %>
                    <a href="login.jsp" class="auth-btn login-btn">Login</a>
                    <a href="signup.jsp" class="auth-btn signup-btn">Sign Up</a>
                <% } else { %>
                    <a href="logout" class="auth-btn login-btn">Logout</a>
                <% } %>
            </div>

            <div class="cart">
                <a href="#"><i class="fas fa-shopping-cart"></i> <span class="cart-count">0</span></a>
            </div>
        </div>
    </nav>
</header>

    <!-- Main Content -->
    <main class="container">
        <div class="form-container deliverer-dashboard-container">
            <!-- Decorative elements -->
            <i class="fas fa-leaf leaf-decoration leaf-1"></i>
            <i class="fas fa-leaf leaf-decoration leaf-2"></i>
            <i class="fas fa-seedling leaf-decoration leaf-3"></i>
            
            <h1>Welcome Deliverer!</h1>
            
            <!-- Pending Orders Section -->
            <section class="orders-section">
                <h2><i class="fas fa-clock"></i> Pending Orders</h2>
                <div class="table-container">
                    <table class="orders-table">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Delivery Address</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Order order : pendingOrders) { %>
                            <tr>
                                <td><%= order.getOrderId() %></td>
                                <td><%= order.getDeliveryAddress() %></td>
                                <td class="action-cell">
                                    <form method="post" action="orderAction" class="action-form">
                                        <input type="hidden" name="orderId" value="<%= order.getOrderId() %>">
                                        <input type="hidden" name="action" value="pickup">
                                        <button type="submit" class="btn btn-pickup">
                                            <i class="fas fa-truck-pickup"></i> Pick Up
                                        </button>
                                    </form>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </section>

            <!-- View Picked Up Orders Button -->
            <div class="action-buttons">
                <form action="PickedUpOrders.jsp" method="get" class="view-orders-form">
                    <button type="submit" class="btn btn-view-orders">
                        <i class="fas fa-clipboard-list"></i> View Picked Up Orders
                    </button>
                </form>
            </div>
        </div>
    </main>

    <!-- Footer Section -->
    <footer>
        <div class="container">
            <div class="footer-grid">
                <div class="footer-col">
                    <h3>Grocify</h3>
                    <p>Your one-stop shop for all grocery needs. Quality products at affordable prices with convenient home delivery.</p>
                    <div class="social-icons">
                        <a href="#"><i class="fab fa-facebook-f"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                        <a href="#"><i class="fab fa-pinterest"></i></a>
                    </div>
                </div>
                <div class="footer-col">
                    <h3>Quick Links</h3>
                    <ul>
                        <li><a href="DelivererDashboard.jsp">Dashboard</a></li>
                    </ul>
                </div>
                <div class="footer-col">
                    <h3>Customer Service</h3>
                    <ul>
                        <li><a href="#">Terms & Conditions</a></li>
                        <li><a href="#">Privacy Policy</a></li>
                    </ul>
                </div>
                <div class="footer-col">
                    <h3>Contact Us</h3>
                    <ul class="contact-info">
                        <li><i class="fas fa-map-marker-alt"></i> 123 Grocery St, City, Country</li>
                        <li><i class="fas fa-phone"></i> +1 234 567 8900</li>
                        <li><i class="fas fa-envelope"></i> info@grocify.com</li>
                    </ul>
                </div>
            </div>
            <div class="copyright">
                <p>&copy; 2023 Grocify. All Rights Reserved.</p>
            </div>
        </div>
    </footer>
</body>
</html>