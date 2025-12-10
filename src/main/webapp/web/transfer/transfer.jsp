<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Transfer - NaijaWallet</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/web/css/styles.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <div class="service-container">
        <header class="service-header">
            <a href="${pageContext.request.contextPath}/web/dashboard/dashboard.jsp" class="back-btn"><i class="fas fa-arrow-left"></i></a>
            <h1>Transfer</h1>
        </header>

        <main class="service-main">
            <form method="post" action="${pageContext.request.contextPath}/TransferServlet" class="service-form">
                <div class="form-group">
                    <label for="recipient">Recipient Name</label>
                    <input type="text" id="recipient" name="recipient" placeholder="Recipient name" required>
                </div>
                <div class="form-group">
                    <label for="account">Recipient Account / Phone</label>
                    <input type="text" id="account" name="account" placeholder="Account or phone number" required>
                </div>
                <div class="form-group">
                    <label for="amount">Amount (&#8358;)</label>
                    <input type="number" id="amount" name="amount" placeholder="0.00" required>
                </div>
                <div class="form-group">
                    <label for="note">Note (optional)</label>
                    <input type="text" id="note" name="note" placeholder="Message or reference">
                </div>
                <button type="submit" class="primary-btn">Send</button>
            </form>
        </main>

        <div class="bottom-nav">
            <a href="${pageContext.request.contextPath}/web/dashboard/dashboard.jsp" class="nav-item">
                <i class="fas fa-home"></i>
                <span>Home</span>
            </a>
            <a href="#" class="nav-item active">
                <i class="fas fa-exchange-alt"></i>
                <span>Transfer</span>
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
