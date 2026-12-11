package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.AnnouncementDAO;
import com.main.User;

@WebServlet("/announcements")
public class AnnouncementServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession(false);
		User user = session == null ? null : (User) session.getAttribute("user");
		if (user == null) {
			resp.sendRedirect("login.html?error=Please+login+first");
			return;
		}
		req.setAttribute("announcements", new AnnouncementDAO().findAll());
		req.getRequestDispatcher("announcements.jsp").forward(req, resp);
	}
}