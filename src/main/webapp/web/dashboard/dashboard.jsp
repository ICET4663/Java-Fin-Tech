<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@page import="com.app.user.dao.UserDAO" %>
<%@page import="com.app.user.model.User" %>
<%@page import="java.util.List" %>
<%
    // Check if user is logged in via session
    String loggedInUser = (String) session.getAttribute("loggedInUser");
    if (loggedInUser == null || loggedInUser.isEmpty()) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }
%>
<!doctype html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>NaijaWallet - dashboard</title>
	<link rel="stylesheet" href="${pageContext.request.contextPath}/web/css/styles.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body class="dashboard-page">
	<div class="dashboard-container">
				<!-- Header Section -->
				<header class="dashboard-header">
					<div class="header-left">
						<h1>
							<i class="fas fa-wallet"></i>
							NaijaWallet
						</h1>
						<p class="welcome-message">Welcome, Adebola!</p>
					</div>
					<div class="header-right">
						<div class="account-balance">
							<span class="balance-label">
								Account Balance
							</span>
							<span class="balance-amount">
								&#8358;1,245,850.00
							</span>
						</div>
						<a href="login.html" class="logout-btn">
							<i class="fas fa-sign-out-alt"></i>
						</a>
					</div>
				</header>


				<!-- Quick Actions -->
				<div class="quick-actions">
					<a href="${pageContext.request.contextPath}/web/transfer/transfer.jsp"
						class="action-btn">
						<i class="fas fa-exchange-alt"></i>
						<span>Transfer</span>
					</a>
					<a href="${pageContext.request.contextPath}/web/airtime/airtime.jsp"
						class="action-btn">
						<i class="fas fa-mobile-alt"></i>
						<span>Airtime</span>
					</a>
					<a href="${pageContext.request.contextPath}/web/electricity/electricity.jsp"
						class="action-btn">
						<i class="fas fa-bolt"></i>
						<span>Electricity</span>
					</a>
					<a href="${pageContext.request.contextPath}/web/cable/cable.jsp" class="action-btn">
						<i class="fas fa-tv"></i>
						<span>Cable TV</span>
					</a>
				</div>

           <!--user list  -->
           <section class="content-section">
					<div class="transactions-list" id="userList">
    <!-- JS will populate user list here -->
</div>

					
					<div class="transactions-list">
					<%
					UserDAO dao = new UserDAO();
					User user = new User();
					String userId = "";
					String firstName = "";
					String lastName = "";
					String phone = "";
					String modificationDate = "";

					List<User> users = dao.getUserLimit(5);
					 
					for(User us: users) {
						userId = us.getUserId();
                        firstName = us.getFirstName();
                        lastName = us.getLastName();
                        phone = us.getPhoneNo();
                        modificationDate = us.getModificationDate();
					%>
						<div class="transaction">
							<div style="margin-right: 20px">
							<h3><%=userId%></h3>
							</div>
				 		<div class="transaction-details">
								<p class="transaction-title">
									<%=firstName%> <%=lastName%>
								</p>
								<p class="transaction-date">
									<%=modificationDate %>
								</p>
							</div>
							<div class="transaction-amount debit">
								<%=phone %>
							</div>
						</div>
						
						<%}%>
						
						
					</div>
				</section>
				<br/>
				<br/>
				<!-- Transactions Section -->
				<section class="content-section">
					<div class="section-header">
						<h2>Recent Transactions</h2>
						<a href="#" class="view-all">View All</a>
					</div>
					<div class="transactions-list">
						<div class="transaction">
							<div class="transaction-icon">
								<i class="fas fa-shopping-bag"></i>
							</div>
							<div class="transaction-details">
								<p class="transaction-title">
									Jumia Purchase
								</p>
								<p class="transaction-date">
									Today, 10:45 AM
								</p>
							</div>
							<div class="transaction-amount debit">
								-&#8358;35,000
							</div>
						</div>
						<div class="transaction">
							<div class="transaction-icon">
								<i class="fas fa-exchange-alt"></i>
							</div>
							<div class="transaction-details">
								<p class="transaction-title">
									Transfer to Tunde
								</p>
								<p class="transaction-date">
									Yesterday, 3:20 PM
								</p>
							</div>
							<div class="transaction-amount debit">
								-&#8358;50,000
							</div>
						</div>
						<div class="transaction">
							<div class="transaction-icon">
								<i class="fas fa-coins"></i>
							</div>
							<div class="transaction-details">
								<p class="transaction-title">
									Salary - GTBank
								</p>
								<p class="transaction-date">
									May 1, 9:00 AM
								</p>
							</div>
							<div class="transaction-amount credit">
								+&#8358;450,000
							</div>
						</div>
					</div>
				</section>

				<!-- Bottom Navigation -->
				<div class="bottom-nav">
					<a href="${pageContext.request.contextPath}/web/dashboard/dashboard.jsp" class="nav-item active">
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
					<a href="${pageContext.request.contextPath}/web/profile/profile.jsp" class="nav-item">
						<i class="fas fa-user"></i>
						<span>Profile</span>
					</a>
				</div>
			</div>
		</body>
	</html>
</element>