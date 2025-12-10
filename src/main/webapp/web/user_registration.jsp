<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Registration</title>
    <link rel="stylesheet" href="../css/styles.css">
</head>
<body>
    <div class="service-container">
        <header class="service-header">
            <h1>User Registration</h1>
        </header>
        <main class="service-main">
            <form action="${pageContext.request.contextPath}/UserSubmitSerlvet" method="post">
                <div class="form-group">
                    <label for="user_id">User ID</label>
                    <input type="text" id="user_id" name="userid" required maxlength="50">
                </div>
                <div class="form-group">
                    <label for="first_name">First Name</label>
                    <input type="text" id="first_name" name="firstName" required>
                </div>
                <div class="form-group">
                    <label for="last_name">Last Name</label>
                    <input type="text" id="last_name" name="lastName" required>
                </div>
                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" required>
                </div>
                <div class="form-group">
                    <label for="phone_no">Phone Number</label>
                    <input type="text" id="phone_no" name="phoneNo">
                </div>
                <input type="hidden" name="action" value="signup">
                <button class="primary-btn" type="submit">Register</button>
            </form>
        </main>
    </div>
</body>
</html>
