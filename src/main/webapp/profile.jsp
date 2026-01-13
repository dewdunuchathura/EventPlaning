<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>User Profile | EventHub</title>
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
    --danger-color: #ef4444;
    --warning-color: #f59e0b;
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

  .nav-buttons .dashboard {
    background-color: var(--primary-color);
  }

  .nav-buttons .logout {
    background-color: var(--accent-color);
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
  .profile-wrapper {
    max-width: 1000px;
    margin: 2rem auto;
    padding: 0 1rem;
  }

  .profile-header {
    text-align: center;
    margin-bottom: 2rem;
    animation: fadeInDown 0.8s ease-out forwards;
  }

  @keyframes fadeInDown {
    from {
      opacity: 0;
      transform: translateY(-20px);
    }
    to {
      opacity: 1;
      transform: translateY(0);
    }
  }

  .profile-header h1 {
    font-size: 2rem;
    color: var(--dark-color);
    margin-bottom: 0.5rem;
  }

  .profile-header p {
    color: var(--text-light);
    font-size: 1.1rem;
  }

  /* Profile Content */
  .profile-content {
    display: flex;
    flex-direction: column;
    gap: 2rem;
  }

  @media (min-width: 768px) {
    .profile-content {
      flex-direction: row;
    }
  }

  /* Profile Card */
  .profile-card {
    flex: 1;
    background: rgba(255, 255, 255, 0.9);
    backdrop-filter: blur(10px);
    border-radius: 1rem;
    padding: 2rem;
    box-shadow: var(--shadow);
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

  .profile-avatar {
    width: 120px;
    height: 120px;
    background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
    border-radius: 50%;
    margin: 0 auto 1.5rem;
    display: flex;
    align-items: center;
    justify-content: center;
    color: var(--white);
    font-size: 3rem;
    position: relative;
    overflow: hidden;
  }

  .profile-avatar::after {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: linear-gradient(45deg, rgba(255, 255, 255, 0.2) 0%, rgba(255, 255, 255, 0) 60%);
  }

  .profile-info {
    margin-top: 1.5rem;
  }

  .info-item {
    margin-bottom: 1.25rem;
    opacity: 0;
    transform: translateY(10px);
    animation: fadeInUp 0.5s ease-out forwards;
  }

  .info-item:nth-child(1) { animation-delay: 0.1s; }
  .info-item:nth-child(2) { animation-delay: 0.2s; }
  .info-item:nth-child(3) { animation-delay: 0.3s; }
  .info-item:nth-child(4) { animation-delay: 0.4s; }
  .info-item:nth-child(5) { animation-delay: 0.5s; }
  .info-item:nth-child(6) { animation-delay: 0.6s; }

  .info-label {
    font-size: 0.875rem;
    color: var(--text-light);
    margin-bottom: 0.25rem;
    display: flex;
    align-items: center;
    gap: 0.5rem;
  }

  .info-value {
    font-size: 1.1rem;
    font-weight: 500;
    color: var(--text-color);
    padding: 0.5rem 0;
    border-bottom: 1px solid rgba(0, 0, 0, 0.1);
    word-break: break-word;
  }

  /* Password field */
  .password-field {
    position: relative;
  }

  .password-toggle {
    position: absolute;
    right: 0;
    top: 50%;
    transform: translateY(-50%);
    background: none;
    border: none;
    color: var(--text-light);
    cursor: pointer;
    font-size: 0.875rem;
    padding: 0.25rem 0.5rem;
  }

  .password-toggle:hover {
    color: var(--primary-color);
  }

  /* Actions Card */
  .actions-card {
    flex: 0 0 300px;
    background: rgba(255, 255, 255, 0.9);
    backdrop-filter: blur(10px);
    border-radius: 1rem;
    padding: 2rem;
    box-shadow: var(--shadow);
    height: fit-content;
    animation: fadeInUp 0.8s ease-out forwards 0.2s;
    transform: translateY(20px);
    opacity: 0;
  }

  .actions-title {
    font-size: 1.25rem;
    margin-bottom: 1.5rem;
    color: var(--dark-color);
    text-align: center;
  }

  .action-buttons {
    display: flex;
    flex-direction: column;
    gap: 1rem;
  }

  .btn {
    padding: 0.875rem;
    border-radius: 0.375rem;
    font-size: 1rem;
    font-weight: 500;
    cursor: pointer;
    transition: var(--transition);
    text-align: center;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 0.5rem;
    position: relative;
    overflow: hidden;
    border: none;
  }

  .btn-update {
    background-color: var(--primary-color);
    color: var(--white);
  }

  .btn-update:hover {
    background-color: #2563eb;
    transform: translateY(-2px);
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  }

  .btn-delete {
    background-color: var(--danger-color);
    color: var(--white);
  }

  .btn-delete:hover {
    background-color: #dc2626;
    transform: translateY(-2px);
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  }

  .btn:active {
    transform: translateY(0);
  }

  .btn::after {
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

  .btn:hover::after {
    animation: ripple 1s ease-out;
  }

  /* Delete Confirmation Modal */
  .modal-overlay {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background-color: rgba(0, 0, 0, 0.5);
    display: flex;
    align-items: center;
    justify-content: center;
    z-index: 1000;
    opacity: 0;
    visibility: hidden;
    transition: opacity 0.3s ease, visibility 0.3s ease;
  }

  .modal-overlay.active {
    opacity: 1;
    visibility: visible;
  }

  .modal {
    background-color: var(--white);
    border-radius: 1rem;
    padding: 2rem;
    width: 90%;
    max-width: 500px;
    box-shadow: var(--shadow);
    transform: scale(0.9);
    transition: transform 0.3s ease;
  }

  .modal-overlay.active .modal {
    transform: scale(1);
  }

  .modal-header {
    text-align: center;
    margin-bottom: 1.5rem;
  }

  .modal-title {
    font-size: 1.5rem;
    color: var(--dark-color);
  }

  .modal-body {
    margin-bottom: 1.5rem;
    text-align: center;
  }

  .modal-footer {
    display: flex;
    justify-content: center;
    gap: 1rem;
  }

  .btn-cancel {
    background-color: var(--text-light);
    color: var(--white);
  }

  .btn-cancel:hover {
    background-color: #4b5563;
  }

  .btn-confirm {
    background-color: var(--danger-color);
    color: var(--white);
  }

  .btn-confirm:hover {
    background-color: #dc2626;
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
  @media (max-width: 767px) {
    .profile-wrapper {
      padding: 1rem;
    }
    
    .profile-content {
      flex-direction: column;
    }
    
    .actions-card {
      flex: 1;
      margin-top: 1rem;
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
      <div class="logo-icon"></div>
      EventHub
    </div>
  </div>

  <!-- Main Content -->
  <div class="profile-wrapper">
    <div class="profile-header">
      <h1>User Profile</h1>
      <p>View and manage your account information</p>
    </div>

    <div class="profile-content">
      <!-- Profile Information Card -->
      <div class="profile-card">
        <div class="profile-avatar">
          ${user.name.charAt(0)}
        </div>

        <div class="profile-info">
          <div class="info-item">
            <div class="info-label">
              <svg class="icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                <circle cx="12" cy="7" r="4"></circle>
              </svg>
              Full Name
            </div>
            <div class="info-value">${user.name}</div>
          </div>

          <div class="info-item">
            <div class="info-label">
              <svg class="icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path>
                <polyline points="22,6 12,13 2,6"></polyline>
              </svg>
              Email Address
            </div>
            <div class="info-value">${user.email}</div>
          </div>

          <div class="info-item">
            <div class="info-label">
              <svg class="icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"></path>
              </svg>
              Phone Number
            </div>
            <div class="info-value">${user.phone}</div>
          </div>

          <div class="info-item">
            <div class="info-label">
              <svg class="icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <rect x="1" y="4" width="22" height="16" rx="2" ry="2"></rect>
                <line x1="1" y1="10" x2="23" y2="10"></line>
              </svg>
              NIC Number
            </div>
            <div class="info-value">${user.NIC}</div>
          </div>

          <div class="info-item">
            <div class="info-label">
              <svg class="icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
                <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
              </svg>
              Password
            </div>
            <div class="info-value password-field">
              <span id="passwordDisplay">••••••••</span>
              <button type="button" class="password-toggle" id="togglePassword">Show</button>
            </div>
          </div>

          <div class="info-item">
            <div class="info-label">
              <svg class="icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <circle cx="12" cy="12" r="10"></circle>
                <polyline points="12 6 12 12 16 14"></polyline>
              </svg>
              User ID
            </div>
            <div class="info-value">${user.id}</div>
          </div>
        </div>
      </div>
      
      
     <div class="actions-card">
      <h3 class="actions-title">Account Actions</h3>
       <a href="updateprofile.jsp?id=${user.id}&name=${user.name}&email=${user.email}&phone=${user.phone}&NIC=${user.NIC}&password=${user.password}">
       <button>Update</button>
       </a>
      
      
      <form action="AccountDeleteServlet" method="post">
          <input type="hidden" name="id" value="${user.id}" />
          <button>Delete</button>
          </form>
      </div>
      

  <script>
    document.addEventListener('DOMContentLoaded', function() {
      // Password toggle functionality
      const togglePassword = document.getElementById('togglePassword');
      const passwordDisplay = document.getElementById('passwordDisplay');
      const actualPassword = "${user.password}";
      
      togglePassword.addEventListener('click', function() {
        if (passwordDisplay.textContent === '••••••••') {
          passwordDisplay.textContent = actualPassword;
          togglePassword.textContent = 'Hide';
        } else {
          passwordDisplay.textContent = '••••••••';
          togglePassword.textContent = 'Show';
        }
      });
    });
  </script>
</body>
</html>