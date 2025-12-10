<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>
    <link rel="stylesheet" href="web/css/styles.css" >
    <style>
        .alert {
            padding: 12px 16px;
            margin-bottom: 20px;
            border-radius: 4px;
            font-weight: 500;
            animation: slideDown 0.3s ease-out;
        }
        
        .alert-error {
            background-color: #fee;
            color: #c33;
            border-left: 4px solid #c33;
        }
        
        .alert-success {
            background-color: #efe;
            color: #3c3;
            border-left: 4px solid #3c3;
        }
        
        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>
<body class="auth-page">
    <div class="container">
        <h1>Login</h1>
        
        <%
            String loginFailed = request.getParameter("login");
            if ("failed".equals(loginFailed)) {
        %>
        <div class="alert alert-error">
            &#x274C; Invalid username or password. Please try again.
        </div>
        <%
            }
        %>
        
        <form action="${pageContext.request.contextPath}/LoginServlet" method="post">
            <input type="text" placeholder="Email or User ID" required name="username" autofocus>
            <input type="password" placeholder="Password" required name="password">             
            <button type="submit">Login</button>
            <p class="toggle-form">Don't have an account? <a href="web/authentication/signup.jsp">Sign up</a></p>
        </form>
    </div>
</body>
</html>