<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Contact Us</title>
<style>
* {
margin: 0;
padding: 0;
box-sizing: border-box;
font-family: Arial, sans-serif;
}

body {
background-image: url('Images/loginbg.png');
background-size: cover;
background-position: center;
height: 100vh;
display: flex;
justify-content: center;
align-items: center;
}

.contact-container {
width: 500px;
background: rgba(0, 0, 0, 0.7);
border-radius: 8px;
padding: 30px;
color: white;
box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
}

.contact-container h2 {
text-align: center;
margin-bottom: 25px;
font-size: 28px;
}

.form-group {
margin-bottom: 20px;
}

.form-group label {
display: block;
margin-bottom: 8px;
font-weight: bold;
font-size: 16px;
}

.form-group input, .form-group textarea {
width: 100%;
padding: 12px;
border: none;
border-radius: 4px;
background: white;
font-size: 16px;
}

.form-group textarea {
height: 100px;
resize: none;
}

.send-button {
width: 100%;
padding: 15px;
border: none;
border-radius: 4px;
background-color: #ec4646;
color: white;
font-size: 16px;
font-weight: bold;
cursor: pointer;
transition: background-color 0.3s;
}

.send-button:hover {
background-color: #d32f2f;
}
</style>
</head>
<body>
<%
String id = request.getParameter("id");
String fullname = request.getParameter("fullname");
// Handle contact_number safely with a default value when null
int contact_number = request.getParameter("contact_number") != null ?
Integer.parseInt(request.getParameter("contact_number")) : 0;
String email = request.getParameter("email");
String message = request.getParameter("message");
%>

<div class="contact-container">
<h2>Contact Us</h2>
<form action="UpdateServlet" method="post">
<input type="hidden" name="id" value="<%=id %>" readonly>

<div class="form-group">
<label>Full Name</label>
<input type="text" name="fullname" value="<%=fullname %>" required>
</div>

<div class="form-group">
<label>Email</label>
<input type="email" name="email" value="<%=email %>" required>
</div>

<div class="form-group">
<label>Phone Number</label>
<input type="tel" name="contact_number" value="<%=contact_number %>" required>
</div>

<div class="form-group">
<label>Message</label>
<textarea name="message" required><%=message %></textarea>
</div>

<button type="submit" class="send-button">Update</button>
</form>
</div>
</body>
</html>