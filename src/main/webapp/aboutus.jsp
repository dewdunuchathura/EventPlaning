<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
.logo span {
            color: #e74c3c;

<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us</title>
    <style>
        /* Reset and Base Styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Montserrat', Arial, sans-serif;
            line-height: 1.6;
            color: #333;
            background-color: #fff;
        }

        /* Container */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        /* Header */
        header {
            background-color: #2c3e50;
            color: #fff;
            padding: 20px 0;
        }

        .header-content {
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .logo {
            font-size: 28px;
            font-weight: 700;
        }

        /* Hero Section */
        .hero {
            background: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)), url('https://via.placeholder.com/1600x600') center/cover no-repeat;
            height: 400px;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: #fff;
        }

        .hero-content h1 {
            font-size: 48px;
            margin-bottom: 20px;
            font-weight: 700;
        }

        .hero-content p {
            font-size: 20px;
            max-width: 700px;
            margin: 0 auto;
        }

        .section-title {
            text-align: center;
            margin-bottom: 40px;
        }

        .section-title h2 {
            font-size: 32px;
            color: #333;
            position: relative;
            display: inline-block;
            padding-bottom: 10px;
        }

        .section-title h2::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 60px;
            height: 3px;
            background-color: #e74c3c;
        }

        /* Story Section */
        .story-content {
            display: flex;
            align-items: center;
            gap: 50px;
        }

        .story-text {
            flex: 1;
        }

        .story-image {
            flex: 1;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }

        .story-image img {
            width: 100%;
            height: auto;
            display: block;
        }

        /* Approach Section */
        .approach-cards {
            display: flex;
            justify-content: space-between;
            gap: 30px;
            margin-top: 40px;
        }

        .approach-card {
            background-color: #fff;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            flex: 1;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .approach-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
        }

        .approach-card h3 {
            color: #e74c3c;
            margin-bottom: 15px;
            font-size: 22px;
        }

        /* Services Section */
        .services-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 30px;
        }

        .service-item {
            background-color: #fff;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            transition: transform 0.3s ease;
        }

        .service-item:hover {
            transform: translateY(-5px);
        }

        .service-item h3 {
            color: #2c3e50;
            margin-bottom: 15px;
            font-size: 22px;
            display: flex;
            align-items: center;
        }

        .service-icon {
            background-color: #e74c3c;
            color: #fff;
            width: 50px;
            height: 50px;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            font-size: 24px;
        }

        /* Team Section */
        .team-intro {
            text-align: center;
            max-width: 800px;
            margin: 0 auto 50px;
        }

        /* Call to Action */
        .cta {
            background: linear-gradient(to right, #e74c3c, #c0392b);
            color: #fff;
            text-align: center;
            padding: 60px 0;
        }

        .cta h2 {
            font-size: 36px;
            margin-bottom: 20px;
        }

        .cta p {
            max-width: 700px;
            margin: 0 auto 30px;
            font-size: 18px;
        }

        .btn {
            display: inline-block;
            background-color: #fff;
            color: #e74c3c;
            padding: 15px 30px;
            border-radius: 30px;
            text-decoration: none;
            font-weight: 600;
            font-size: 18px;
            transition: all 0.3s ease;
        }

        .btn:hover {
            background-color: #2c3e50;
            color: #fff;
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }

        /* Why Choose Us */
        .features-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 30px;
        }

        .feature-item {
            display: flex;
            gap: 20px;
            margin-bottom: 30px;
        }

        .feature-icon {
            background-color: rgba(231, 76, 60, 0.1);
            color: #e74c3c;
            min-width: 60px;
            height: 60px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
        }

        .feature-text h3 {
            color: #2c3e50;
            margin-bottom: 10px;
            font-size: 20px;
        }

        /* Quote */
        .quote {
            font-style: italic;
            text-align: center;
            font-size: 24px;
            max-width: 800px;
            margin: 40px auto;
            color: #7f8c8d;
        }

        /* Footer */
        footer {
            padding: 60px 0 20px;
            border-top: 1px solid #eee;
        }

        .footer-content {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 40px;
            margin-bottom: 40px;
        }

        .footer-column h3 {
            margin-bottom: 20px;
            font-size: 20px;
            position: relative;
            padding-bottom: 10px;
        }

        .footer-column h3::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 40px;
            height: 2px;
            background-color: #e74c3c;
        }

        .footer-column ul {
            list-style: none;
        }

        .footer-column ul li {
            margin-bottom: 10px;
        }

        .footer-column ul li a {
            color: #666;
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .footer-column ul li a:hover {
            color: #e74c3c;
        }

        .copyright {
            text-align: center;
            padding-top: 20px;
            border-top: 1px solid #eee;
            color: #666;
            font-size: 14px;
        }

        /* Responsive */
        @media (max-width: 992px) {
            .story-content {
                flex-direction: column;
            }

            .approach-cards,
            .features-grid {
                flex-direction: column;
                grid-template-columns: 1fr;
            }

            .services-grid {
                grid-template-columns: 1fr;
            }

            .footer-content {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 768px) {
            .header-content {
                text-align: center;
            }

            .hero-content h1 {
                font-size: 36px;
            }

            .feature-item {
                flex-direction: column;
                text-align: center;
            }

            .feature-icon {
                margin: 0 auto 15px;
            }

            .footer-content {
                grid-template-columns: 1fr;
                text-align: center;
            }

            .footer-column h3::after {
                left: 50%;
                transform: translateX(-50%);
            }
        }
    </style>
</head>
<body>
    <!-- Hero Section -->
    <section class="hero">
        <div class="container hero-content">
            <h1>About Us</h1>
            <p>Transforming ordinary gatherings into extraordinary experiences</p>
        </div>
    </section>

    <!-- Our Story Section -->
    <section class="section">
        <div class="container">
            <div class="section-title">
                <h2>Our Story</h2>
            </div>
            <div class="story-content">
                <div class="story-text">
                    <p>Founded in 2018, we began with a simple vision: to transform ordinary gatherings into extraordinary experiences. What started as a small team of passionate event enthusiasts has grown into a full-service event management company trusted by clients across the country.</p>
                    <p>Our journey has been defined by our commitment to excellence and our passion for creating memorable moments. With each event, we've refined our craft, expanded our network, and deepened our understanding of what makes an event truly unforgettable.</p>
                    <p>Today, we are proud to be recognized as industry leaders, known for our creativity, attention to detail, and flawless execution. Our team has grown, but our dedication to personal service and exceptional results remains unchanged.</p>
                </div>
                <div class="story-image">
                    <img src="https://via.placeholder.com/600x400" alt="EventMasters team">
                </div>
            </div>
        </div>
    </section>

    <!-- Who We Are Section -->
    <section class="section">
        <div class="container">
            <div class="section-title">
                <h2>Who We Are</h2>
            </div>
            <div class="team-intro">
                <p>We are a dedicated team of creative professionals who live and breathe events. Our diverse backgrounds in hospitality, marketing, design, and logistics come together to create a powerhouse of event expertise. We believe that the perfect event is a blend of meticulous planning and inspired creativity.</p>
            </div>
        </div>
    </section>

    <!-- Our Approach Section -->
    <section class="section">
        <div class="container">
            <div class="section-title">
                <h2>Our Approach</h2>
            </div>
            <p>At our company, we believe that every event tells a story. Our approach is built on three key principles:</p>
            <div class="approach-cards">
                <div class="approach-card">
                    <h3>Personal Connection</h3>
                    <p>We take the time to understand your vision, goals, and audience before planning begins. By listening carefully and asking the right questions, we ensure that every detail aligns with your objectives and reflects your unique style.</p>
                </div>
                <div class="approach-card">
                    <h3>Attention to Detail</h3>
                    <p>From the grandest concepts to the smallest details, we ensure nothing is overlooked. Our meticulous planning process covers everything from timing and logistics to aesthetics and atmosphere, creating a cohesive and immersive experience.</p>
                </div>
                <div class="approach-card">
                    <h3>Seamless Execution</h3>
                    <p>Behind every flawless event is a team that anticipates challenges and solves problems before they arise. Our experienced professionals work tirelessly behind the scenes, allowing you to focus on enjoying your event and connecting with your guests.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Our Services Section -->
    <section class="section">
        <div class="container">
            <div class="section-title">
                <h2>Our Services</h2>
            </div>
            <div class="services-grid">
                <div class="service-item">
                    <h3><div class="service-icon">C</div>Corporate Events</h3>
                    <p>Conferences, product launches, team building activities, and company celebrations designed to achieve your business objectives while creating lasting impressions.</p>
                </div>
                <div class="service-item">
                    <h3><div class="service-icon">S</div>Social Gatherings</h3>
                    <p>Weddings, anniversaries, birthday parties, and reunions crafted with personal touches that reflect your style and create meaningful memories.</p>
                </div>
                <div class="service-item">
                    <h3><div class="service-icon">N</div>Non-Profit Events</h3>
                    <p>Fundraisers, galas, and awareness campaigns that maximize impact, engage supporters, and help you achieve your mission.</p>
                </div>
                <div class="service-item">
                    <h3><div class="service-icon">V</div>Virtual & Hybrid Events</h3>
                    <p>Engaging online experiences and mixed-format gatherings that connect participants across distances with innovative technology and interactive elements.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Why Choose Us Section -->
    <section class="section">
        <div class="container">
            <div class="section-title">
                <h2>Why Choose Us</h2>
            </div>
            <div class="features-grid">
                <div class="feature-item">
                    <div class="feature-icon">E</div>
                    <div class="feature-text">
                        <h3>Experience</h3>
                        <p>With over 500 successful events in our portfolio, we have the expertise to handle events of any size and complexity.</p>
                    </div>
                </div>
                <div class="feature-item">
                    <div class="feature-icon">T</div>
                    <div class="feature-text">
                        <h3>Dedicated Team</h3>
                        <p>Your event will be managed by professionals who are passionate about creating unforgettable experiences.</p>
                    </div>
                </div>
                <div class="feature-item">
                    <div class="feature-icon">C</div>
                    <div class="feature-text">
                        <h3>Industry Connections</h3>
                        <p>Our network of trusted vendors and venues allows us to secure the best services at competitive prices.</p>
                    </div>
                </div>
                <div class="feature-item">
                    <div class="feature-icon">I</div>
                    <div class="feature-text">
                        <h3>Innovation</h3>
                        <p>We stay ahead of trends and technologies to bring fresh ideas to your events.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Our Promise Section -->
    <section class="section">
        <div class="container">
            <div class="section-title">
                <h2>Our Promise</h2>
            </div>
            <div class="team-intro">
                <p>When you work with EventMasters, you're not just hiring an event planner – you're gaining a partner committed to bringing your vision to life. We promise to listen carefully, communicate clearly, and deliver beyond your expectations.</p>
                <div class="quote">
                    "The details aren't just details; they make the event." – Our Philosophy
                </div>
            </div>
        </div>
    </section>

    <!-- Call to Action -->
    <section class="cta">
        <div class="container">
            <h2>Let's Create Something Amazing Together</h2>
            <p>Every great event begins with a conversation. Contact us today to discuss how we can help turn your event dreams into reality.</p>
            <a href="#" class="btn">Get in Touch</a>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="footer-content">
                <div class="footer-column">
                    <h3>About Us</h3>
                    <p>Transforming ordinary gatherings into extraordinary experiences since 2018.</p>
                </div>
                <div class="footer-column">
                    <h3>Quick Links</h3>
                    <ul>
                        <li><a href="#">Home</a></li>
                        <li><a href="#">About</a></li>
                        <li><a href="#">Services</a></li>
                        <li><a href="#">Portfolio</a></li>
                        <li><a href="#">Contact</a></li>
                    </ul>
                </div>
                <div class="footer-column">
                    <h3>Services</h3>
                    <ul>
                        <li><a href="#">Corporate Events</a></li>
                        <li><a href="#">Social Gatherings</a></li>
                        <li><a href="#">Non-Profit Events</a></li>
                        <li><a href="#">Virtual Events</a></li>
                    </ul>
                </div>
                <div class="footer-column">
                    <h3>Contact</h3>
                    <ul>
                        <li>123 Event Street</li>
                        <li>New York, NY 10001</li>
                        <li>Phone: (123) 456-7890</li>
                        <li>Email: info@eventmasters.com</li>
                    </ul>
                </div>
            </div>
            <div class="copyright">
                <p>&copy; 2025 All rights reserved.</p>
            </div>
        </div>
    </footer>
</body>
</html>