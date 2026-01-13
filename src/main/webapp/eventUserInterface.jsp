<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="EventManagement.EventManageModel" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EventHub - All Events</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary: #2c3e50;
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
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 15px;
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
        
        /* Page Title */
        .page-title {
            text-align: center;
            margin: 40px 0;
            color: var(--primary);
            font-size: 32px;
            font-weight: 600;
            position: relative;
        }
        
        .page-title:after {
            content: '';
            display: block;
            width: 80px;
            height: 4px;
            background: var(--secondary);
            margin: 10px auto 0;
            border-radius: 2px;
        }
        
        /* Buttons */
        .action-buttons {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-bottom: 40px;
        }
        
        .btn {
            display: inline-flex;
            align-items: center;
            padding: 12px 24px;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: var(--shadow);
        }
        
        .btn-primary {
            background-color: var(--secondary);
            color: white;
        }
        
        .btn-primary:hover {
            background-color: #2980b9;
            transform: translateY(-2px);
        }
        
        .btn-outline {
            background-color: transparent;
            border: 2px solid var(--secondary);
            color: var(--secondary);
        }
        
        .btn-outline:hover {
            background-color: var(--secondary);
            color: white;
            transform: translateY(-2px);
        }
        
        .btn i {
            margin-right: 8px;
        }
        
        /* Event Cards */
        .card-container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
            margin-bottom: 60px;
        }
        
        .event-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: var(--shadow);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            cursor: pointer;
        }
        
        .event-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.15);
        }
        
        .card-img-container {
            position: relative;
            height: 180px;
            overflow: hidden;
        }
        
        .card-img-container img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        
        .event-card:hover .card-img-container img {
            transform: scale(1.05);
        }
        
        .card-badge {
            position: absolute;
            top: 15px;
            right: 15px;
            background-color: var(--accent);
            color: white;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .card-content {
            padding: 20px;
        }
        
        .event-title {
            font-size: 18px;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 10px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        
        .event-info {
            display: flex;
            align-items: center;
            color: #666;
            margin-bottom: 6px;
            font-size: 14px;
        }
        
        .event-info i {
            margin-right: 8px;
            color: var(--secondary);
            width: 16px;
            text-align: center;
        }
        
        /* Modal */
        .modal {
            display: none;
            position: fixed;
            z-index: 9999;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgba(0,0,0,0.7);
        }
        
        .modal-content {
            background-color: #fff;
            margin: 5% auto;
            padding: 0;
            border-radius: 12px;
            width: 600px;
            position: relative;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            overflow: hidden;
            animation: modalFadeIn 0.3s ease-out;
        }
        
        @keyframes modalFadeIn {
            from {opacity: 0; transform: translateY(-50px);}
            to {opacity: 1; transform: translateY(0);}
        }
        
        .modal-header {
            position: relative;
            height: 250px;
        }
        
        .modal-header img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        
        .modal-header .status-badge {
            position: absolute;
            top: 20px;
            right: 20px;
            padding: 8px 15px;
            border-radius: 30px;
            font-weight: 600;
            font-size: 14px;
            color: white;
            background-color: var(--success);
        }
        
        .close {
            position: absolute;
            top: 15px;
            right: 15px;
            width: 35px;
            height: 35px;
            background-color: white;
            color: var(--primary);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            cursor: pointer;
            transition: all 0.2s ease;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }
        
        .close:hover {
            background-color: var(--accent);
            color: white;
            transform: rotate(90deg);
        }
        
        .modal-body {
            padding: 30px;
        }
        
        .modal-title {
            font-size: 24px;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 15px;
        }
        
        .modal-details {
            margin-bottom: 25px;
        }
        
        .detail-item {
            display: flex;
            margin-bottom: 15px;
        }
        
        .detail-icon {
            color: var(--secondary);
            font-size: 18px;
            width: 25px;
            text-align: center;
            margin-right: 12px;
        }
        
        .detail-content {
            flex: 1;
        }
        
        .detail-label {
            font-weight: 600;
            color: var(--primary);
            margin-bottom: 4px;
        }
        
        .detail-value {
            color: #555;
        }
        
        .modal-price {
            font-size: 20px;
            font-weight: 700;
            color: var(--accent);
            margin-top: 15px;
            text-align: right;
        }
        
        .modal-footer {
            padding: 15px 30px;
            background-color: #f5f5f5;
            display: flex;
            justify-content: flex-end;
            border-top: 1px solid #eaeaea;
        }
        
        /* Responsive */
        @media (max-width: 768px) {
            .card-container {
                grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
            }
            
            .modal-content {
                width: 90%;
            }
        }
        
        @media (max-width: 576px) {
            .action-buttons {
                flex-direction: column;
                align-items: center;
            }
            
            .btn {
                width: 100%;
                justify-content: center;
            }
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
        <a href="Home.jsp" style="text-decoration: none; color: inherit; display: flex; align-items: center; gap: 0.5rem;">
            <div class="logo-icon"></div>
            EventHub
        </a>
    </div>
</div>

    <div class="container">
        <!-- Page Title -->
        <h1 class="page-title">Discover Events</h1>
        
        <!-- Action Buttons -->
        <div class="action-buttons">
            <form action="eventRequest.jsp" method="get">
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-plus-circle"></i> Request New Event
                </button>
            </form>
            <form action="userEventRequest.jsp" method="get">
                <button type="submit" class="btn btn-outline">
                    <i class="fas fa-list-alt"></i> My Requested Events
                </button>
            </form>
        </div>
        
        <!-- Event Cards -->
        <div class="card-container">
            <% 
            List<EventManageModel> events = (List<EventManageModel>) request.getAttribute("allEvents");
            if (events != null) {
                for (EventManageModel event : events) {
                    String contextPath = request.getContextPath();
                    String imagePath = contextPath + "/uploads/" + event.getMediaImage();
            %>
            <div class="event-card" onclick="showModal(
                '<%= event.getTitle().replace("'", "\\'") %>',
                '<%= event.getDescription().replace("'", "\\'") %>',
                '<%= event.getLocation() %>',
                '<%= event.getCategory() %>',
                '<%= event.getStatus() %>',
                '<%= event.getEventDate() %>',
                '<%= event.getPricing() %>',
                '<%= imagePath %>'
            )">
                <div class="card-img-container">
                    <img src="<%= imagePath %>" alt="<%= event.getTitle() %>" onerror="this.src='<%= request.getContextPath() %>/uploads/default.jpg';">
                    <span class="card-badge"><%= event.getCategory() %></span>
                </div>
                <div class="card-content">
                    <h3 class="event-title"><%= event.getTitle() %></h3>
                    <div class="event-info">
                        <i class="fas fa-map-marker-alt"></i>
                        <span><%= event.getLocation() %></span>
                    </div>
                    <div class="event-info">
                        <i class="fas fa-calendar-alt"></i>
                        <span><%= event.getEventDate() %></span>
                    </div>
                </div>
            </div>
            <% 
                }
            }
            %>
        </div>
    </div>

    <!-- Modal -->
    <div id="eventModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <img id="modalImage" src="" alt="Event Image" onerror="this.src='<%= request.getContextPath() %>/uploads/default.jpg';">
                <span class="close" onclick="closeModal()">&times;</span>
                <div id="modalStatusBadge" class="status-badge"></div>
            </div>
            <div class="modal-body">
                <h2 id="modalTitle" class="modal-title"></h2>
                
                <div class="modal-details">
                    <div class="detail-item">
                        <div class="detail-icon">
                            <i class="fas fa-align-left"></i>
                        </div>
                        <div class="detail-content">
                            <div class="detail-label">Description</div>
                            <div id="modalDescription" class="detail-value"></div>
                        </div>
                    </div>
                    
                    <div class="detail-item">
                        <div class="detail-icon">
                            <i class="fas fa-map-marker-alt"></i>
                        </div>
                        <div class="detail-content">
                            <div class="detail-label">Location</div>
                            <div id="modalLocation" class="detail-value"></div>
                        </div>
                    </div>
                    
                    <div class="detail-item">
                        <div class="detail-icon">
                            <i class="fas fa-tag"></i>
                        </div>
                        <div class="detail-content">
                            <div class="detail-label">Category</div>
                            <div id="modalCategory" class="detail-value"></div>
                        </div>
                    </div>
                    
                    <div class="detail-item">
                        <div class="detail-icon">
                            <i class="fas fa-calendar-alt"></i>
                        </div>
                        <div class="detail-content">
                            <div class="detail-label">Date</div>
                            <div id="modalDate" class="detail-value"></div>
                        </div>
                    </div>
                </div>
                
                <div id="modalPrice" class="modal-price"></div>
            </div>
            <div class="modal-footer">
                <button class="btn btn-primary" onclick="closeModal()">Close</button>
            </div>
        </div>
    </div>

    <script>
        function showModal(title, description, location, category, status, date, price, image) {
            document.getElementById('modalTitle').innerText = title;
            document.getElementById('modalDescription').innerText = description;
            document.getElementById('modalLocation').innerText = location;
            document.getElementById('modalCategory').innerText = category;
            document.getElementById('modalStatusBadge').innerText = status;
            document.getElementById('modalDate').innerText = date;
            document.getElementById('modalPrice').innerText = 'Rs. ' + price;
            document.getElementById('modalImage').src = image;
            
            // Set status badge color based on status
            const statusBadge = document.getElementById('modalStatusBadge');
            switch(status.toLowerCase()) {
                case 'approved':
                    statusBadge.style.backgroundColor = '#2ecc71';
                    break;
                case 'pending':
                    statusBadge.style.backgroundColor = '#f39c12';
                    break;
                case 'cancelled':
                    statusBadge.style.backgroundColor = '#e74c3c';
                    break;
                default:
                    statusBadge.style.backgroundColor = '#3498db';
            }

            document.getElementById('eventModal').style.display = 'block';
        }

        function closeModal() {
            document.getElementById('eventModal').style.display = 'none';
        }

        window.onclick = function(event) {
            var modal = document.getElementById('eventModal');
            if (event.target == modal) {
                modal.style.display = 'none';
            }
        }
    </script>
</body>
</html>