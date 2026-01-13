<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%@ page import="UserPackage.UserModel" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EventFlow - Professional Event Management</title>
    <style>
      
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: #f5f5f5;
        }
        
        /* Header Styles */
        .header {
            background-color: rgba(30, 41, 59, 0.9);
            padding: 15px 0;
            position: fixed;
            width: 100%;
            z-index: 100;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
        }
        
        .container {
            width: 90%;
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .logo {
            display: flex;
            align-items: center;
            color: #60a5e6;
            text-decoration: none;
            font-size: 24px;
            font-weight: bold;
        }
        
        .logo img {
            height: 36px;
            margin-right: 10px;
        }
        
        .nav-links {
            display: flex;
            gap: 20px;
        }
        
        .nav-links a {
            color: #fff;
            text-decoration: none;
            padding: 8px 12px;
            transition: all 0.3s ease;
        }
        
        .nav-links a:hover {
            color: #60a5e6;
        }
        
        .auth-buttons {
            display: flex;
            gap: 10px;
        }
        
        .btn {
            padding: 8px 20px;
            border-radius: 4px;
            border: none;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .btn-login {
            background-color: transparent;
            color: #fff;
            border: 1px solid #60a5e6;
        }
        
        .btn-login:hover {
            background-color: rgba(96, 165, 230, 0.1);
        }
        
        .btn-register {
            background-color: #60a5e6;
            color: #ffffff;
        }
        
        .btn-register:hover {
            background-color: #4a8ecc;
        }
        
        /* Carousel Section */
        .carousel {
            height: 100vh;
            position: relative;
            overflow: hidden;
        }
        
        .carousel-slide {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            opacity: 0;
            transition: opacity 1s ease-in-out;
            background-size: cover;
            background-position: center;
            display: flex;
            align-items: center;
        }
        
        .carousel-slide.active {
            opacity: 1;
        }
        
        .overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.5);
        }
        
        .content {
            position: relative;
            z-index: 2;
            color: #fff;
            width: 90%;
            max-width: 600px;
            margin-left: 10%;
            padding-top: 60px;
        }
        
        .content h1 {
            font-size: 48px;
            margin-bottom: 20px;
            color: #60a5e6;
        }
        
        .content p {
            font-size: 18px;
            margin-bottom: 30px;
            line-height: 1.6;
        }
        
        .cta-buttons {
            display: flex;
            gap: 15px;
        }
        
        .btn-primary {
            background-color: #60a5e6;
            color: #ffffff;
            padding: 12px 30px;
            font-size: 16px;
        }
        
        .btn-primary:hover {
            background-color: #4a8ecc;
        }
        
        .btn-secondary {
            background-color: transparent;
            color: #fff;
            border: 1px solid #fff;
            padding: 12px 30px;
            font-size: 16px;
        }
        
        .btn-secondary:hover {
            background-color: rgba(255, 255, 255, 0.1);
        }
        
        /* Welcome Message */
        .welcome-message {
            background-color: rgba(255, 255, 255, 0.1);
            padding: 12px;
            margin-top: 20px;
            border-radius: 4px;
            text-align: center;
            color: #fff;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
        
        /* Services Section */
        .section {
            padding: 5rem 5%;
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .section-title {
            text-align: center;
            margin-bottom: 3rem;
        }
        
        .section-title h2 {
            font-size: 36px;
            color: #1e293b;
            position: relative;
            display: inline-block;
            margin-bottom: 1rem;
        }
        
        .section-title h2::after {
            content: '';
            position: absolute;
            width: 50%;
            height: 3px;
            background-color: #60a5e6;
            bottom: -10px;
            left: 25%;
        }
        
        .section-title p {
            color: #64748b;
            font-size: 18px;
        }
        
        .services-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(270px, 1fr));
            gap: 25px;
        }
        
        .service-card {
            background-color: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .service-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }
        
        .service-img {
            height: 200px;
            overflow: hidden;
        }
        
        .service-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        
        .service-card:hover .service-img img {
            transform: scale(1.05);
        }
        
        .service-content {
            padding: 1.8rem;
        }
        
        .service-content h3 {
            font-size: 20px;
            margin-bottom: 12px;
            color: #1e293b;
        }
        
        .service-content p {
            color: #64748b;
            line-height: 1.6;
        }
        
        /* Call to Action */
        .cta {
            background-color: #1e293b;
            color: white;
            text-align: center;
            padding: 5rem 2rem;
        }
        
        .cta h2 {
            font-size: 36px;
            margin-bottom: 15px;
            color: #60a5e6;
        }
        
        .cta p {
            font-size: 18px;
            margin-bottom: 30px;
            max-width: 700px;
            margin-left: auto;
            margin-right: auto;
            color: #e2e8f0;
        }
        
        .btn-white {
            background-color: #60a5e6;
            color: #ffffff;
            padding: 12px 30px;
            border-radius: 4px;
            font-weight: 600;
            transition: background-color 0.3s ease;
            font-size: 16px;
            border: none;
            cursor: pointer;
        }
        
        .btn-white:hover {
            background-color: #4a8ecc;
        }
        
        /* Footer */
        footer {
            background-color: #0f172a;
            color: #e2e8f0;
            padding: 4rem 5%;
        }
        
        .footer-content {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 3rem;
        }
        
        .footer-column h3 {
            font-size: 20px;
            margin-bottom: 1.5rem;
            position: relative;
            padding-bottom: 0.8rem;
            color: #60a5e6;
        }
        
        .footer-column h3::after {
            content: '';
            position: absolute;
            width: 50px;
            height: 2px;
            background-color: #60a5e6;
            bottom: 0;
            left: 0;
        }
        
        .footer-column p {
            color: #94a3b8;
            line-height: 1.6;
        }
        
        .footer-links {
            list-style: none;
        }
        
        .footer-links li {
            margin-bottom: 0.8rem;
        }
        
        .footer-links li a {
            color: #94a3b8;
            transition: color 0.3s ease;
            text-decoration: none;
        }
        
        .footer-links li a:hover {
            color: #60a5e6;
        }
        
        .footer-bottom {
            text-align: center;
            padding-top: 3rem;
            color: #64748b;
            font-size: 0.9rem;
            max-width: 1200px;
            margin: 0 auto;
            border-top: 1px solid #334155;
            margin-top: 3rem;
            padding-top: 1.5rem;
        }
        
        /* Responsive */
        @media (max-width: 768px) {
            .nav-links {
                display: none;
            }
            
            .content {
                margin-left: 5%;
            }
            
            .content h1 {
                font-size: 36px;
            }
            
            .services-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <header class="header">
        <div class="container">
            <nav class="nav">
                <a href="#" class="logo">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <path d="M19 4H5C3.89543 4 3 4.89543 3 6V20C3 21.1046 3.89543 22 5 22H19C20.1046 22 21 21.1046 21 20V6C21 4.89543 20.1046 4 19 4Z" stroke="#60a5e6" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                        <path d="M16 2V6M8 2V6M3 10H21M8 14H8.01M12 14H12.01M16 14H16.01M8 18H8.01M12 18H12.01M16 18H16.01" stroke="#60a5e6" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                    </svg>
                    Event<span style="color: #ff006e;">Hub</span>
                </a>
                <div class="nav-links">
                    <a href="Home.jsp">Home</a>
                    <a href="EventUiServlet">Events</a>
                    <a href="aboutus.jsp">About</a>
                     <a href="insert.jsp">Help Center</a>
                </div>
                <%
                UserModel user = (UserModel) session.getAttribute("user");
                UserModel admin = (UserModel) session.getAttribute("admin");
                boolean loggedIn = (user != null || admin != null);
                %>
                
                <div class="auth-buttons">
                    <% if (loggedIn) { %>
                    <a href="profile.jsp" class="btn btn-login">Profile</a>
                    <a href="LogoutServlet" class="btn btn-register">Logout</a>
                    <% } else { %>
                    <a href="login.jsp" class="btn btn-login">Login</a>
                    <a href="Register.jsp" class="btn btn-register">Register</a>
                    <% } %>
                </div>
            </nav>
        </div>
    </header>

    <!-- Carousel Section -->
    <section class="carousel">
        <div class="carousel-slide active" style="background-image: url('Images/home1.jpeg');">
            <div class="overlay"></div>
            <div class="container">
                <div class="content">
                    <h1>Create Unforgettable Experiences</h1>
                    <p>Professional event planning and management services for corporate, social, and special occasions</p>
                    <div class="cta-buttons">
                        <% if (loggedIn) { %>
                        <a href="EventUiServlet" class="btn btn-primary">Manage Events</a>
                        <% } else { %>
                        <a href="login.jsp" class="btn btn-primary">Get Started</a>
                        <% } %>
                        <a href="#services" class="btn btn-secondary">Our Services</a>
                    </div>
                    <% if (loggedIn) { %>
                    <div class="welcome-message">
                        <% if (user != null) { %>
                        <p>Welcome back, <strong><%= user.getName() %></strong>!</p>
                        <% } else if (admin != null) { %>
                        <p>Welcome back, <strong><%= admin.getName() %> (Admin)</strong>!</p>
                        <% } %>
                    </div>
                    <% } %>
                </div>
            </div>
        </div>
        <div class="carousel-slide" style="background-image: url('Images/home2.jpeg');">
            <div class="overlay"></div>
            <div class="container">
                <div class="content">
                    <h1>Find Your Next Experience</h1>
                    <p>Browse through our premium event planning services. Connect with like-minded people and create unforgettable memories.</p>
                    <div class="cta-buttons">
                        <% if (loggedIn) { %>
                        <a href="EventUiServlet" class="btn btn-primary">Browse Events</a>
                        <% } else { %>
                        <a href="login.jsp" class="btn btn-primary">Browse Events</a>
                        <% } %>
                        <a href="#services" class="btn btn-secondary">Learn More</a>
                    </div>
                </div>
            </div>
        </div>
        <div class="carousel-slide" style="background-image: url('Images/home3.jpg');">
            <div class="overlay"></div>
            <div class="container">
                <div class="content">
                    <h1>Professional Event Planning</h1>
                    <p>From corporate gatherings to social celebrations, we deliver exceptional experiences tailored to your needs.</p>
                    <div class="cta-buttons">
                        <% if (loggedIn) { %>
                        <a href="EventUiServlet" class="btn btn-primary">Plan Your Event</a>
                        <% } else { %>
                        <a href="login.jsp" class="btn btn-primary">Plan Your Event</a>
                        <% } %>
                        <a href="#contact" class="btn btn-secondary">Contact Us</a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Services Section -->
    <section class="section" id="services">
        <div class="section-title">
            <h2>Our Services</h2>
            <p>We offer comprehensive event management solutions tailored to your needs</p>
        </div>
        <div class="services-grid">
            <div class="service-card">
                <div class="service-img">
                    <img src="Images/home4.jpeg" alt="Corporate Events">
                </div>
                <div class="service-content">
                    <h3>Corporate Events</h3>
                    <p>Product launches, conferences, team building activities, and corporate gatherings designed to impress.</p>
                </div>
            </div>
            <div class="service-card">
                <div class="service-img">
                    <img src="Images/home5.jpg" alt="Weddings">
                </div>
                <div class="service-content">
                    <h3>Weddings</h3>
                    <p>From intimate ceremonies to grand celebrations, we create the perfect setting for your special day.</p>
                </div>
            </div>
            <div class="service-card">
                <div class="service-img">
                    <img src="Images/home6.jpeg" alt="Social Gatherings">
                </div>
                <div class="service-content">
                    <h3>Social Gatherings</h3>
                    <p>Birthday parties, anniversaries, reunions, and other special occasions that create lasting memories.</p>
                </div>
            </div>
            <div class="service-card">
                <div class="service-img">
                    <img src="Images/images7.jpeg" alt="Concerts & Festivals">
                </div>
                <div class="service-content">
                    <h3>Concerts & Festivals</h3>
                    <p>Music events, cultural festivals, and entertainment shows with professional sound and lighting.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Call to Action -->
    <section class="cta">
        <div class="container">
            <h2>Ready to Plan Your Next Event?</h2>
            <p>Start using our Event Management System today</p>
            
            <% if (loggedIn) { %>
            <a href="EventUiServlet" class="btn-white">Manage Events</a>
            <% } else { %>
            <a href="login.jsp" class="btn-white">Login Now</a>
            <% } %>
        </div>
    </section>

    <!-- Footer -->
    <footer id="contact">
        <div class="footer-content">
            <div class="footer-column">
                <h3>EventHub</h3>
                <p>Professional event planning and management services for any occasion. We create unforgettable experiences tailored to your needs.</p>
            </div>
            <div class="footer-column">
                <h3>Quick Links</h3>
                <ul class="footer-links">
                    <li><a href="home.jsp">Home</a></li>
                    <li><a href="EventUiServlet">Events</a></li>
                    <% if (loggedIn) { %>
                    <li><a href="profile.jsp">Profile</a></li>
                    <li><a href="LogoutServlet">Logout</a></li>
                    <% } else { %>
                    <li><a href="login.jsp">Login</a></li>
                    <% } %>
                </ul>
            </div>
            <div class="footer-column">
                <h3>Contact Us</h3>
                <ul class="footer-links">
                    <li>123 Isurupura RD</li>
                    <li>Malabe </li>
                    <li>Phone: 076736563</li>
                    <li>Email: info@eventhub.com</li>
                </ul>
            </div>
        </div>
        <div class="footer-bottom">
            <p>&copy; 2025 EventHub. All Rights Reserved.</p>
        </div>
    </footer>

    <script>
        // Carousel functionality
        document.addEventListener('DOMContentLoaded', function() {
            const slides = document.querySelectorAll('.carousel-slide');
            let currentSlide = 0;
            
            function nextSlide() {
                slides[currentSlide].classList.remove('active');
                currentSlide = (currentSlide + 1) % slides.length;
                slides[currentSlide].classList.add('active');
            }
            
            // Change slide every 5 seconds
            setInterval(nextSlide, 5000);
        });
    </script>
</body>
</html>