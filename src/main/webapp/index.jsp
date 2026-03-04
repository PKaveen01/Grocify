<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Grocify - Online Grocery Store</title>
    <link rel="stylesheet" href="css/styles.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
</head>
<body>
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
                <%
    				Object id = session.getAttribute("Id");
   					Object delivererId = session.getAttribute("delivererId");
   					Object userTypeObj = session.getAttribute("user_type");
    				String userType = (userTypeObj != null) ? userTypeObj.toString() : "";
				%>

				<div class="auth-buttons">
    				<% if (id == null && delivererId == null) { %>
        				<a href="login.jsp" class="auth-btn login-btn">Login</a>
        				<a href="signup.jsp" class="auth-btn signup-btn">Sign Up</a>
    				<% } 
    				else 
    				{ %>
        				<a href="logout" class="auth-btn login-btn">Logout</a>

        				<%-- Show Dashboard button only if user_type is DM --%>
        				<% 
        				if ("DM".equalsIgnoreCase(userType)) 
        				{ %>
            				<a href="pendingDeliverers" class="auth-btn signup-btn">Dashboard</a>
        				<% } 
        				else if (delivererId != null) 
        				{ %>
            				<a href="DelivererDashboard.jsp" class="auth-btn signup-btn">Dashboard</a>
        				<% } %>
    				<% } %>
			  </div>


                <div class="cart">
                    <a href="#"><i class="fas fa-shopping-cart"></i> <span class="cart-count">0</span></a>
                </div>
            </div>
        </nav>
    </header>

    <!-- Hero Section -->
    <section class="hero">
        <div class="container">
            <div class="hero-content">
                <h1>Fresh <span class="green-text">Grocery</span> Delivered to Your Doorstep !</h1>
                <p>Enjoy the finest groceries, farm-fresh vegetables, and daily essentials with just a click. Fast delivery, quality products, and unbeatable convenience - welcome to your smarter way to shop.</p>
                <a href="#" class="btn">Shop Now</a>
            </div>
        </div>
    </section>

    <!-- Categories Section -->
    <section class="categories">
        <div class="container">
            <img src="${pageContext.request.contextPath}/images/category.jpg" alt="Our Categories" class="section-img">
            <div class="category-grid">
                <div class="category-card">
                    <img src="${pageContext.request.contextPath}/images/snacks.jpg" alt="Snacks">
                    <h3>Snacks</h3>
                    <a href="#" class="btn-small">View All</a>
                </div>
                <div class="category-card">
                    <img src="${pageContext.request.contextPath}/images/vegetables.jpg" alt="Vegetables">
                    <h3>Vegetables</h3>
                    <a href="#" class="btn-small">View All</a>
                </div>
                <div class="category-card">
                    <img src="${pageContext.request.contextPath}/images/dairy.jpg" alt="Dairy">
                    <h3>Dairy Products</h3>
                    <a href="#" class="btn-small">View All</a>
                </div>
                <div class="category-card">
                    <img src="${pageContext.request.contextPath}/images/meat.avif" alt="Meat">
                    <h3>Meat & Seafood</h3>
                    <a href="#" class="btn-small">View All</a>
                </div>
            </div>
            <a href="category.html" class="view-all-btn">View All</a>
        </div>
    </section>

    <!-- Featured Products -->
    <section class="featured-products">
        <div class="container">
            <img src="${pageContext.request.contextPath}/images/featured%20products.jpg" alt="Featured Products" class="section-img">
            <div class="product-grid">
                <div class="product-card">
                    <div class="product-badge">Sale</div>
                    <img src="${pageContext.request.contextPath}/images/apple.jpg" alt="USA Red Apple">
                    <h3>USA Red Apples (600g)</h3>
                    <div class="price">Rs.1603.00 <span class="old-price">Rs.1708.00</span></div>
                    <div class="rating">
                        <i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i>
                        <i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i>
                    </div>
                    <button class="btn-small add-to-cart">Add to Cart</button>
                </div>
                <div class="product-card">
                    <img src="${pageContext.request.contextPath}/images/banana.jpg" alt="Banana">
                    <h3>Cavendish Bananas (1Kg)</h3>
                    <div class="price">Rs.428.00</div>
                    <div class="rating">
                        <i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i>
                        <i class="fas fa-star"></i><i class="far fa-star"></i>
                    </div>
                    <button class="btn-small add-to-cart">Add to Cart</button>
                </div>
                <div class="product-card">
                    <div class="product-badge">New</div>
                    <img src="${pageContext.request.contextPath}/images/fresh%20milk.jpg" alt="Milk">
                    <h3>Anchor Fresh Milk (1L)</h3>
                    <div class="price">Rs.500.00</div>
                    <div class="rating">
                        <i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i>
                        <i class="fas fa-star"></i><i class="fas fa-star"></i>
                    </div>
                    <button class="btn-small add-to-cart">Add to Cart</button>
                </div>
                <div class="product-card">
                    <img src="${pageContext.request.contextPath}/images/bread.webp" alt="Bread">
                    <h3>Whole Wheat Bread (450 g)</h3>
                    <div class="price">Rs.385.00</div>
                    <div class="rating">
                        <i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i>
                        <i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i>
                    </div>
                    <button class="btn-small add-to-cart">Add to Cart</button>
                </div>
            </div>
        </div>
    </section>

    <!-- Special Offers -->
    <section class="special-offers">
        <div class="container">
            <div class="offer-banner">
                <div class="offer-content">
                    <h3>Summer Sale!</h3>
                    <h2>Up to 30% Off</h2>
                    <p>On all fresh fruits and vegetables</p>
                    <a href="#" class="btn">Shop Now</a>
                </div>
            </div>
        </div>
    </section>

    <!-- Testimonials -->
    <section class="testimonials">
        <div class="container">
            <h2 class="section-title">What Our Customers Say</h2>
            <div class="testimonial-grid">
                <div class="testimonial-card">
                    <div class="rating">
                        <i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i>
                        <i class="fas fa-star"></i><i class="fas fa-star"></i>
                    </div>
                    <p>"The quality of products is amazing and delivery is always on time. Highly recommended!"</p>
                    <div class="customer">
                        <img src="${pageContext.request.contextPath}/images/johnny.jpeg" alt="Customer">
                        <h4>Tom Chandler</h4>
                    </div>
                </div>
                <div class="testimonial-card">
                    <div class="rating">
                        <i class="fas fa-star"></i><i class="fas fa-star"></i><i class="fas fa-star"></i>
                        <i class="fas fa-star"></i><i class="fas fa-star-half-alt"></i>
                    </div>
                    <p>"I've been using Grocify for 6 months now and it's saved me so much time. The produce is always fresh."</p>
                    <div class="customer">
                        <img src="${pageContext.request.contextPath}/images/mia.jpg" alt="Customer">
                        <h4>Cara Mason</h4>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Newsletter -->
    <section class="newsletter">
        <div class="container">
            <div class="newsletter-content">
                <h2>Subscribe to Our Newsletter</h2>
                <p>Get the latest updates on new products and upcoming sales</p>
                <form>
                    <input type="email" placeholder="Enter your email address">
                    <button type="submit" class="btn">Subscribe</button>
                </form>
            </div>
        </div>
    </section>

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
