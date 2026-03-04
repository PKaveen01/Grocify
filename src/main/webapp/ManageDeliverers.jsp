<%@ page import="java.util.List" %>
<%@ page import="com.grocify.models.Deliverer" %>

<%
    // Check if user is logged in
    com.grocify.models.User user = (com.grocify.models.User) session.getAttribute("user");
    String userType = (String) session.getAttribute("user_type");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<%
    List<Deliverer> deliverers = (List<Deliverer>) request.getAttribute("acceptedDeliverers");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Deliverers | Grocify</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/manageDeliverers.css">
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
        <div class="form-container dm-dashboard-container">
            <!-- Decorative elements -->
            <i class="fas fa-leaf leaf-decoration leaf-1"></i>
            <i class="fas fa-leaf leaf-decoration leaf-2"></i>
            <i class="fas fa-seedling leaf-decoration leaf-3"></i>
            
            <h2>Manage Accepted Deliverers</h2>
            
            <%
                if (deliverers != null && !deliverers.isEmpty()) {
            %>
                <div class="dm-table-container">
                    <table class="dm-deliverer-table">
                        <thead>
                            <tr>
                                <th>Full Name</th>
                                <th>Email</th>
                                <th>Delivery Count</th>
                                <th>Suspension Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Deliverer d : deliverers) { %>
                                <tr>
                                    <td><%= d.getFullName() %></td>
                                    <td><%= d.getEmail() %></td>
                                    <td><%= d.getDeliveryCount() %></td>
                                    <td>
    									<div class="status-update-container">
       										<form class="dm-action-form" method="post" action="updateSuspensionStatus">
            									<input type="hidden" name="delivererId" value="<%= d.getId() %>">
            									<select name="newStatus" class="dm-status-select">
                									<option value="active" <%= "active".equals(d.getSuspensionStatus()) ? "selected" : "" %>>Active</option>
                									<option value="suspended" <%= "suspended".equals(d.getSuspensionStatus()) ? "selected" : "" %>>Suspended</option>
            									</select>
            									<button type="submit" class="dm-btn dm-btn-update">
                									<i class="fas fa-sync-alt"></i> Update
            									</button>
        									</form>
    									</div>
									</td>
                                    <td class="dm-action-buttons">
                                        <form class="dm-action-form" method="post" action="removeDeliverer" onsubmit="return confirm('Are you sure you want to remove this deliverer?');">
                                            <input type="hidden" name="id" value="<%= d.getId() %>">
                                            <button type="submit" class="dm-btn dm-btn-remove">
                                                <i class="fas fa-trash-alt"></i> Remove
                                            </button>
                                        </form>
                                        <form class="dm-action-form" method="get" action="viewDeliverer">
                                            <input type="hidden" name="id" value="<%= d.getId() %>">
                                            <button type="submit" class="dm-btn dm-btn-details">
                                                <i class="fas fa-info-circle"></i> Details
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                                

				
                            <% } %>
                        </tbody>
                    </table>
                </div>
                
                 <div class="dm-dashboard-nav">
    				<form action="pendingDeliverers" method="get" style="display: inline;">
        				<button type="submit" class="btn btn-secondary">
            				<i class="fas fa-users"></i> View Pending Deliverers
        				</button>
    				</form>
				</div>
				
            <%
                } else {
            %>
                <div class="dm-empty-state">
                    <i class="fas fa-inbox"></i>
                    <p>No accepted deliverers available.</p>
                </div>
            <%
                }
            %>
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
                        <li><a href="index.jsp">Home</a></li>
                        <li><a href="#">DM Dashboard</a></li>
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