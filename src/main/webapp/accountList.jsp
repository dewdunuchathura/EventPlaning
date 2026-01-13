<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="manageAccount.AccountUserModel" %>
<%@ page import="manageAccount.AccountController" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Accounts | Event Planner</title>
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

        .accounts-table {
            width: 100%;
            border-spacing: 0;
            background-color: white;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
            border-radius: 10px;
            overflow: hidden;
        }

        .accounts-table thead {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            color: white;
        }

        .accounts-table th {
            padding: 15px;
            text-align: left;
            font-weight: 600;
        }

        .accounts-table tr:nth-child(even) {
            background-color: #f8f9fa;
        }

        .accounts-table td {
            padding: 15px;
            border-bottom: 1px solid #e9ecef;
        }

        .action-buttons {
            display: flex;
            gap: 10px;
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
        }

        .btn-create:hover {
            opacity: 0.9;
        }

        .btn-update {
            background-color: #2ecc71;
            color: white;
        }

        .btn-update:hover {
            background-color: #27ae60;
        }

        .btn-delete {
            background-color: #e74c3c;
            color: white;
        }

        .btn-delete:hover {
            background-color: #c0392b;
        }

        .create-account-section {
            text-align: center;
            margin-bottom: 30px;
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
            .main-content {
                padding: 20px;
            }
            .accounts-table {
                font-size: 0.9rem;
            }
            .accounts-table th, .accounts-table td {
                padding: 10px;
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
                <h2>Manage Accounts</h2>
            </div>

            <div class="create-account-section">
                <form action="AccountCreate.jsp" method="get">
                    <button type="submit" class="btn btn-create">
                        <i class="fas fa-plus"></i> Create New Account
                    </button>
                </form>
            </div>

            <table class="accounts-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>NIC</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    List<AccountUserModel> list = AccountController.getAllAccounts();
                    for (AccountUserModel u : list) {
                    %>
                    <tr>
                        <td><%= u.getId() %></td>
                        <td><%= u.getName() %></td>
                        <td><%= u.getEmail() %></td>
                        <td><%= u.getphone() %></td>
                        <td><%= u.getNIC() %></td>
                        <td>
                            <div class="action-buttons">
                                <form action="AccountUpdateServlet" method="get" style="display:inline;">
                                    <input type="hidden" name="id" value="<%= u.getId() %>">
                                    <button type="submit" class="btn btn-update">
                                        <i class="fas fa-edit"></i> Update
                                    </button>
                                </form>
                                <form action="AccDeleteServlet" method="get" style="display:inline;" 
                                      onsubmit="return confirm('Are you sure you want to delete this account?');">
                                    <input type="hidden" name="id" value="<%= u.getId() %>">
                                    <button type="submit" class="btn btn-delete">
                                        <i class="fas fa-trash"></i> Delete
                                    </button>
                                </form>
                            </div>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </main>
    </div>
</body>
</html>