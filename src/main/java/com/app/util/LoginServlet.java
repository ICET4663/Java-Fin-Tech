package com.app.util;

import com.app.user.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoginServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String username = request.getParameter("username");
		String password = request.getParameter("password");

		if (username == null || username.isEmpty() || password == null || password.isEmpty()) {
			response.sendRedirect(request.getContextPath() + "/index.jsp?login=failed");
			return;
		}

		UserDAO userDAO = new UserDAO();
		boolean passwordMatch = false;
		try {
			// Allow login using either email or user id
			if (username != null && username.contains("@")) {
				passwordMatch = userDAO.verifyUser(username, password);
			} else {
				// try user id first, fall back to email
				passwordMatch = userDAO.verifyUserByUserId(username, password);
				if (!passwordMatch) {
					passwordMatch = userDAO.verifyUser(username, password);
				}
			}
		} catch (ClassNotFoundException e) {
			throw new ServletException("Error verifying user", e);
		}

		if (passwordMatch) {
			// Store user in session for persistence
			request.getSession().setAttribute("loggedInUser", username);
			response.sendRedirect(request.getContextPath() + "/web/dashboard/dashboard.jsp");
		} else {
			// redirect back to login with an error flag
			response.sendRedirect(request.getContextPath() + "/index.jsp?login=failed");
		}
	}

}