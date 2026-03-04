<%@ page import="com.grocify.models.Deliverer" %>
<%
    Deliverer d = (Deliverer) request.getAttribute("deliverer");
    if (d == null) {
%>
    <p>No deliverer data found.</p>
<%
    } else {
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Deliverer Details | Grocify</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/form-styles.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/deliverer-details.css">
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
                <% if (session.getAttribute("userId") == null && session.getAttribute("delivererId") == null) { %>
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
        <div class="form-container deliverer-details-container">
            <!-- Decorative elements -->
            <i class="fas fa-leaf leaf-decoration leaf-1"></i>
            <i class="fas fa-leaf leaf-decoration leaf-2"></i>
            <i class="fas fa-seedling leaf-decoration leaf-3"></i>
            
            <h2>Deliverer Details</h2>
            
            <% if (d == null) { %>
                <div class="empty-state">
                    <i class="fas fa-exclamation-circle"></i>
                    <p>No deliverer data found.</p>
                </div>
            <% } else { %>
                <div class="details-grid">
                    <!-- Basic Information -->
                    <div class="details-section">
                        <h3><i class="fas fa-user"></i> Basic Information</h3>
                        <div class="detail-item">
                            <span class="detail-label">Full Name:</span>
                            <span class="detail-value"><%= d.getFullName() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Date of Birth:</span>
                            <span class="detail-value"><%= d.getDateOfBirth() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Gender:</span>
                            <span class="detail-value"><%= d.getGender() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">NIC:</span>
                            <span class="detail-value"><%= d.getNic() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Contact Number:</span>
                            <span class="detail-value"><%= d.getContactNumber() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Email:</span>
                            <span class="detail-value"><%= d.getEmail() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Address:</span>
                            <span class="detail-value"><%= d.getAddress() %></span>
                        </div>
                    </div>

                    <!-- License & Vehicle Information -->
                    <div class="details-section">
                        <h3><i class="fas fa-id-card"></i> License & Vehicle</h3>
                        <div class="detail-item">
                            <span class="detail-label">License Number:</span>
                            <span class="detail-value"><%= d.getLicenseNumber() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">License Expiry:</span>
                            <span class="detail-value"><%= d.getLicenseExpiry() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">License Category:</span>
                            <span class="detail-value"><%= d.getLicenseCategory() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Owns Vehicle:</span>
                            <span class="detail-value"><%= d.isOwnsVehicle() ? "Yes" : "No" %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Vehicle Type:</span>
                            <span class="detail-value"><%= d.getVehicleType() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Vehicle Registration:</span>
                            <span class="detail-value"><%= d.getVehicleRegistration() %></span>
                        </div>
                    </div>

                    <!-- Work Information -->
                    <div class="details-section">
                        <h3><i class="fas fa-briefcase"></i> Work Information</h3>
                        <div class="detail-item">
                            <span class="detail-label">Has Experience:</span>
                            <span class="detail-value"><%= d.isHasExperience() ? "Yes" : "No" %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Years of Experience:</span>
                            <span class="detail-value"><%= d.getYearsExperience() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Working Days:</span>
                            <span class="detail-value"><%= d.getWorkingDays() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Preferred Hours:</span>
                            <span class="detail-value"><%= d.getPreferredHours() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Willing to Work on Holidays:</span>
                            <span class="detail-value"><%= d.isWillingOnHolidays() ? "Yes" : "No" %></span>
                        </div>
                    </div>

                    <!-- Additional Information -->
                    <div class="details-section">
                        <h3><i class="fas fa-info-circle"></i> Additional Information</h3>
                        <div class="detail-item">
                            <span class="detail-label">Medical Conditions:</span>
                            <span class="detail-value"><%= d.getMedicalConditions() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Emergency Contact:</span>
                            <span class="detail-value"><%= d.getEmergencyContactName() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Relationship:</span>
                            <span class="detail-value"><%= d.getEmergencyContactRelationship() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Phone:</span>
                            <span class="detail-value"><%= d.getEmergencyContactPhone() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Username:</span>
                            <span class="detail-value"><%= d.getUsername() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Active Status:</span>
                            <span class="detail-value"><%= d.getActiveStatus() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Delivery Count:</span>
                            <span class="detail-value"><%= d.getDeliveryCount() %></span>
                        </div>
                    </div>
                </div>

                <% if ("pending".equalsIgnoreCase(d.getActiveStatus())) { %>
    			<div class="action-buttons">
      				<form method="post" action="updateDelivererStatus" class="status-form">
            			<input type="hidden" name="id" value="<%= d.getId() %>">
            			<button type="submit" name="action" value="accept" class="btn btn-accept">
                		<i class="fas fa-check-circle"></i> Accept
            			</button>
            			<button type="submit" name="action" value="decline" class="btn btn-decline">
                		<i class="fas fa-times-circle"></i> Decline
            			</button>
       					</form>
    			</div>
				<% } %>

                    </form>
                </div>
            <% } %>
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
<%
    }
%>
