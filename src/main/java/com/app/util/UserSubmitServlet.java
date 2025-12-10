package com.app.util;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.Date;

import com.app.user.dao.UserDAO;
import com.app.user.model.User;

/**
 * Servlet implementation class UserSubmitServlet
 */
@WebServlet("/UserSubmitServlet")
public class UserSubmitServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public UserSubmitServlet() {
		super();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String userid = request.getParameter("userid");
		String firstName = request.getParameter("firstName");
		String lastName = request.getParameter("lastName");
		String email = request.getParameter("email");
		String phoneNo = request.getParameter("phoneNo");
		String password = request.getParameter("password");
		String action = request.getParameter("action");

		// Validate required fields
		if (action == null || action.trim().isEmpty()) {
			request.setAttribute("status", "2");
			request.setAttribute("message", "Action parameter is missing");
			RequestDispatcher dispatcher = request.getRequestDispatcher("/web/authentication/signup.jsp");
			dispatcher.forward(request, response);
			return;
		}

		if (userid == null || userid.trim().isEmpty()) {
			request.setAttribute("status", "2");
			request.setAttribute("message", "User ID is required");
			RequestDispatcher dispatcher = request.getRequestDispatcher("/web/authentication/signup.jsp");
			dispatcher.forward(request, response);
			return;
		}

		if (password == null || password.trim().isEmpty()) {
			request.setAttribute("status", "2");
			request.setAttribute("message", "Password is required");
			RequestDispatcher dispatcher = request.getRequestDispatcher("/web/authentication/signup.jsp");
			dispatcher.forward(request, response);
			return;
		}

		String entryDate = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date());
		String encryptedPassword = PasswordUtil.hashPassword(password.trim());

		User user = new User();
		user.setUserId(userid.trim());
		user.setFirstName(firstName != null ? firstName.trim() : "");
		user.setLastName(lastName != null ? lastName.trim() : "");
		user.setEmail(email != null ? email.trim() : "");
		user.setPhoneNo(phoneNo != null ? phoneNo.trim() : "");
		user.setEntryDate(entryDate);
		user.setModificationDate(entryDate);
		user.setPassword(encryptedPassword);

		UserDAO userDAO = new UserDAO();

		try {
			if ("signup".equals(action)) {
				if (userDAO.checkUser(user.getUserId()) == 1) {
					request.setAttribute("status", "0");
					request.setAttribute("message", "User ID already exists");
					RequestDispatcher dispatcher = request.getRequestDispatcher("/web/authentication/signup.jsp");
					dispatcher.forward(request, response);
					return;
				}

				boolean created = userDAO.insertUser(user);
				if (created) {
					request.getSession().setAttribute("user", user);
					request.setAttribute("status", "1");
					request.setAttribute("message", "Signup successful!");
					response.sendRedirect(request.getContextPath() + "/web/dashboard/dashboard.jsp");
					return;
				} else {
					request.setAttribute("status", "0");
					request.setAttribute("message", "Failed to create user. Please try again.");
					RequestDispatcher dispatcher = request.getRequestDispatcher("/web/authentication/signup.jsp");
					dispatcher.forward(request, response);
					return;
				}

			} else if ("update".equals(action)) {
				if (userDAO.checkUser(user.getUserId()) == 1) {
					int updated = userDAO.updateUser(user);
					if (updated == 1) {
						request.setAttribute("status", "1");
						request.setAttribute("message", "User updated successfully");
					} else {
						request.setAttribute("status", "2");
						request.setAttribute("message", "Failed to update user");
					}
					response.sendRedirect(request.getContextPath() + "/web/dashboard/Users.jsp");
					return;
				}
			} else if ("delete".equals(action)) {
				if (userDAO.checkUser(user.getUserId()) == 1) {
					boolean deleted = userDAO.deleteUser(user.getUserId());
					if (deleted) {
						request.setAttribute("status", "1");
						request.setAttribute("message", "User deleted successfully");
					} else {
						request.setAttribute("status", "2");
						request.setAttribute("message", "Failed to delete user");
					}
					response.sendRedirect(request.getContextPath() + "/web/dashboard/Users.jsp");
					return;
				}
			}

			// default fallback
			request.setAttribute("status", "2");
			RequestDispatcher dispatcher = request.getRequestDispatcher("/web/authentication/signup.jsp");
			dispatcher.forward(request, response);

		} catch (ClassNotFoundException | SQLException e) {
			throw new ServletException("Error processing user action", e);
		}
	}

}
