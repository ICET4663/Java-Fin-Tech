<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%
    String loggedInUser = (String) session.getAttribute("loggedInUser");
    if (loggedInUser == null || loggedInUser.isEmpty()) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile - NaijaWallet</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/web/css/styles.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        .profile-header {
            text-align: center;
            padding: 30px 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 12px;
            margin-bottom: 30px;
        }
        .profile-avatar {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            font-size: 40px;
            border: 3px solid white;
        }
        .profile-name {
            font-size: 24px;
            font-weight: 600;
            margin-bottom: 5px;
        }
        .profile-email {
            font-size: 14px;
            opacity: 0.9;
        }
        .profile-section {
            background: white;
            border: 1px solid #eee;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 20px;
        }
        .profile-section-title {
            font-size: 16px;
            font-weight: 600;
            color: #333;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .profile-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 12px 0;
            border-bottom: 1px solid #f5f5f5;
        }
        .profile-item:last-child {
            border-bottom: none;
        }
        .profile-label {
            font-size: 14px;
            color: #666;
        }
        .profile-value {
            font-size: 14px;
            font-weight: 500;
            color: #333;
        }
        .profile-btn {
            padding: 12px 24px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: transform 0.3s ease;
            width: 100%;
            margin-bottom: 10px;
        }
        .profile-btn:hover {
            transform: translateY(-2px);
        }
        .profile-btn.secondary {
            background: white;
            color: #667eea;
            border: 2px solid #667eea;
        }
        .profile-btn.secondary:hover {
            background: #f5f5f5;
        }
        .profile-btn.danger {
            background: #f44336;
        }
        .profile-btn.danger:hover {
            background: #da190b;
        }
        .stat-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }
        .stat-box {
            background: #f9f9f9;
            padding: 15px;
            border-radius: 6px;
            text-align: center;
        }
        .stat-value {
            font-size: 20px;
            font-weight: 600;
            color: #667eea;
            margin-bottom: 5px;
        }
        .stat-label {
            font-size: 12px;
            color: #999;
        }
    </style>
</head>
<body class="dashboard-page">
    <div class="dashboard-container">
        <header class="dashboard-header">
            <div class="header-left">
                <h1>
                    <i class="fas fa-user"></i>
                    Profile
                </h1>
                <p class="welcome-message">Manage your account</p>
            </div>
            <div class="header-right">
                <a href="${pageContext.request.contextPath}/web/dashboard/dashboard.jsp" class="logout-btn">
                    <i class="fas fa-arrow-left"></i>
                </a>
            </div>
        </header>

        <div class="profile-header">
            <div class="profile-avatar">
                <i class="fas fa-user-circle"></i>
            </div>
            <div class="profile-name">Adebola Okafor</div>
            <div class="profile-email">adebola.okafor@example.com</div>
        </div>

        <section class="profile-section">
            <div class="profile-section-title">
                <i class="fas fa-info-circle"></i>
                Personal Information
            </div>
            <div class="profile-item">
                <span class="profile-label">Full Name</span>
                <span class="profile-value">Adebola Okafor</span>
            </div>
            <div class="profile-item">
                <span class="profile-label">Email</span>
                <span class="profile-value">adebola.okafor@example.com</span>
            </div>
            <div class="profile-item">
                <span class="profile-label">Phone</span>
                <span class="profile-value">+234 803 123 4567</span>
            </div>
            <div class="profile-item">
                <span class="profile-label">Account Type</span>
                <span class="profile-value">Premium</span>
            </div>
            <button class="profile-btn secondary" onclick="alert('Edit profile feature coming soon!')">Edit Profile</button>
        </section>

        <section class="profile-section">
            <div class="profile-section-title">
                <i class="fas fa-chart-bar"></i>
                Account Statistics
            </div>
            <div class="stat-row">
                <div class="stat-box">
                    <div class="stat-value">₦1,245,850</div>
                    <div class="stat-label">Account Balance</div>
                </div>
                <div class="stat-box">
                    <div class="stat-value">42</div>
                    <div class="stat-label">Total Transactions</div>
                </div>
            </div>
        </section>

        <section class="profile-section">
            <div class="profile-section-title">
                <i class="fas fa-lock"></i>
                Security Settings
            </div>
            <button class="profile-btn secondary" onclick="alert('Change password feature coming soon!')">Change Password</button>
            <button class="profile-btn secondary" onclick="alert('Two-Factor Authentication settings coming soon!')">Two-Factor Authentication</button>
        </section>

        <section class="profile-section">
            <div class="profile-section-title">
                <i class="fas fa-cog"></i>
                Preferences
            </div>
            <div class="profile-item">
                <span class="profile-label">Notifications</span>
                <span class="profile-value">Enabled</span>
            </div>
            <div class="profile-item">
                <span class="profile-label">Theme</span>
                <span class="profile-value">Light</span>
            </div>
            <button class="profile-btn secondary" onclick="alert('Preferences settings coming soon!')">Manage Preferences</button>
        </section>

        <section class="profile-section">
            <button class="profile-btn danger" onclick="if(confirm('Are you sure? This will log you out.')) { window.location.href='${pageContext.request.contextPath}/index.jsp'; }">Logout</button>
        </section>

        <div class="bottom-nav">
            <a href="${pageContext.request.contextPath}/web/dashboard/dashboard.jsp" class="nav-item">
                <i class="fas fa-home"></i>
                <span>Home</span>
            </a>
            <a href="${pageContext.request.contextPath}/web/cards/cards.jsp" class="nav-item">
                <i class="fas fa-credit-card"></i>
                <span>Cards</span>
            </a>
            <a href="${pageContext.request.contextPath}/web/history/history.jsp" class="nav-item">
                <i class="fas fa-history"></i>
                <span>History</span>
            </a>
            <a href="${pageContext.request.contextPath}/web/profile/profile.jsp" class="nav-item active">
                <i class="fas fa-user"></i>
                <span>Profile</span>
            </a>
        </div>
    </div>
</body>
</html>
