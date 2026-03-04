<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Deliverer Registration | Grocify</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/form-styles.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/deliverer-register.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <script>
        function validateForm() {
            let username = document.forms["delivererForm"]["username"].value;
            let password = document.forms["delivererForm"]["password"].value;
            let confirmPassword = document.forms["delivererForm"]["confirmPassword"].value;

            if (username.trim() === "") {
                alert("Username is required");
                return false;
            }
            if (password === "") {
                alert("Password is required");
                return false;
            }
            if (password !== confirmPassword) {
                alert("Passwords do not match");
                return false;
            }
            return true;
        }
    </script>
</head>
<body class="form-page deliverer-register-page">
    <!-- Header Section (unchanged from index.jsp) -->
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
        <div class="form-container driver-form">
    <!-- Register as Customer Button (Top Right) -->
    <div class="customer-register-btn-container">
        <a href="signup.jsp" class="btn btn-customer">
            <i class="fas fa-user"></i> Register as Customer
        </a>
    </div>
    
    <!-- Leaf Decorations -->
    
            <i class="fas fa-leaf leaf-decoration leaf-1"></i>
            <i class="fas fa-leaf leaf-decoration leaf-2"></i>
            <i class="fas fa-seedling leaf-decoration leaf-3"></i>
            
            <h2>Deliverer Registration</h2>
            
            <form name="delivererForm" action="DelivererRegisterServlet" method="post" onsubmit="return validateForm()">
                <!-- Basic Information -->
                <fieldset class="form-section">
                    <legend><i class="fas fa-user-circle"></i> Basic Information</legend>
                    <div class="form-group">
                        <label for="fullName">Full Name:</label>
                        <input type="text" id="fullName" name="fullName" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="dateOfBirth">Date of Birth:</label>
                        <input type="date" id="dateOfBirth" name="dateOfBirth" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="gender">Gender:</label>
                        <select id="gender" name="gender" required>
                            <option value="">--Select--</option>
                            <option value="Male">Male</option>
                            <option value="Female">Female</option>
                            <option value="Other">Other</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="nic">National ID / NIC / SSN:</label>
                        <input type="text" id="nic" name="nic" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="contactNumber">Contact Number:</label>
                        <input type="tel" id="contactNumber" name="contactNumber" required pattern="[0-9]{10,15}">
                    </div>
                    
                    <div class="form-group">
                        <label for="email">Email Address:</label>
                        <input type="email" id="email" name="email" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="address">Home Address:</label>
                        <textarea id="address" name="address" rows="3" required></textarea>
                    </div>
                </fieldset>

                <!-- License & Legal Information -->
                <fieldset class="form-section">
                    <legend><i class="fas fa-id-card"></i> License & Legal Information</legend>
                    <div class="form-group">
                        <label for="licenseNumber">Driver's License Number:</label>
                        <input type="text" id="licenseNumber" name="licenseNumber" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="licenseExpiry">License Expiry Date:</label>
                        <input type="date" id="licenseExpiry" name="licenseExpiry" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="licenseCategory">License Category:</label>
                        <input type="text" id="licenseCategory" name="licenseCategory" required placeholder="e.g., B, C1">
                    </div>
                </fieldset>

                <!-- Vehicle Information -->
                <fieldset class="form-section">
                    <legend><i class="fas fa-car"></i> Vehicle Information</legend>
                    <div class="form-group radio-group">
                        <label>Do you own a delivery vehicle?</label>
                        <div class="radio-options">
                            <label><input type="radio" name="ownsVehicle" value="true" required> Yes</label>
                            <label><input type="radio" name="ownsVehicle" value="false"> No</label>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="vehicleType">Vehicle Type:</label>
                        <input type="text" id="vehicleType" name="vehicleType" placeholder="Bike, Car, Van, etc.">
                    </div>
                    
                    <div class="form-group">
                        <label for="vehicleRegistration">Vehicle Registration Number:</label>
                        <input type="text" id="vehicleRegistration" name="vehicleRegistration">
                    </div>
                </fieldset>

                <!-- Work Experience -->
                <fieldset class="form-section">
                    <legend><i class="fas fa-briefcase"></i> Work Experience</legend>
                    <div class="form-group radio-group">
                        <label>Prior delivery experience?</label>
                        <div class="radio-options">
                            <label><input type="radio" name="hasExperience" value="true" required> Yes</label>
                            <label><input type="radio" name="hasExperience" value="false"> No</label>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="yearsExperience">Years of Experience:</label>
                        <input type="number" id="yearsExperience" name="yearsExperience" min="0" max="50" value="0">
                    </div>
                </fieldset>

                <!-- Availability -->
                <fieldset class="form-section">
                    <legend><i class="fas fa-calendar-alt"></i> Availability</legend>
                    <div class="form-group checkbox-group">
                        <label>Working Days Available:</label>
                        <div class="checkbox-options">
                            <label><input type="checkbox" name="workingDays" value="Mon"> Mon</label>
                            <label><input type="checkbox" name="workingDays" value="Tue"> Tue</label>
                            <label><input type="checkbox" name="workingDays" value="Wed"> Wed</label>
                            <label><input type="checkbox" name="workingDays" value="Thu"> Thu</label>
                            <label><input type="checkbox" name="workingDays" value="Fri"> Fri</label>
                            <label><input type="checkbox" name="workingDays" value="Sat"> Sat</label>
                            <label><input type="checkbox" name="workingDays" value="Sun"> Sun</label>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="preferredHours">Preferred Hours:</label>
                        <select id="preferredHours" name="preferredHours" required>
                            <option value="">--Select--</option>
                            <option value="Morning">Morning</option>
                            <option value="Evening">Evening</option>
                            <option value="Full Day">Full Day</option>
                        </select>
                    </div>
                    
                    <div class="form-group radio-group">
                        <label>Work on weekends/holidays?</label>
                        <div class="radio-options">
                            <label><input type="radio" name="willingOnHolidays" value="true" required> Yes</label>
                            <label><input type="radio" name="willingOnHolidays" value="false"> No</label>
                        </div>
                    </div>
                </fieldset>

                <!-- Health Information -->
                <fieldset class="form-section">
                    <legend><i class="fas fa-heartbeat"></i> Health Information</legend>
                    <div class="form-group">
                        <label for="medicalConditions">Medical Conditions:</label>
                        <textarea id="medicalConditions" name="medicalConditions" rows="3" placeholder="Optional"></textarea>
                    </div>
                </fieldset>

                <!-- Emergency Contact -->
                <fieldset class="form-section">
                    <legend><i class="fas fa-phone-alt"></i> Emergency Contact</legend>
                    <div class="form-group">
                        <label for="emergencyContactName">Contact Name:</label>
                        <input type="text" id="emergencyContactName" name="emergencyContactName" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="emergencyContactRelationship">Relationship:</label>
                        <input type="text" id="emergencyContactRelationship" name="emergencyContactRelationship" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="emergencyContactPhone">Phone Number:</label>
                        <input type="tel" id="emergencyContactPhone" name="emergencyContactPhone" required pattern="[0-9]{10,15}">
                    </div>
                </fieldset>

                <!-- Login Credentials -->
                <fieldset class="form-section">
                    <legend><i class="fas fa-key"></i> Login Credentials</legend>
                    <div class="form-group">
                        <label for="username">Username:</label>
                        <input type="text" id="username" name="username" required>
                    </div>
                    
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
                    <button type="submit" class="btn">Register as Deliverer</button>
                    <p>Already have an account? <a href="login.jsp">Login here</a></p>
                </div>
            </form>
        </div>
    </main>

    <!-- Footer (unchanged from index.jsp) -->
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