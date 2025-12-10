<%@page import="com.app.user.dao.UserDAO" %>
<%@page import="com.app.user.model.User" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Sign Up</title>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC"
	crossorigin="anonymous">
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"
	integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM"
	crossorigin="anonymous"></script>
<link rel="stylesheet" href="/JavaWeb/web/css/styles.css">
</head>
<body>
<%
String update = request.getParameter("update");
String delete = request.getParameter("delete");
String userIdParam = request.getParameter("userId");
String userId = "";
String firstName = "";
String lastName = "";
String email = "";
String phoneNo = "";
String password = "";
String buttonText = "Sign Up"; 
String action = "signup"; // Default action
String btnColor = "primary"; // Default button color


if (update != null && !update.isEmpty()) {
buttonText = "Update"; // Change button text if updating
action = "update"; // Change action to update
    UserDAO dao = new UserDAO();
    User user = dao.getUser(update);
    if (user != null) {
        userId = user.getUserId();
        firstName = user.getFirstName();
        lastName = user.getLastName();
        email = user.getEmail();
        phoneNo = user.getPhoneNo();
        password = user.getPassword(); // Assuming you want to pre-fill the password
    }
}

if (delete != null && userIdParam != null && !userIdParam.isEmpty()) {
btnColor = "btn-danger"; // Change button color for delete action
buttonText = "Delete";
action = "delete";
    UserDAO dao = new UserDAO();
User user = dao.getUser(userIdParam);
    if (user != null) {
        userId = user.getUserId();
        firstName = user.getFirstName();
        lastName = user.getLastName();
        email = user.getEmail();
        phoneNo = user.getPhoneNo();
        password = user.getPassword(); // Assuming you want to pre-fill the password
    }
}


 
%>
	<div class="container">
		<h1><%=buttonText%></h1>
		<%
			String result = "";
			if(request.getAttribute("status") != null) {
			 result = (String) request.getAttribute("status");

				}
      
		 
        if (result.equals("1") && result != null) {


		%>
		<div class="alert alert-success" role="alert">Data submitted
			successfully!</div>
		
		 <%}

		 if (result.equals("0") && result != null) {


		%>
		<div class="alert alert-danger" role="alert">Data already exist</div>
		
		 <%}%>
	<%	 if (result.equals("2") && result != null) {


		%>
		<div class="alert alert-danger" role="alert">Data does not exist</div>
		
		 <%}%>
		
		<form action="${pageContext.request.contextPath}/UserSubmitServlet" method="post">
			<input type="text" placeholder="userid" value="<%=userId %>"
				name="userid" required>
			<input type="text" placeholder="firstname" value="<%=firstName %>" name="firstName" required>
			<input type="text" placeholder="lastname" value="<%=lastName%>" name="lastName" required>
			<input type="email" placeholder="email" value="<%=email %>" name="email" required>
			<input type="password" placeholder="password" value="" name="password" required>
			<input type="text" placeholder="phone no" value="<%=phoneNo %>" name="phoneNo" required>
				<input type="hidden" name="action" value="<%=action%>">
			<button type="submit" class="<%=btnColor%>"><%=buttonText%></button>
			<p class="toggle-form">
				Already have an account? <a href="../../index.jsp">Login</a>
			</p>
		</form>
	</div>
</body>
</html>