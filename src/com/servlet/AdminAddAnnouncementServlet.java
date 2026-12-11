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

@WebServlet("/addAnnouncement")
public class AdminAddAnnouncementServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		User user = session == null ? null : (User) session.getAttribute("user");
		if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
			resp.sendRedirect("login.html?error=Admin+access+only");
			return;
		}

		String title = req.getParameter("title");
		String description = req.getParameter("description");

		if (title == null || title.trim().isEmpty() || description == null || description.trim().isEmpty()) {
			resp.sendRedirect("admin?error=Title+and+Description+are+required");
			return;
		}

		try {
			new AnnouncementDAO().insert(title.trim(), description.trim());
			resp.sendRedirect("admin?added=announcement");
		} catch (RuntimeException e) {
			resp.sendRedirect("admin?error=Database+error+while+saving+announcement");
		}
	}
}