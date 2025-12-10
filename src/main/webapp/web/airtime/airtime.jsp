<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Buy Airtime - NaijaWallet</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/web/css/styles.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <div class="service-container">
        <!-- Header Section -->
        <header class="service-header">
            <a href="${pageContext.request.contextPath}/web/dashboard/dashboard.jsp" class="back-btn"><i class="fas fa-arrow-left"></i></a>
            <h1>Buy Airtime</h1>
        </header>

        <!-- Airtime Form -->
        <main class="service-main">
                <form method="post" action="${pageContext.request.contextPath}/AirtimeServlet" class="service-form">
                <div class="airtime-options">
                    <label class="airtime-option"><input type="radio" name="amount" value="100"> <span>&#8358;100</span></label>
                    <label class="airtime-option"><input type="radio" name="amount" value="200"> <span>&#8358;200</span></label>
                    <label class="airtime-option"><input type="radio" name="amount" value="500"> <span>&#8358;500</span></label>
                    <label class="airtime-option"><input type="radio" name="amount" value="1000"> <span>&#8358;1,000</span></label>
                </div>
                <div class="form-group">
                    <label for="network">Network</label>
                    <select id="network" name="network" required>
                        <option value="">Select Network</option>
                        <option value="mtn">MTN</option>
                        <option value="airtel">Airtel</option>
                        <option value="glo">Glo</option>
                        <option value="9mobile">9mobile</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="phone-number">Phone Number</label>
                    <input type="tel" id="phone-number" name="phone" placeholder="0803 123 4567" required>
                </div>
                <button type="submit" class="primary-btn">Buy Airtime</button>
            </form>
        </main>

        <!-- Bottom Navigation -->
        <div class="bottom-nav">
            <a href="${pageContext.request.contextPath}/index.jsp" class="nav-item">
                <i class="fas fa-home"></i>
                <span>Home</span>
            </a>
            <a href="${pageContext.request.contextPath}/web/airtime/airtime.jsp" class="nav-item active">
                <i class="fas fa-mobile-alt"></i>
                <span>Airtime</span>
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