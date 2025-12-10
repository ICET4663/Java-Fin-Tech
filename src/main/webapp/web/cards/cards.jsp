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
    <title>Cards - NaijaWallet</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/web/css/styles.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        .cards-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            margin-bottom: 100px;
        }
        .card-item {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 12px;
            padding: 20px;
            color: white;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            position: relative;
            overflow: hidden;
            transition: transform 0.3s ease;
        }
        .card-item:hover {
            transform: translateY(-5px);
        }
        .card-item.inactive {
            background: linear-gradient(135deg, #ccc 0%, #999 100%);
            opacity: 0.7;
        }
        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 30px;
        }
        .card-type {
            font-size: 14px;
            text-transform: uppercase;
            opacity: 0.9;
            font-weight: 600;
        }
        .card-icon {
            font-size: 24px;
        }
        .card-number {
            font-family: 'Courier New', monospace;
            font-size: 18px;
            letter-spacing: 2px;
            margin-bottom: 20px;
        }
        .card-footer {
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
        }
        .card-holder {
            font-size: 12px;
            opacity: 0.8;
        }
        .card-expiry {
            font-size: 14px;
            text-align: right;
        }
        .card-actions {
            display: flex;
            gap: 10px;
            margin-top: 15px;
        }
        .card-btn {
            flex: 1;
            padding: 8px 12px;
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 6px;
            cursor: pointer;
            font-size: 12px;
            transition: background 0.3s ease;
        }
        .card-btn:hover {
            background: rgba(255, 255, 255, 0.3);
        }
        .add-card-btn {
            padding: 40px;
            border: 2px dashed #667eea;
            border-radius: 12px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            background: #f5f5f5;
        }
        .add-card-btn:hover {
            background: #e8e8ff;
            border-color: #764ba2;
        }
        .add-card-btn i {
            font-size: 32px;
            color: #667eea;
            margin-bottom: 10px;
        }
    </style>
</head>
<body class="dashboard-page">
    <div class="dashboard-container">
        <header class="dashboard-header">
            <div class="header-left">
                <h1>
                    <i class="fas fa-credit-card"></i>
                    Cards
                </h1>
                <p class="welcome-message">Manage your payment cards</p>
            </div>
            <div class="header-right">
                <a href="${pageContext.request.contextPath}/web/dashboard/dashboard.jsp" class="logout-btn">
                    <i class="fas fa-arrow-left"></i>
                </a>
            </div>
        </header>

        <section class="content-section">
            <div class="cards-container">
                <div class="card-item">
                    <div class="card-header">
                        <span class="card-type">Debit Card</span>
                        <span class="card-icon"><i class="fas fa-credit-card"></i></span>
                    </div>
                    <div class="card-number">5124 •••• •••• 8902</div>
                    <div class="card-footer">
                        <div>
                            <div class="card-holder">Card Holder</div>
                            <div style="font-weight: 600;">Adebola Okafor</div>
                        </div>
                        <div class="card-expiry">
                            <div style="font-size: 10px; opacity: 0.8;">Expires</div>
                            <div>12/26</div>
                        </div>
                    </div>
                    <div class="card-actions">
                        <button class="card-btn">Block</button>
                        <button class="card-btn">Delete</button>
                    </div>
                </div>

                <div class="card-item inactive">
                    <div class="card-header">
                        <span class="card-type">Virtual Card</span>
                        <span class="card-icon"><i class="fas fa-mobile-alt"></i></span>
                    </div>
                    <div class="card-number">4111 •••• •••• 1111</div>
                    <div class="card-footer">
                        <div>
                            <div class="card-holder">Card Holder</div>
                            <div style="font-weight: 600;">Adebola Okafor</div>
                        </div>
                        <div class="card-expiry">
                            <div style="font-size: 10px; opacity: 0.8;">Expires</div>
                            <div>06/25</div>
                        </div>
                    </div>
                    <div class="card-actions">
                        <button class="card-btn">Activate</button>
                        <button class="card-btn">Delete</button>
                    </div>
                </div>

                <div class="add-card-btn" onclick="alert('Add Card feature coming soon!')">
                    <i class="fas fa-plus"></i>
                    <p style="color: #667eea; font-weight: 600; margin: 0;">Add New Card</p>
                    <p style="color: #999; font-size: 12px; margin: 5px 0 0 0;">Debit or Credit Card</p>
                </div>
            </div>
        </section>

        <div class="bottom-nav">
            <a href="${pageContext.request.contextPath}/web/dashboard/dashboard.jsp" class="nav-item">
                <i class="fas fa-home"></i>
                <span>Home</span>
            </a>
            <a href="${pageContext.request.contextPath}/web/cards/cards.jsp" class="nav-item active">
                <i class="fas fa-credit-card"></i>
                <span>Cards</span>
            </a>
            <a href="${pageContext.request.contextPath}/web/history/history.jsp" class="nav-item">
                <i class="fas fa-history"></i>
                <span>History</span>
            </a>
            <a href="${pageContext.request.contextPath}/web/profile/profile.jsp" class="nav-item">
                <i class="fas fa-user"></i>
                <span>Profile</span>
            </a>
        </div>
    </div>
</body>
</html>
