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
    <title>Transaction History - NaijaWallet</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/web/css/styles.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        .filter-bar {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
            flex-wrap: wrap;
        }
        .filter-btn {
            padding: 8px 16px;
            border: 1px solid #ddd;
            border-radius: 6px;
            background: white;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .filter-btn.active {
            background: #667eea;
            color: white;
            border-color: #667eea;
        }
        .filter-btn:hover {
            border-color: #667eea;
        }
        .transaction {
            display: flex;
            align-items: center;
            padding: 16px;
            background: white;
            border: 1px solid #eee;
            border-radius: 8px;
            margin-bottom: 12px;
            transition: box-shadow 0.3s ease;
        }
        .transaction:hover {
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }
        .transaction-icon {
            width: 48px;
            height: 48px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            background: #f5f5f5;
            margin-right: 12px;
            font-size: 20px;
        }
        .transaction-icon.credit {
            background: #e8f5e9;
            color: #4caf50;
        }
        .transaction-icon.debit {
            background: #ffebee;
            color: #f44336;
        }
        .transaction-info {
            flex: 1;
        }
        .transaction-type {
            font-weight: 600;
            color: #333;
            margin-bottom: 4px;
        }
        .transaction-time {
            font-size: 12px;
            color: #999;
        }
        .transaction-amount {
            font-size: 16px;
            font-weight: 600;
            text-align: right;
        }
        .transaction-amount.credit {
            color: #4caf50;
        }
        .transaction-amount.debit {
            color: #f44336;
        }
        .transaction-status {
            font-size: 12px;
            padding: 4px 8px;
            border-radius: 4px;
            margin-left: 12px;
        }
        .transaction-status.success {
            background: #e8f5e9;
            color: #2e7d32;
        }
        .transaction-status.pending {
            background: #fff3cd;
            color: #856404;
        }
        .empty-state {
            text-align: center;
            padding: 40px 20px;
            color: #999;
        }
        .empty-state i {
            font-size: 48px;
            margin-bottom: 10px;
            opacity: 0.3;
        }
    </style>
</head>
<body class="dashboard-page">
    <div class="dashboard-container">
        <header class="dashboard-header">
            <div class="header-left">
                <h1>
                    <i class="fas fa-history"></i>
                    Transaction History
                </h1>
                <p class="welcome-message">View all your transactions</p>
            </div>
            <div class="header-right">
                <a href="${pageContext.request.contextPath}/web/dashboard/dashboard.jsp" class="logout-btn">
                    <i class="fas fa-arrow-left"></i>
                </a>
            </div>
        </header>

        <section class="content-section">
            <div class="filter-bar">
                <button class="filter-btn active">All</button>
                <button class="filter-btn">Income</button>
                <button class="filter-btn">Transfer</button>
                <button class="filter-btn">Bills</button>
                <button class="filter-btn">Airtime</button>
            </div>

            <div class="transactions-list">
                <div class="transaction">
                    <div class="transaction-icon debit">
                        <i class="fas fa-shopping-bag"></i>
                    </div>
                    <div class="transaction-info">
                        <div class="transaction-type">Jumia Purchase</div>
                        <div class="transaction-time">Today, 10:45 AM</div>
                    </div>
                    <div>
                        <div class="transaction-amount debit">-&#8358;35,000</div>
                        <div class="transaction-status success">Completed</div>
                    </div>
                </div>

                <div class="transaction">
                    <div class="transaction-icon debit">
                        <i class="fas fa-exchange-alt"></i>
                    </div>
                    <div class="transaction-info">
                        <div class="transaction-type">Transfer to Tunde</div>
                        <div class="transaction-time">Yesterday, 3:20 PM</div>
                    </div>
                    <div>
                        <div class="transaction-amount debit">-&#8358;50,000</div>
                        <div class="transaction-status success">Completed</div>
                    </div>
                </div>

                <div class="transaction">
                    <div class="transaction-icon credit">
                        <i class="fas fa-coins"></i>
                    </div>
                    <div class="transaction-info">
                        <div class="transaction-type">Salary - GTBank</div>
                        <div class="transaction-time">May 1, 9:00 AM</div>
                    </div>
                    <div>
                        <div class="transaction-amount credit">+&#8358;450,000</div>
                        <div class="transaction-status success">Completed</div>
                    </div>
                </div>

                <div class="transaction">
                    <div class="transaction-icon debit">
                        <i class="fas fa-mobile-alt"></i>
                    </div>
                    <div class="transaction-info">
                        <div class="transaction-type">Airtime - MTN</div>
                        <div class="transaction-time">Apr 28, 6:15 PM</div>
                    </div>
                    <div>
                        <div class="transaction-amount debit">-&#8358;1,000</div>
                        <div class="transaction-status success">Completed</div>
                    </div>
                </div>

                <div class="transaction">
                    <div class="transaction-icon debit">
                        <i class="fas fa-bolt"></i>
                    </div>
                    <div class="transaction-info">
                        <div class="transaction-type">Electricity Bill - Eko Electric</div>
                        <div class="transaction-time">Apr 25, 2:30 PM</div>
                    </div>
                    <div>
                        <div class="transaction-amount debit">-&#8358;25,000</div>
                        <div class="transaction-status success">Completed</div>
                    </div>
                </div>
            </div>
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
            <a href="${pageContext.request.contextPath}/web/history/history.jsp" class="nav-item active">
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
