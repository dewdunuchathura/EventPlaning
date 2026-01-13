<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create New Account | Event Planner</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #6a11cb;
            --secondary-color: #2575fc;
            --background-light: #f4f6f9;
            --text-dark: #2c3e50;
            --sidebar-width: 260px;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Montserrat', 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, 'Open Sans', 'Helvetica Neue', sans-serif;
            line-height: 1.6;
            background-color: var(--background-light);
            color: var(--text-dark);
        }

        .dashboard-container {
            display: flex;
            min-height: 100vh;
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
        }

        .sidebar {
            width: var(--sidebar-width);
            background-color: white;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            display: flex;
            flex-direction: column;
            transition: width 0.3s ease;
            border-right: 1px solid #e9ecef;
        }

        .sidebar-header {
            display: flex;
            align-items: center;
            padding: 20px;
            border-bottom: 1px solid #eee;
            background-color: #f8f9fa;
        }

        .sidebar-header img {
            width: 50px;
            height: 50px;
            margin-right: 15px;
            border-radius: 50%;
        }

        .sidebar-header h3 {
            font-size: 1.3rem;
            font-weight: 700;
            color: var(--primary-color);
            margin: 0;
        }

        .sidebar-menu {
            flex-grow: 1;
            padding: 20px 0;
        }

        .sidebar-menu a {
            display: flex;
            align-items: center;
            padding: 12px 20px;
            text-decoration: none;
            color: var(--text-dark);
            transition: all 0.3s ease;
            border-left: 4px solid transparent;
        }

        .sidebar-menu a:hover {
            background-color: rgba(41, 128, 185, 0.1);
            border-left-color: var(--primary-color);
            color: var(--primary-color);
        }

        .sidebar-menu a i {
            margin-right: 15px;
            width: 20px;
            text-align: center;
            color: var(--secondary-color);
        }

        .main-content {
            flex-grow: 1;
            padding: 40px;
            background-color: white;
            border-top-left-radius: 30px;
            box-shadow: -10px 0 30px rgba(0, 0, 0, 0.05);
        }

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 2px solid var(--background-light);
        }

        .page-header h2 {
            margin: 0;
            font-size: 1.8rem;
            color: var(--primary-color);
        }

        .btn {
            display: inline-block;
            padding: 8px 15px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
        }

        .btn-create {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            color: white;
            margin-bottom: 20px;
        }

        .btn-create:hover {
            opacity: 0.9;
        }

        .btn-add {
            background-color: #2ecc71;
            color: white;
            font-size: 1rem;
            padding: 10px 20px;
            width: 100%;
            margin-top: 20px;
        }

        .btn-add:hover {
            background-color: #27ae60;
        }

        .form-container {
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
            padding: 30px;
            margin-top: 20px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: var(--text-dark);
        }

        .form-control {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 1rem;
            transition: border-color 0.3s ease;
        }

        .form-control:focus {
            border-color: var(--secondary-color);
            outline: none;
        }

        .error-message {
            color: #e74c3c;
            text-align: center;
            font-size: 1rem;
            margin-bottom: 20px;
            padding: 10px;
            background-color: rgba(231, 76, 60, 0.1);
            border-radius: 5px;
        }

        @media (max-width: 1200px) {
            .main-content {
                padding: 20px;
            }
        }
        
        @media (max-width: 768px) {
            .sidebar {
                width: 80px;
            }
            .sidebar-header h3 {
                display: none;
            }
            .sidebar-menu a span {
                display: none;
            }
            .form-container {
                padding: 20px;
            }
            .btn {
                padding: 6px 10px;
                font-size: 0.85rem;
            }
        }
    </style>
    <script>
        function validateForm() {
            const phone = document.getElementById("phone").value;
            const nic = document.getElementById("NIC").value;
            const password = document.getElementById("password").value;

            const phonePattern = /^\d{10}$/;
            const nicPattern = /^[0-9]{9}[vVxX]$|^[0-9]{12}$/;
            const passwordPattern = /^(?=.*[A-Za-z])(?=.*\d).{6,}$/; // min 6 chars, at least 1 letter and 1 number

            if (!phonePattern.test(phone)) {
                alert("Phone number must be a 10-digit number.");
                return false;
            }

            if (!nicPattern.test(nic)) {
                alert("NIC must be either 9 digits followed by 'V/v/X/x' or a 12-digit number.");
                return false;
            }

            if (!passwordPattern.test(password)) {
                alert("Password must be at least 6 characters long and include at least one letter and one number.");
                return false;
            }

            return true;
        }
    </script>
</head>
<body>
    <div class="dashboard-container">
        <aside class="sidebar">
            <div class="sidebar-header">
                <img src="/api/placeholder/50/50" alt="Logo">
                <h3>Event Planner</h3>
            </div>
            <nav class="sidebar-menu">
                <a href="adminpanel.jsp">
                    <i class="fas fa-tachometer-alt"></i>
                    <span>Dashboard</span>
                </a>
                <a href="accountList.jsp">
                    <i class="fas fa-users"></i>
                    <span>Manage Accounts</span>
                </a>
                <a href="EventGetAllServlet">
                    <i class="fas fa-calendar-alt"></i>
                    <span>Manage Events</span>
                </a>
                <a href="RequestGetAllServlet">
                    <i class="fas fa-clipboard-list"></i>
                    <span>Event Requests</span>
                </a>
                <a href="GetAllServlet">
                    <i class="fas fa-address-book"></i>
                    <span>Manage Contacts</span>
                </a>
                <a href="#">
                    <i class="fas fa-cog"></i>
                    <span>Settings</span>
                </a>
                <a href="LogoutServlet">
                    <i class="fas fa-sign-out-alt"></i>
                    <span>Logout</span>
                </a>
            </nav>
        </aside>

        <main class="main-content">
            <div class="page-header">
                <h2>Create New Account</h2>
                <div>
                    <a href="adminpanel.jsp" class="btn btn-create">
                        <i class="fas fa-tachometer-alt"></i> Back to Dashboard
                    </a>
                    <a href="accountList.jsp" class="btn btn-create">
                        <i class="fas fa-arrow-left"></i> Back to Account List
                    </a>
                </div>
            </div>

            <div class="form-container">
                <!-- Error Message -->
                <c:if test="${not empty errorMessage}">
                    <div class="error-message">
                        <p>${errorMessage}</p>
                    </div>
                </c:if>

                <!-- Form with Validation -->
                <form action="AccountInsertServlet" method="POST" onsubmit="return validateForm();">
                    <div class="form-group">
                        <label class="form-label" for="name">Name</label>
                        <input type="text" class="form-control" id="name" name="name" required pattern="[A-Za-z ]{2,}" title="Enter at least 2 characters, letters and spaces only.">
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="email">Email</label>
                        <input type="email" class="form-control" id="email" name="email" required>
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="phone">Phone</label>
                        <input type="text" class="form-control" id="phone" name="phone" required pattern="\d{10}" title="Enter a 10-digit phone number.">
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="NIC">NIC</label>
                        <input type="text" class="form-control" id="NIC" name="NIC" required pattern="([0-9]{9}[vVxX])|([0-9]{12})" title="Enter a valid NIC (e.g., 123456789V or 200012345678).">
                    </div>

                    <div class="form-group">
                        <label class="form-label" for="password">Password</label>
                        <input type="password" class="form-control" id="password" name="password" required pattern="(?=.*[A-Za-z])(?=.*\d).{6,}" title="At least 6 characters, including letters and numbers.">
                    </div>

                    <button type="submit" class="btn btn-add">Create Account</button>
                </form>
            </div>
        </main>
    </div>
</body>
</html>