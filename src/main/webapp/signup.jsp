<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Registration | Grocify</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/form-styles.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/signup.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</head>
<body class="form-page customer-signup-page">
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

    <!-- Main Form Content -->
    <main class="container">
        <div class="form-container customer-form">
            <!-- Register as Deliverer Button (Top Right) -->
            <div class="deliverer-register-btn-container">
                <a href="delivererRegister.jsp" class="btn btn-deliverer">
                    <i class="fas fa-truck"></i> Register as Deliverer
                </a>
            </div>
            
            <!-- Leaf Decorations -->
            <i class="fas fa-leaf leaf-decoration leaf-1"></i>
            <i class="fas fa-leaf leaf-decoration leaf-2"></i>
            <i class="fas fa-seedling leaf-decoration leaf-3"></i>
            
            <h2>Customer Registration</h2>
            
            <form name="signupForm" method="post" action="signup">
                <fieldset class="form-section">
                    <legend><i class="fas fa-user-circle"></i> Account Information</legend>
                    <div class="form-group">
                        <label for="fullName">Full Name:</label>
                        <input type="text" id="fullName" name="fullName" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="username">Username:</label>
                        <input type="text" id="username" name="username" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="email">Email Address:</label>
                        <input type="email" id="email" name="email" required>
                    </div>
                </fieldset>

                <fieldset class="form-section">
                    <legend><i class="fas fa-key"></i> Password</legend>
                    <div class="form-group">
                        <label for="password">Password:</label>
                        <input type="password" id="password" name="password" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="confirmPassword">Confirm Password:</label>
                        <input type="password" id="confirmPassword" name="confirmPassword" required>
                    </div>
                </fieldset>

                <div class="form-footer">
                    <button type="submit" class="btn">Create Account</button>
                    <p>Already have an account? <a href="login.jsp">Login here</a></p>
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
</body>
</html>