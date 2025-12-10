<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Transaction Successful</title>
    <link rel="stylesheet" href="../css/styles.css">
</head>
<body>
    <div class="container">
        <h1>Transaction Successful</h1>
        <p class="muted">Service: <strong><%= request.getAttribute("service") != null ? request.getAttribute("service") : "-" %></strong></p>
        <div class="tx-details">
            <% if (request.getAttribute("recipient") != null) { %>
                <p>Recipient: <strong><%= request.getAttribute("recipient") %></strong></p>
            <% } %>
            <% if (request.getAttribute("account") != null) { %>
                <p>Account: <strong><%= request.getAttribute("account") %></strong></p>
            <% } %>
            <% if (request.getAttribute("network") != null) { %>
                <p>Network: <strong><%= request.getAttribute("network") %></strong></p>
            <% } %>
            <% if (request.getAttribute("phone") != null) { %>
                <p>Phone: <strong><%= request.getAttribute("phone") %></strong></p>
            <% } %>
            <% if (request.getAttribute("disco") != null) { %>
                <p>Disco: <strong><%= request.getAttribute("disco") %></strong></p>
            <% } %>
            <% if (request.getAttribute("meter") != null) { %>
                <p>Meter: <strong><%= request.getAttribute("meter") %></strong></p>
            <% } %>
            <% if (request.getAttribute("provider") != null) { %>
                <p>Provider: <strong><%= request.getAttribute("provider") %></strong></p>
            <% } %>
            <% if (request.getAttribute("smartcard") != null) { %>
                <p>Smartcard: <strong><%= request.getAttribute("smartcard") %></strong></p>
            <% } %>
            <p>Amount: <strong>&#8358;<%= request.getAttribute("amount") != null ? request.getAttribute("amount") : "0" %></strong></p>
        </div>
        <a href="../dashboard/dashboard.jsp" class="primary-btn">Back to Dashboard</a>
    </div>
</body>
</html>
