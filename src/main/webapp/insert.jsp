<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Contact Us - EventHub</title>
  <script src="https://kit.fontawesome.com/YOUR_FA_KIT.js" crossorigin="anonymous"></script>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: Arial, sans-serif;
    }

    body {
      background-color: #f3f4f6;
    }

    .header {
      background-color: #1f2937;
      color: white;
      padding: 15px 20px;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    .logo {
      font-size: 24px;
      font-weight: bold;
    }

    .nav-buttons {
      display: flex;
      gap: 10px;
    }

    .nav-buttons a {
      color: white;
      text-decoration: none;
      padding: 10px 15px;
      border-radius: 5px;
      transition: 0.3s;
    }

    .nav-buttons .login {
      background-color: #3b82f6;
    }

    .nav-buttons .register {
      background-color: #f59e0b;
    }

    .nav-buttons a:hover {
      opacity: 0.8;
    }

    .contact-wrapper {
      display: flex;
      align-items: center;
      justify-content: center;
      height: 80vh;
      width: 100%;
      padding: 20px;
      margin-top: 25px;
    }

    .contact-container {
      width: 45%;
      padding: 30px;
      background: rgba(0, 0, 0, 0.6);
      border-radius: 8px;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
      backdrop-filter: blur(10px);
      color: white;
    }

    .contact-container h2 {
      margin-bottom: 20px;
      font-size: 24px;
      text-align: center;
    }

    .form-group {
      margin-bottom: 15px;
      text-align: left;
    }

    .form-group label {
      font-weight: bold;
    }

    .form-group input,
    .form-group textarea {
      width: 100%;
      padding: 10px;
      margin-top: 5px;
      border: 1px solid #ccc;
      border-radius: 5px;
      outline: none;
    }

    .contact-btn {
      width: 100%;
      padding: 12px;
      background-color: #ef4444;
      color: white;
      border: none;
      border-radius: 5px;
      cursor: pointer;
      font-size: 16px;
      margin-top: 10px;
    }

    .contact-btn:hover {
      background-color: #dc2626;
    }

    /* Style for notification popup */
    .notification {
      position: fixed;
      top: 20px;
      right: 20px;
      background-color: #f44336;
      color: white;
      padding: 15px;
      border-radius: 5px;
      box-shadow: 0 2px 10px rgba(0, 0, 0, 0.3);
      display: none;
      z-index: 1000;
    }

    @media (max-width: 768px) {
      .contact-wrapper {
        flex-direction: column;
        text-align: center;
      }

      .contact-container {
        width: 90%;
      }
    }
  </style>
</head>
<body style="background: url(Images/loginbg.png)">
  <div class="header">
    <div class="logo">EventHub</div>
    <div class="nav-buttons">
      <a href="login.html" class="login">Login</a>
      <a href="register.html" class="register">Register</a>
    </div>
  </div>

  <!-- Notification popup -->
  <div id="notification" class="notification"></div>

  <div class="contact-wrapper">
    <div class="contact-container">
      <h2>Contact Us</h2>
      <form id="contactForm" action="InsertServlet" method="post" onsubmit="return validateForm()">
        <div class="form-group">
          <label for="name">Full Name</label>
          <input type="text" id="name" name="fullname" placeholder="Enter your full name" required />
        </div>

        <div class="form-group">
          <label for="email">Email</label>
          <input type="email" id="email" name="email" placeholder="Enter your email" required />
        </div>

        <div class="form-group">
          <label for="phone">Phone Number</label>
          <input type="tel" id="phone" name="contact_number" placeholder="Enter your phone number" required />
        </div>

        <div class="form-group">
          <label for="message">Message</label>
          <textarea id="message" name="message" placeholder="Enter your message" rows="4" required></textarea>
        </div>

        <button type="submit" class="contact-btn">Send Message</button>
      </form>
    </div>
  </div>

  <script>
    function validateForm() {
      // Get form values
      const email = document.getElementById('email').value;
      const phone = document.getElementById('phone').value;
      
      // Email validation
      const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
      if (!emailRegex.test(email)) {
        showNotification("Please enter a valid email address");
        return false;
      }
      
      // Phone validation - must be 10 digits
      const phoneRegex = /^[0-9]{10}$/;
      if (!phoneRegex.test(phone)) {
        alert("Phone number must be 10 digits");
        return false;
      }
      
      return true;
    }
    
    function showNotification(message) {
      const notification = document.getElementById('notification');
      notification.textContent = message;
      
      
    
      setTimeout(function() {
        notification.style.display = 'none';
      }, 3000);
    }
  </script>
</body>
</html>