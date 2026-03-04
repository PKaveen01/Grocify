<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Grocify</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/form-styles.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <script>
        function showError(message) {
            alert(message);
        }
    </script>
</head>
<body class="form-page login-page">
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

    <!-- Main Login Content -->
    <main class="container">
        <div class="form-container login-form">
            <!-- Login as Deliverer Button (Top Right) -->
            <div class="deliverer-login-btn-container">
                <a href="driverLogin.jsp" class="btn btn-deliverer">
                    <i class="fas fa-truck"></i> Login as Deliverer
                </a>
            </div>
            
            <!-- Leaf Decorations -->
            <i class="fas fa-leaf leaf-decoration leaf-1"></i>
            <i class="fas fa-leaf leaf-decoration leaf-2"></i>
            <i class="fas fa-seedling leaf-decoration leaf-3"></i>
            
            <h2>Customer Login</h2>
            
            <form action="login" method="post">
                <fieldset class="form-section">
                    <legend><i class="fas fa-sign-in-alt"></i> Login Credentials</legend>
                    <div class="form-group">
                        <label for="username">Username:</label>
                        <input type="text" id="username" name="username" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="password">Password:</label>
                        <input type="password" id="password" name="password" required>
                    </div>
                </fieldset>

                <div class="form-footer">
                    <button type="submit" class="btn">Login</button>
                    <p>Don't have an account? <a href="signup.jsp">Sign up here</a></p>
                </div>
            </form>
        </div>
    </main>

    <!-- Footer -->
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
                        <li><a href="#">Home</a></li>
                        <li><a href="#">Shop</a></li>
                        <li><a href="#">About Us</a></li>
                        <li><a href="#">Contact</a></li>
                        <li><a href="#">My Account</a></li>
                    </ul>
                </div>
                <div class="footer-col">
                    <h3>Customer Service</h3>
                    <ul>
                        <li><a href="#">Shipping Policy</a></li>
                        <li><a href="#">Return Policy</a></li>
                        <li><a href="#">FAQ</a></li>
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

    <%-- Popup error messages from request attribute --%>
    <%
        String errorMsg = (String) request.getAttribute("error");
        if (errorMsg != null) {
    %>
        <script>showError("<%= errorMsg %>");</script>
    <% } %>
</body>
</html>