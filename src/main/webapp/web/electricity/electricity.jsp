<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
	<head>
		<meta charset="UTF-8">
		<meta name="viewport" content="width=device-width, initial-scale=1.0">
		<title>Electricity - NaijaWallet</title>
		<link rel="stylesheet" href="${pageContext.request.contextPath}/web/css/styles.css">
		<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
	</head>
	<body>
		<div class="service-container">
				<!-- Header Section -->
				<header class="service-header">
					<a href="${pageContext.request.contextPath}/web/dashboard/dashboard.jsp" class="back-btn">
						<i class="fas fa-arrow-left"></i>
					</a>
					<h1>Electricity Bill</h1>
				</header>

				<!-- Electricity Form -->
				<main class="service-main">
					<form method="post" action="${pageContext.request.contextPath}/ElectricityServlet" class="service-form">
						<div class="form-group">
							<label for="disco">Disco Company</label>
							<select id="disco" name="disco" required>
								<option value="">Select Disco</option>
								<option value="ikeja">Ikeja Electric</option>
								<option value="eko">Eko Electric</option>
								<option value="phed">PHED</option>
								<option value="kano">Kano Electric</option>
							</select>
						</div>
						<div class="form-group">
							<label for="meter-number">Meter Number</label>
							<input type="text" id="meter-number" name="meter" placeholder="Enter meter number" required>
						</div>
						<div class="form-group">
							<label for="meter-type">Meter Type</label>
							<select id="meter-type" name="meterType">
								<option value="prepaid">Prepaid</option>
								<option value="postpaid">Postpaid</option>
							</select>
						</div>
						<div class="form-group">
							<label for="amount">Amount (&#8358;)</label>
							<input type="number" id="amount" name="amount" placeholder="0.00" required>
						</div>
						<button type="submit" class="primary-btn">Pay Now</button>
					</form>
					</main>

				<!-- Bottom Navigation -->
				<div class="bottom-nav">
					<a href="${pageContext.request.contextPath}/index.jsp" class="nav-item">
						<i class="fas fa-home"></i>
						<span>Home</span>
					</a>
					<a href="${pageContext.request.contextPath}/web/electricity/electricity.jsp" class="nav-item active">
						<i class="fas fa-bolt"></i>
						<span>Electricity</span>
					</a>
					<a href="#" class="nav-item">
						<i class="fas fa-history"></i>
						<span>History</span>
					</a>
					<a href="#" class="nav-item">
						<i class="fas fa-user"></i>
						<span>Profile</span>
					</a>
				</div>
			</div>
		</body>
	</html>
</element>