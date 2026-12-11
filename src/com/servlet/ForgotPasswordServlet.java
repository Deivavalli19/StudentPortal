package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.StudentDAO;
import com.dao.UserDAOImpl;
import com.exception.InvalidInputException;
import com.service.AuthService;
import com.service.AuthServiceImpl;

@WebServlet("/forgotPassword")
public class ForgotPasswordServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		AuthService authService = new AuthServiceImpl(new UserDAOImpl(), new StudentDAO());

		try {
			authService.resetPassword(req.getParameter("username"), req.getParameter("email"),
					req.getParameter("newPassword"), req.getParameter("confirmNewPassword"));
			resp.sendRedirect("login.html?resetSuccess=1");
		} catch (InvalidInputException e) {
			resp.sendRedirect("forgot-password.html?error=" + java.net.URLEncoder.encode(e.getMessage(), "UTF-8"));
		} catch (RuntimeException e) {
			resp.sendRedirect("forgot-password.html?error="
					+ java.net.URLEncoder.encode("Database error - check MySQL is running.", "UTF-8"));
		}
	}
}