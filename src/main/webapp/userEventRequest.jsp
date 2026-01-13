<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="EventManagement.EventRequestModel" %>
<%@ page import="UserPackage.UserModel" %>
<%@ page import="EventManagement.EventManageControl" %>
<%
UserModel user = (UserModel) session.getAttribute("user");
String userEmail = user != null ? user.getEmail() : null;

List<EventRequestModel> allRequests = EventManageControl.getAllRequests();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your Event Requests | EventHub</title>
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
            --warning-color: #f59e0b;
            --danger-color: #ef4444;
            --pending-color: #6366f1;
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

        /* Main Content */
        .container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 1rem;
            animation: fadeIn 0.8s ease-out;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .page-title {
            text-align: center;
            margin-bottom: 2rem;
            position: relative;
            color: var(--dark-color);
            font-size: 2rem;
            font-weight: 600;
        }

        .page-title::after {
            content: '';
            display: block;
            width: 50px;
            height: 4px;
            background: linear-gradient(90deg, var(--primary-color), var(--secondary-color));
            margin: 0.5rem auto 0;
            border-radius: 2px;
        }

        .no-requests {
            background-color: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(10px);
            border-radius: 0.5rem;
            padding: 2rem;
            text-align: center;
            box-shadow: var(--shadow);
            max-width: 600px;
            margin: 0 auto;
        }

        .no-requests p {
            font-size: 1.1rem;
            line-height: 1.6;
            color: var(--text-light);
            margin-bottom: 1.5rem;
        }

        .login-prompt {
            background-color: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(10px);
            border-radius: 0.5rem;
            padding: 2rem;
            text-align: center;
            box-shadow: var(--shadow);
            max-width: 600px;
            margin: 0 auto;
        }

        .login-prompt p {
            font-size: 1.1rem;
            line-height: 1.6;
            color: var(--text-light);
            margin-bottom: 1.5rem;
        }

        .login-prompt a {
            display: inline-block;
            background-color: var(--primary-color);
            color: var(--white);
            padding: 0.75rem 1.5rem;
            border-radius: 0.375rem;
            text-decoration: none;
            font-weight: 500;
            transition: var(--transition);
        }

        .login-prompt a:hover {
            background-color: #2563eb;
            transform: translateY(-2px);
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        /* Request Cards */
        .requests-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 1.5rem;
        }

        .request-card {
            background-color: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(10px);
            border-radius: 0.5rem;
            overflow: hidden;
            box-shadow: var(--shadow);
            transition: var(--transition);
            transform: translateY(0);
        }

        .request-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 20px -5px rgba(0, 0, 0, 0.15);
        }

        .request-header {
            background: linear-gradient(135deg, var(--dark-color), #374151);
            color: var(--white);
            padding: 1rem;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .request-header::before {
            content: '';
            position: absolute;
            top: -10px;
            left: -10px;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.1);
        }

        .request-header::after {
            content: '';
            position: absolute;
            bottom: -15px;
            right: -15px;
            width: 60px;
            height: 60px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.05);
        }

        .event-details {
            padding: 1.5rem;
        }

        .event-detail-item {
            margin-bottom: 1rem;
        }

        .detail-label {
            font-weight: 600;
            color: var(--text-color);
            display: block;
            margin-bottom: 0.25rem;
            font-size: 0.875rem;
        }

        .detail-value {
            color: var(--text-light);
            font-size: 1.05rem;
            display: block;
            line-height: 1.5;
        }

        .status-badge {
            display: inline-block;
            padding: 0.25rem 0.75rem;
            border-radius: 999px;
            font-size: 0.875rem;
            font-weight: 500;
            color: var(--white);
        }

        .status-pending {
            background-color: var(--pending-color);
        }

        .status-approved {
            background-color: var(--success-color);
        }

        .status-rejected {
            background-color: var(--danger-color);
        }

        .price-tag {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--dark-color);
            margin-top: 1rem;
            padding-top: 1rem;
            border-top: 1px dashed rgba(0, 0, 0, 0.1);
        }

        .price-tag svg {
            width: 20px;
            height: 20px;
        }

        /* Responsive Styles */
        @media (max-width: 767px) {
            .header {
                padding: 1rem;
            }
            
            .requests-grid {
                grid-template-columns: 1fr;
            }
            
            .page-title {
                font-size: 1.75rem;
            }
            
            .container {
                padding: 0 1rem;
                margin: 1.5rem auto;
            }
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
        <h1 class="page-title">My Event Requests</h1>

        <% if (userEmail != null) { %>
            <% 
            boolean hasRequests = false;
            for (EventRequestModel req : allRequests) {
                if (req.getEmail().equalsIgnoreCase(userEmail)) {
                    hasRequests = true;
                    break;
                }
            }

            if (hasRequests) { 
            %>
                <div class="requests-grid">
                <% 
                for (EventRequestModel req : allRequests) {
                    if (req.getEmail().equalsIgnoreCase(userEmail)) {
                        String statusClass = "";
                        if (req.getStatus().equalsIgnoreCase("pending")) {
                            statusClass = "status-pending";
                        } else if (req.getStatus().equalsIgnoreCase("approved")) {
                            statusClass = "status-approved";
                        } else {
                            statusClass = "status-rejected";
                        }
                %>
                    <div class="request-card">
                        <div class="request-header">
                            <h3>Event Request</h3>
                        </div>
                        <div class="event-details">
                            <div class="event-detail-item">
                                <span class="detail-label">Event Details</span>
                                <span class="detail-value"><%= req.getEventDetails() %></span>
                            </div>

                            <div class="event-detail-item">
                                <span class="detail-label">Participants</span>
                                <span class="detail-value"><%= req.getParticipantCount() %> people</span>
                            </div>

                            <div class="event-detail-item">
                                <span class="detail-label">Status</span>
                                <span class="status-badge <%= statusClass %>"><%= req.getStatus() %></span>
                            </div>

                            <div class="price-tag">
                                <svg class="icon" viewBox="0 0 24 24" width="24" height="24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <line x1="12" y1="1" x2="12" y2="23"></line>
                                    <path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"></path>
                                </svg>
                                Rs. <%= req.getTotalPrice() %>
                            </div>
                        </div>
                    </div>
                <% 
                    }
                } 
                %>
                </div>
            <% } else { %>
                <div class="no-requests">
                    <svg width="80" height="80" viewBox="0 0 24 24" fill="none" stroke="#6b7280" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" style="margin: 0 auto 1.5rem;">
                        <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
                        <polyline points="14 2 14 8 20 8"></polyline>
                        <line x1="16" y1="13" x2="8" y2="13"></line>
                        <line x1="16" y1="17" x2="8" y2="17"></line>
                        <polyline points="10 9 9 9 8 9"></polyline>
                    </svg>
                    <p>You haven't made any event requests yet.</p>
                    <a href="eventRequest.jsp" style="display: inline-block; background-color: var(--primary-color); color: var(--white); padding: 0.75rem 1.5rem; border-radius: 0.375rem; text-decoration: none; font-weight: 500; transition: var(--transition);">
                        Create New Request
                    </a>
                </div>
            <% } %>
        <% } else { %>
            <div class="login-prompt">
                <svg width="80" height="80" viewBox="0 0 24 24" fill="none" stroke="#6b7280" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" style="margin: 0 auto 1.5rem;">
                    <path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"></path>
                    <polyline points="10 17 15 12 10 7"></polyline>
                    <line x1="15" y1="12" x2="3" y2="12"></line>
                </svg>
                <p>You need to be logged in to view your event requests.</p>
                <a href="login.jsp">Login Now</a>
            </div>
        <% } %>
    </div>
</body>
</html>