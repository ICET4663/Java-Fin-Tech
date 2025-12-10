<%@page import="com.app.user.dao.UserDAO" %>
<%@page import="com.app.user.model.User" %>
<%@page import="java.util.List" %>
<element>
	<html lang="en">
		<head>
			<meta charset="UTF-8">
			<meta name="viewport"
				content="width=device-width, initial-scale=1.0">
			<title>NaijaWallet - users</title>
	
			<link rel="stylesheet"
				href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
				<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous"></script>
		</head>
		<body>
		<div style="width: 80%; margin: auto;">
			<%
			String result = "";
			if(request.getAttribute("status") != null) {
			 result = (String) request.getAttribute("status");

				}
      
		 
        if (result.equals("1") && result != null) {


		%>
		<div class="alert alert-success" role="alert">Data deleted
			successfully!</div>
		
		 <%}

		 if (!result.equals("1") && result != null) {


		%>
		<div class="alert alert-danger" role="alert">Data could not be deleted</div>
		
		 <%}%>
			<table class="table table-sm">
  <thead>
    <tr>
      <th scope="col">#</th>
      <th scope="col">First</th>
      <th scope="col">Last</th>
      <th scope="col">Phone</th>
      <th scope="col">Email</th>
      <th scope="col">Action</th>
    </tr>
  </thead>
  <tbody>
  	<%
					UserDAO dao = new UserDAO();
					User user = new User();
					String userId = "";
					String firstName = "";
					String lastName = "";
					String phone = "";
					String email = "";
					String modificationDate = "";

					List<User> users = dao.getAllUsers();
					 
					for(User us: users) {
						userId = us.getUserId();
                        firstName = us.getFirstName();
                        lastName = us.getLastName();
                        phone = us.getPhoneNo();
                        email = us.getEmail();
                        modificationDate = us.getModificationDate();
					%>
						
						    <tr>
      <th scope="row"><%=userId %></th>
      <td><%=firstName %></td>
      <td><%=lastName %></td>
      <td>@<%=phone %></td>
      <td><%=email %></td>
      <td>
      	<a href="../authentication/signup.jsp?update=<%=userId %>" class="btn btn-primary">Update</a>
      	<a href="../authentication/signup.jsp?delete=true&userId=<%=userId %>" class="btn btn-danger">Delete</a>
    </tr>
						<%}%>
  </tbody>
</table>
		</div>
		</body>
	</html>
</element>