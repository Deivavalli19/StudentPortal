package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.StudentDAO;
import com.dao.UserDAO;
import com.dao.UserDAOImpl;
import com.exception.InvalidInputException;
import com.main.User;
import com.service.AuthService;
import com.service.AuthServiceImpl;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		UserDAO userDAO = new UserDAOImpl();
		StudentDAO studentDAO = new StudentDAO();
		AuthService authService = new AuthServiceImpl(userDAO, studentDAO);

		User user = new User(req.getParameter("username"), req.getParameter("password"), req.getParameter("email"));
		int year;
		try {
			year = Integer.parseInt(req.getParameter("year"));
		} catch (NumberFormatException e) {
			year = 1;
		}

		try {
			authService.register(user, req.getParameter("confirmPassword"), req.getParameter("studentName"),
					req.getParameter("phone"), req.getParameter("department"), year, req.getParameter("rollNo"));
			resp.sendRedirect("login.html?registered=1");
		} catch (InvalidInputException e) {
			resp.sendRedirect("register.html?error=" + java.net.URLEncoder.encode(e.getMessage(), "UTF-8"));
		} catch (RuntimeException e) {
			resp.sendRedirect("register.html?error=" + java.net.URLEncoder
					.encode("Database error - check MySQL is running and the JDBC jar is on the build path.", "UTF-8"));
		}
	}
}