<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Register | EventHub</title>
<style>
  /* Base Styles */
  * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  }

  :root {
    --primary-color: #3b82f6;
    --secondary-color: #f59e0b;
    --accent-color: #ef4444;
    --dark-color: #1f2937;
    --light-color: #f3f4f6;
    --success-color: #10b981;
    --text-color: #374151;
    --text-light: #6b7280;
    --white: #ffffff;
    --shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
    --transition: all 0.3s ease;
  }

  body {
    background-color: var(--light-color);
    color: var(--text-color);
    min-height: 100vh;
    position: relative;
    overflow-x: hidden;
  }

  /* Background Elements */
  .bg-shape {
    position: absolute;
    border-radius: 50%;
    z-index: -1;
  }

  .bg-shape-1 {
    top: -100px;
    width: 300px;
    height: 300px;
    background: linear-gradient(135deg, rgba(59, 130, 246, 0.2), rgba(59, 130, 246, 0.1));
    animation: float 8s ease-in-out infinite;
  }

  .bg-shape-2 {
    bottom: -150px;
    left: -150px;
    width: 400px;
    height: 400px;
    background: linear-gradient(135deg, rgba(245, 158, 11, 0.2), rgba(245, 158, 11, 0.1));
    animation: float 10s ease-in-out infinite reverse;
  }

  .bg-shape-3 {
    top: 40%;
    right: 10%;
    width: 200px;
    height: 200px;
    background: linear-gradient(135deg, rgba(239, 68, 68, 0.15), rgba(239, 68, 68, 0.05));
    animation: float 12s ease-in-out infinite 1s;
  }

  @keyframes float {
    0% {
      transform: translateY(0) rotate(0deg);
    }
    50% {
      transform: translateY(-20px) rotate(5deg);
    }
    100% {
      transform: translateY(0) rotate(0deg);
    }
  }

  /* Header Styles */
  .header {
    background-color: var(--dark-color);
    color: var(--white);
    padding: 1rem 2rem;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: var(--shadow);
    position: sticky;
    top: 0;
    z-index: 100;
    animation: slideDown 0.5s ease-out forwards;
  }

  @keyframes slideDown {
    from {
      transform: translateY(-100%);
    }
    to {
      transform: translateY(0);
    }
  }

  .logo {
    font-size: 1.5rem;
    font-weight: bold;
    display: flex;
    align-items: center;
    gap: 0.5rem;
  }

  .logo-icon {
    display: inline-block;
    width: 24px;
    height: 24px;
    background-color: var(--white);
    border-radius: 50%;
    position: relative;
  }

  .logo-icon::before,
  .logo-icon::after {
    content: '';
    position: absolute;
    background-color: var(--dark-color);
  }

  .logo-icon::before {
    width: 2px;
    height: 10px;
    top: 7px;
    left: 11px;
  }

  .logo-icon::after {
    width: 10px;
    height: 2px;
    top: 11px;
    left: 7px;
  }

  .nav-buttons {
    display: flex;
    gap: 1rem;
  }

  .nav-buttons a {
    color: var(--white);
    text-decoration: none;
    padding: 0.5rem 1rem;
    border-radius: 0.375rem;
    transition: var(--transition);
    position: relative;
    overflow: hidden;
  }

  .nav-buttons .login {
    background-color: var(--primary-color);
  }

  .nav-buttons .register {
    background-color: var(--secondary-color);
  }

  .nav-buttons a:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  }

  .nav-buttons a::after {
    content: '';
    position: absolute;
    top: 50%;
    left: 50%;
    width: 5px;
    height: 5px;
    background: rgba(255, 255, 255, 0.5);
    opacity: 0;
    border-radius: 100%;
    transform: scale(1, 1) translate(-50%);
    transform-origin: 50% 50%;
  }

  .nav-buttons a:hover::after {
    animation: ripple 1s ease-out;
  }

  @keyframes ripple {
    0% {
      transform: scale(0, 0);
      opacity: 0.5;
    }
    100% {
      transform: scale(20, 20);
      opacity: 0;
    }
  }

  /* Main Content */
  .register-wrapper {
    display: flex;
    flex-direction: row;
    justify-content: center;
    align-items: center;
    min-height: calc(100vh - 4rem);
    padding: 2rem;
    gap: 3rem;
    position: relative;
  }

  /* Left Side - Features */
  .features-container {
    flex: 1;
    max-width: 400px;
    background: rgba(255, 255, 255, 0.8);
    backdrop-filter: blur(10px);
    border-radius: 1rem;
    padding: 2rem;
    box-shadow: var(--shadow);
    display: none; /* Hidden on mobile */
    animation: fadeInLeft 0.8s ease-out forwards;
  }

  @keyframes fadeInLeft {
    from {
      opacity: 0;
      transform: translateX(-30px);
    }
    to {
      opacity: 1;
      transform: translateX(0);
    }
  }

  .features-icon {
    width: 80px;
    height: 80px;
    background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
    border-radius: 50%;
    margin: 0 auto 1.5rem;
    display: flex;
    align-items: center;
    justify-content: center;
    color: var(--white);
    font-size: 2rem;
    animation: pulse 2s infinite;
  }

  @keyframes pulse {
    0% {
      transform: scale(1);
      box-shadow: 0 0 0 0 rgba(59, 130, 246, 0.7);
    }
    70% {
      transform: scale(1.05);
      box-shadow: 0 0 0 10px rgba(59, 130, 246, 0);
    }
    100% {
      transform: scale(1);
      box-shadow: 0 0 0 0 rgba(59, 130, 246, 0);
    }
  }

  .features-title {
    text-align: center;
    font-size: 1.5rem;
    margin-bottom: 1rem;
    color: var(--dark-color);
  }

  .features-description {
    text-align: center;
    color: var(--text-light);
    margin-bottom: 1.5rem;
    line-height: 1.6;
  }

  .feature-list {
    list-style: none;
  }

  .feature-item {
    display: flex;
    align-items: center;
    margin-bottom: 1rem;
    opacity: 0;
    transform: translateY(10px);
    animation: fadeInUp 0.5s ease-out forwards;
  }

  .feature-item:nth-child(1) { animation-delay: 0.3s; }
  .feature-item:nth-child(2) { animation-delay: 0.5s; }
  .feature-item:nth-child(3) { animation-delay: 0.7s; }
  .feature-item:nth-child(4) { animation-delay: 0.9s; }

  .feature-icon {
    width: 24px;
    height: 24px;
    background-color: rgba(16, 185, 129, 0.1);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    margin-right: 0.75rem;
    color: var(--success-color);
    flex-shrink: 0;
  }

  .feature-text {
    font-size: 0.9rem;
  }

  /* Right Side - Form */
  .register-container {
    flex: 1;
    max-width: 450px;
    background: rgba(31, 41, 55, 0.85);
    backdrop-filter: blur(10px);
    border-radius: 1rem;
    padding: 2rem;
    color: var(--white);
    box-shadow: var(--shadow);
    position: relative;
    overflow: hidden;
    animation: fadeInUp 0.8s ease-out forwards;
    transform: translateY(20px);
    opacity: 0;
  }

  @keyframes fadeInUp {
    to {
      transform: translateY(0);
      opacity: 1;
    }
  }

  /* Decorative elements */
  .register-container::before,
  .register-container::after {
    content: '';
    position: absolute;
    border-radius: 50%;
    z-index: 0;
  }

  .register-container::before {
    width: 150px;
    height: 150px;
    background: linear-gradient(135deg, rgba(59, 130, 246, 0.3), rgba(59, 130, 246, 0.1));
    top: -75px;
    right: -75px;
  }

  .register-container::after {
    width: 100px;
    height: 100px;
    background: linear-gradient(135deg, rgba(245, 158, 11, 0.3), rgba(245, 158, 11, 0.1));
    bottom: -50px;
    left: -50px;
  }

  .register-container h2 {
    text-align: center;
    margin-bottom: 1.5rem;
    font-size: 1.75rem;
    position: relative;
    z-index: 1;
  }

  .form-group {
    margin-bottom: 1.25rem;
    position: relative;
    z-index: 1;
    opacity: 0;
    transform: translateY(10px);
    animation: fadeInUp 0.5s ease-out forwards;
  }

  .form-group:nth-child(1) { animation-delay: 0.1s; }
  .form-group:nth-child(2) { animation-delay: 0.2s; }
  .form-group:nth-child(3) { animation-delay: 0.3s; }
  .form-group:nth-child(4) { animation-delay: 0.4s; }
  .form-group:nth-child(5) { animation-delay: 0.5s; }
  .form-group:nth-child(6) { animation-delay: 0.6s; }

  .form-group label {
    display: block;
    margin-bottom: 0.5rem;
    font-weight: 500;
    display: flex;
    align-items: center;
    gap: 0.5rem;
  }

  .form-group input {
    width: 100%;
    padding: 0.75rem 1rem;
    border: 2px solid transparent;
    border-radius: 0.375rem;
    background-color: rgba(255, 255, 255, 0.1);
    color: var(--white);
    outline: none;
    transition: var(--transition);
  }

  .form-group input:focus {
    border-color: var(--primary-color);
    background-color: rgba(255, 255, 255, 0.15);
    box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.3);
  }

  .form-group input::placeholder {
    color: rgba(255, 255, 255, 0.5);
  }

  .register-btn {
    width: 100%;
    padding: 0.875rem;
    background-color: var(--accent-color);
    color: var(--white);
    border: none;
    border-radius: 0.375rem;
    font-size: 1rem;
    font-weight: 500;
    cursor: pointer;
    transition: var(--transition);
    position: relative;
    overflow: hidden;
    z-index: 1;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 0.5rem;
    margin-top: 1rem;
    opacity: 0;
    transform: translateY(10px);
    animation: fadeInUp 0.5s ease-out forwards 0.7s;
  }

  .register-btn:hover {
    background-color: #dc2626;
    transform: translateY(-2px);
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  }

  .register-btn:active {
    transform: translateY(0);
  }

  .register-btn::after {
    content: '';
    position: absolute;
    top: 50%;
    left: 50%;
    width: 5px;
    height: 5px;
    background: rgba(255, 255, 255, 0.5);
    opacity: 0;
    border-radius: 100%;
    transform: scale(1, 1) translate(-50%);
    transform-origin: 50% 50%;
  }

  .register-btn:hover::after {
    animation: ripple 1s ease-out;
  }

  /* Success Message */
  .success-message {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background-color: var(--dark-color);
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding: 2rem;
    border-radius: 1rem;
    transform: translateY(100%);
    transition: transform 0.5s ease-out;
    z-index: 10;
  }

  .success-message.show {
    transform: translateY(0);
  }

  .success-icon {
    width: 80px;
    height: 80px;
    background-color: rgba(16, 185, 129, 0.2);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    margin-bottom: 1.5rem;
    color: var(--success-color);
    font-size: 2rem;
  }

  .success-title {
    font-size: 1.5rem;
    margin-bottom: 0.5rem;
    text-align: center;
  }

  .success-description {
    text-align: center;
    margin-bottom: 1.5rem;
    color: rgba(255, 255, 255, 0.7);
  }

  .back-btn {
    padding: 0.75rem 1.5rem;
    background-color: var(--primary-color);
    color: var(--white);
    border: none;
    border-radius: 0.375rem;
    font-size: 1rem;
    cursor: pointer;
    transition: var(--transition);
  }

  .back-btn:hover {
    background-color: #2563eb;
    transform: translateY(-2px);
  }

  /* Icons */
  .icon {
    display: inline-block;
    width: 1em;
    height: 1em;
    stroke-width: 0;
    stroke: currentColor;
    fill: currentColor;
  }

  /* Responsive Styles */
  @media (min-width: 768px) {
    .features-container {
      display: block;
    }
  }

  @media (max-width: 767px) {
    .register-wrapper {
      padding: 1rem;
    }
    
    .register-container {
      max-width: 100%;
    }
  }

  /* Loading Animation */
  .loading {
    display: inline-block;
    width: 1.5rem;
    height: 1.5rem;
    border: 3px solid rgba(255, 255, 255, 0.3);
    border-radius: 50%;
    border-top-color: white;
    animation: spin 1s ease-in-out infinite;
    display: none;
  }

  @keyframes spin {
    to { transform: rotate(360deg); }
  }

  .register-btn.loading .loading {
    display: inline-block;
  }

  .register-btn.loading span {
    display: none;
  }
</style>
</head>
<body>
  <!-- Background Shapes -->
  <div class="bg-shape bg-shape-1"></div>
  <div class="bg-shape bg-shape-2"></div>
  <div class="bg-shape bg-shape-3"></div>

  <!-- Header -->
  <div class="header">
    <div class="logo">
      <div class="logo-icon"></div>
      EventHub
    </div>
    <div class="nav-buttons">
      <a href="login.jsp" class="login">Login</a>
      <a href="Register.jsp" class="register">Register</a>
    </div>
  </div>

  <!-- Main Content -->
  <div class="register-wrapper">
    <!-- Left Side - Features -->
    <div class="features-container">
      <div class="features-icon">
        <svg class="icon" viewBox="0 0 24 24">
          <path d="M19 4h-4V2h-6v2H5c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h14c1.1 0 2-.9 2-2V6c0-1.1-.9-2-2-2zm0 16H5V6h14v14z"></path>
          <path d="M12 8c-2.21 0-4 1.79-4 4s1.79 4 4 4 4-1.79 4-4-1.79-4-4-4zm0 6c-1.1 0-2-.9-2-2s.9-2 2-2 2 .9 2 2-.9 2-2 2z"></path>
        </svg>
      </div>
      <h3 class="features-title">Join EventHub Today</h3>
      <p class="features-description">Create, discover, and attend amazing events with our platform. Sign up now to get started!</p>
      
      <ul class="feature-list">
        <li class="feature-item">
          <div class="feature-icon">✓</div>
          <span class="feature-text">Create and manage your own events</span>
        </li>
        <li class="feature-item">
          <div class="feature-icon">✓</div>
          <span class="feature-text">Discover events in your area</span>
        </li>
        <li class="feature-item">
          <div class="feature-icon">✓</div>
          <span class="feature-text">Connect with other attendees</span>
        </li>
        <li class="feature-item">
          <div class="feature-icon">✓</div>
          <span class="feature-text">Get personalized recommendations</span>
        </li>
      </ul>
    </div>

    <!-- Right Side - Registration Form -->
    <div class="register-container">
      <h2>Register</h2>
      <form id="registerForm" action="UserInsertServlet" method="post">
        <div class="form-group">
          <label for="name">
            <svg class="icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
              <circle cx="12" cy="7" r="4"></circle>
            </svg>
            Full Name
          </label>
          <input type="text" name="name" id="name" placeholder="John Doe" required>
        </div>
        
        <div class="form-group">
          <label for="email">
            <svg class="icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path>
              <polyline points="22,6 12,13 2,6"></polyline>
            </svg>
            Email
          </label>
          <input type="email" name="email" id="email" placeholder="you@example.com" required>
        </div>
        
        <div class="form-group">
          <label for="phone">
            <svg class="icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"></path>
            </svg>
            Phone Number
          </label>
          <input type="text" name="phone" id="phone" placeholder="+1 (555) 123-4567" required>
        </div>
        
        <div class="form-group">
          <label for="NIC">
            <svg class="icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <rect x="1" y="4" width="22" height="16" rx="2" ry="2"></rect>
              <line x1="1" y1="10" x2="23" y2="10"></line>
            </svg>
            NIC Number
          </label>
          <input type="text" name="NIC" id="NIC" placeholder="123456789X" required>
        </div>
        
        <div class="form-group">
          <label for="password">
            <svg class="icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
              <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
            </svg>
            Password
          </label>
          <input type="password" name="password" id="password" placeholder="••••••••" required>
        </div>
        
        <button type="submit" class="register-btn" id="submitBtn">
          <span>Submit</span>
          <div class="loading"></div>
          <svg class="icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <line x1="5" y1="12" x2="19" y2="12"></line>
            <polyline points="12 5 19 12 12 19"></polyline>
          </svg>
        </button>
      </form>

      <!-- Success Message (Hidden by default) -->
      <div class="success-message" id="successMessage">
        <div class="success-icon">✓</div>
        <h3 class="success-title">Registration Successful!</h3>
        <p class="success-description">Thank you for joining EventHub. You can now log in to your account.</p>
        <button class="back-btn" id="backBtn">Back to Register</button>
      </div>
    </div>
  </div>

  
</body>
</html>