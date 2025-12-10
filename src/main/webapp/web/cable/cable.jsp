<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cable TV - NaijaWallet</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/web/css/styles.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <div class="service-container">
        <!-- Header Section -->
        <header class="service-header">
            <a href="${pageContext.request.contextPath}/web/dashboard/dashboard.jsp" class="back-btn"><i class="fas fa-arrow-left"></i></a>
            <h1>Cable TV Subscription</h1>
        </header>

        <!-- Cable TV Form -->
        <main class="service-main">
            <form method="post" action="${pageContext.request.contextPath}/CableServlet" class="service-form">
                <div class="form-group">
                    <label for="provider">Service Provider</label>
                    <select id="provider" name="provider" required>
                        <option value="">Select Provider</option>
                        <option value="dstv">DSTV</option>
                        <option value="gotv">GOTV</option>
                        <option value="startimes">StarTimes</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="smartcard">Smartcard Number</label>
                    <input type="text" id="smartcard" name="smartcard" placeholder="Enter smartcard number" required>
                </div>
                <div class="form-group">
                    <label for="package">Select Package</label>
                    <select id="package" name="pack" required>
                        <option value="">Choose Package</option>
                        <option value="premium">DSTV Premium - &#8358;24,500</option>
                        <option value="compact">DSTV Compact - &#8358;12,400</option>
                        <option value="confam">GOtv Confam - &#8358;5,600</option>
                    </select>
                </div>
                <button type="submit" class="primary-btn">Subscribe Now</button>
            </form>
        </main>

        <!-- Bottom Navigation -->
        <div class="bottom-nav">
            <a href="${pageContext.request.contextPath}/index.jsp" class="nav-item">
                <i class="fas fa-home"></i>
                <span>Home</span>
            </a>
            <a href="${pageContext.request.contextPath}/web/cable/cable.jsp" class="nav-item active">
                <i class="fas fa-tv"></i>
                <span>Cable TV</span>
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