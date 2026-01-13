<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="EventManagement.EventRequestModel" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Event Requests Dashboard | Event Planner</title>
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

        .btn-update {
            background-color: #2ecc71;
            color: white;
            padding: 5px 10px;
            cursor: pointer;
        }

        .btn-update:hover {
            background-color: #27ae60;
        }

        .btn-delete {
            background-color: #e74c3c;
            color: white;
            padding: 5px 10px;
            text-decoration: none;
            border-radius: 5px;
            display: inline-block;
        }

        .btn-delete:hover {
            background-color: #c0392b;
        }

        .requests-table {
            width: 100%;
            border-spacing: 0;
            background-color: white;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
            border-radius: 10px;
            overflow-x: auto;
            margin-top: 20px;
            table-layout: fixed;
        }

        .table-container {
            width: 100%;
            overflow-x: auto;
        }

        .requests-table thead {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            color: white;
        }

        .requests-table th {
            padding: 12px 10px;
            text-align: left;
            font-weight: 600;
            white-space: nowrap;
        }

        .requests-table tr:nth-child(even) {
            background-color: #f8f9fa;
        }

        .requests-table td {
            padding: 12px 10px;
            border-bottom: 1px solid #e9ecef;
            word-wrap: break-word;
            max-width: 200px;
            vertical-align: top;
        }

        .status-badge {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
        }

        .status-confirmed {
            background-color: #2ecc71;
            color: white;
        }

        .status-pending {
            background-color: #f39c12;
            color: white;
        }

        .status-rejected {
            background-color: #e74c3c;
            color: white;
        }

        .form-control {
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            margin-right: 5px;
        }

        select.form-control {
            background-color: white;
        }

        .update-form {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 5px;
        }
        
        .update-form select,
        .update-form input {
            width: 100%;
            max-width: 120px;
        }

        @media (max-width: 1200px) {
            .main-content {
                padding: 20px;
            }
            .requests-table {
                font-size: 0.9rem;
            }
            .requests-table th, .requests-table td {
                padding: 8px 5px;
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
            .update-form {
                flex-direction: column;
                align-items: flex-start;
            }
            .btn {
                padding: 6px 10px;
                font-size: 0.85rem;
            }
        }
    </style>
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
                <a href="logout.jsp">
                    <i class="fas fa-sign-out-alt"></i>
                    <span>Logout</span>
                </a>
            </nav>
        </aside>

        <main class="main-content">
            <div class="page-header">
                <h2>Event Requests Dashboard</h2>
                <a href="EventGetAllServlet" class="btn btn-create">
                    <i class="fas fa-arrow-left"></i> Back to Events
                </a>
            </div>

            <div class="table-container">
                <table class="requests-table">
                    <thead>
                        <tr>
                            <th style="width: 10%;">Name</th>
                            <th style="width: 15%;">Email</th>
                            <th style="width: 10%;">Mobile</th>
                            <th style="width: 20%;">Event Details</th>
                            <th style="width: 5%;">Count</th>
                            <th style="width: 8%;">Status</th>
                            <th style="width: 8%;">Total Price</th>
                            <th style="width: 16%;">Update</th>
                            <th style="width: 8%;">Delete</th>
                        </tr>
                    </thead>
                <tbody>
                    <%
                    List<EventRequestModel> list = (List<EventRequestModel>) request.getAttribute("requestList");
                    if (list != null && !list.isEmpty()) {
                        for (EventRequestModel req : list) {
                            String statusClass = "status-pending";
                            if (req.getStatus() != null) {
                                if (req.getStatus().equals("Confirmed")) {
                                    statusClass = "status-confirmed";
                                } else if (req.getStatus().equals("Rejected")) {
                                    statusClass = "status-rejected";
                                }
                            }
                    %>
                    <tr>
                    
                        <td><%= req.getName() %></td>
                        <td><%= req.getEmail() %></td>
                        <td><%= req.getMobile() %></td>
                        <td><%= req.getEventDetails() %></td>
                        <td><%= req.getParticipantCount() %></td>
                        <td>
                            <span class="status-badge <%= statusClass %>">
                                <%= req.getStatus() != null ? req.getStatus() : "Pending" %>
                            </span>
                        </td>
                        <td><%= req.getTotalPrice() %></td>
                        <td>
                            <form action="UpdateRequestServlet" method="post" class="update-form">
                                <input type="hidden" name="id" value="<%= req.getId() %>" />
                                <select name="status" class="form-control">
                                    <option value="Pending" <%= (req.getStatus() == null || req.getStatus().equals("Pending")) ? "selected" : "" %>>Pending</option>
                                    <option value="Confirmed" <%= (req.getStatus() != null && req.getStatus().equals("Confirmed")) ? "selected" : "" %>>Confirmed</option>
                                    <option value="Rejected" <%= (req.getStatus() != null && req.getStatus().equals("Rejected")) ? "selected" : "" %>>Rejected</option>
                                </select>
                                <input type="number" step="0.01" name="totalPrice" value="<%= req.getTotalPrice() %>" placeholder="Total Price" required class="form-control" />
                                <button type="submit" class="btn btn-update">Update</button>
                            </form>
                        </td>
                        <td>
                              <a class="btn-delete" href="RequestDeleteServlet?id=<%= req.getId() %>" 
           onclick="return confirm('Are you sure you want to delete this request?');">
            <i class="fas fa-trash"></i> Delete
        </a>
                        </td>
                    </tr>
                    <% 
                        }
                    } else {
                    %>
                    <tr>
                        <td colspan="9" align="center">No event requests found.</td>
                    </tr>
                    <% } %>
                </tbody>
                            </table>
            </div>
        </main>
    </div>
</body>
</html>