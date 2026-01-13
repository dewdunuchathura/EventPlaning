<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%@ page import="UserPackage.UserModel" %>
<% 
   UserModel user = (UserModel) session.getAttribute("user"); 
   String userEmail = user != null ? user.getEmail() : ""; 
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Event Request Form</title>
    <style>
        :root {
            --primary: #2c3e50;
            --primary-color: #3b82f6;
            --secondary: #3498db;
            --accent: #e74c3c;
            --light: #ecf0f1;
            --white: #ffffff;
            --dark: #2c3e50;
            --dark-color: #1f2937;
            --success: #2ecc71;
            --shadow: 0 4px 6px rgba(0,0,0,0.1), 0 1px 3px rgba(0,0,0,0.08);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
            color: #333;
            line-height: 1.6;
            position: relative;
            overflow-x: hidden;
            min-height: 100vh;
        }

        .container {
            max-width: 800px;
            margin: 2rem auto;
            padding: 0 15px;
            position: relative;
            z-index: 1;
        }

        /* Header */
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

        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        /* Background Elements */
        .bg-shape {
            position: absolute;
            border-radius: 50%;
            z-index: -1;
        }

        .bg-shape-1 {
            top: -100px;
            right: -100px;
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
                transform: translate(0, 0);
            }
            50% {
                transform: translate(10px, 10px);
            }
            100% {
                transform: translate(0, 0);
            }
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

        .nav-buttons .home {
            background-color: var(--primary-color);
        }

        .nav-buttons .request {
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
        /* Form Styling */
        .form-container {
            background-color: var(--white);
            border-radius: 8px;
            box-shadow: var(--shadow);
            padding: 2rem;
            margin-top: 2rem;
            position: relative;
            overflow: hidden;
        }

        .form-header {
            margin-bottom: 2rem;
            text-align: center;
            color: var(--primary);
            position: relative;
        }

        .form-header::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 3px;
            background-color: var(--secondary);
            border-radius: 3px;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: var(--dark);
        }

        .form-control {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 1rem;
            transition: border-color 0.3s, box-shadow 0.3s;
        }

        .form-control:focus {
            border-color: var(--secondary);
            outline: none;
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.2);
        }

        .form-control[readonly] {
            background-color: #f8f9fa;
            cursor: not-allowed;
        }

        textarea.form-control {
            min-height: 120px;
            resize: vertical;
        }

        .btn {
            display: inline-block;
            font-weight: 500;
            text-align: center;
            white-space: nowrap;
            vertical-align: middle;
            user-select: none;
            border: 1px solid transparent;
            padding: 0.75rem 1.5rem;
            font-size: 1rem;
            line-height: 1.5;
            border-radius: 4px;
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .btn-primary {
            color: var(--white);
            background-color: var(--secondary);
            border-color: var(--secondary);
        }

        .btn-primary:hover {
            background-color: #2980b9;
            border-color: #2980b9;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        .btn-primary:active {
            transform: translateY(0);
            box-shadow: none;
        }

        .form-footer {
            text-align: center;
            margin-top: 2rem;
        }
    </style>
    <script>
        function validateForm() {
            const mobile = document.forms["eventForm"]["mobile"].value;
            const participantCount = document.forms["eventForm"]["participantCount"].value;
            
            const mobilePattern = /^\d{10}$/;
            if (!mobilePattern.test(mobile)) {
                alert("Please enter a valid 10-digit mobile number.");
                return false;
            }
            
            if (participantCount <= 0) {
                alert("Participant count must be greater than 0.");
                return false;
            }
            
            return true;
        }
    </script>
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
            <a href="EventUiServlet" class="home">
                <svg class="icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path>
                    <polyline points="9 22 9 12 15 12 15 22"></polyline>
                </svg>
                All events
            </a>
        </div>
    </div>

    <!-- Main Content -->
    <div class="container">
        <div class="form-container">
            <h2 class="form-header">Request to Host an Event</h2>
            
            <form name="eventForm" action="EventRequestServlet" method="post" onsubmit="return validateForm()">
                <div class="form-group">
                    <label class="form-label" for="name">User Name</label>
                    <input type="text" id="name" class="form-control" name="name" required pattern="[A-Za-z ]{2,}" title="Name must be at least 2 characters and contain only letters and spaces.">
                </div>
                
                <div class="form-group">
                    <label class="form-label" for="email">Email</label>
                    <input type="email" id="email" class="form-control" name="email" value="<%= userEmail %>" readonly>
                </div>
                
                <div class="form-group">
                    <label class="form-label" for="mobile">Mobile Number</label>
                    <input type="text" id="mobile" class="form-control" name="mobile" required pattern="\d{10}" title="Enter a valid 10-digit mobile number.">
                </div>
                
                <div class="form-group">
                    <label class="form-label" for="eventDetails">Event Details</label>
                    <textarea id="eventDetails" class="form-control" name="eventDetails" required minlength="10" maxlength="500" title="Event details must be between 10 to 500 characters."></textarea>
                </div>
                
                <div class="form-group">
                    <label class="form-label" for="participantCount">Number of Participants</label>
                    <input type="number" id="participantCount" class="form-control" name="participantCount" required min="1" max="1000">
                </div>
                
                <div class="form-footer">
                    <button type="submit" class="btn btn-primary">Submit Request</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>