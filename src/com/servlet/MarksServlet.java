package com.servlet;

import java.io.IOException;
import java.util.Collections;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.AnnouncementDAO;
import com.dao.MarksDAO;
import com.dao.StudentDAO;
import com.main.Student;
import com.main.User;

@WebServlet("/marks")
public class MarksServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		User user = session == null ? null : (User) session.getAttribute("user");
		if (user == null) {
			resp.sendRedirect("login.html?error=Please+login+first");
			return;
		}

		Student student = new StudentDAO().findByUserId(user.getUserId());
		req.setAttribute("marksList",
				student == null ? Collections.emptyList() : new MarksDAO().findByStudentId(student.getStudentId()));
		req.setAttribute("announcements", new AnnouncementDAO().findAll());

		req.getRequestDispatcher("marks.jsp").forward(req, resp);
	}
}