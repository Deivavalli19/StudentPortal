package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.UserDAOImpl;
import com.exception.InvalidInputException;
import com.main.User;
import com.service.AuthService;
import com.service.AuthServiceImpl;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		AuthService authService = new AuthServiceImpl(new UserDAOImpl(), new com.dao.StudentDAO());

		try {
			User user = authService.login(req.getParameter("username"), req.getParameter("password"));
			HttpSession session = req.getSession(true);
			session.setAttribute("user", user);
			session.setMaxInactiveInterval(30 * 60);
			resp.sendRedirect("ADMIN".equalsIgnoreCase(user.getRole()) ? "admin" : "dashboard");
		} catch (InvalidInputException e) {
			resp.sendRedirect("login.html?error=" + java.net.URLEncoder.encode(e.getMessage(), "UTF-8"));
		} catch (RuntimeException e) {
			resp.sendRedirect("login.html?error=" + java.net.URLEncoder
					.encode("Database error - check MySQL is running and the JDBC jar is on the build path.", "UTF-8"));
		}
	}
}