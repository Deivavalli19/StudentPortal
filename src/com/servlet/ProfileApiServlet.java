package com.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.StudentDAO;
import com.main.Student;
import com.main.User;

@WebServlet("/api/profile")
public class ProfileApiServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession(false);
		User user = session == null ? null : (User) session.getAttribute("user");
		if (user == null) {
			resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Login required");
			return;
		}

		Student student = new StudentDAO().findByUserId(user.getUserId());
		resp.setContentType("application/json");
		try (PrintWriter out = resp.getWriter()) {
			out.print(student == null ? "{}" : student.toJson());
		}
	}
}