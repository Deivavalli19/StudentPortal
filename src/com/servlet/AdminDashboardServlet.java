package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.AnnouncementDAO;
import com.dao.CourseDAO;
import com.dao.StudentDAO;
import com.main.User;

@WebServlet("/admin")
public class AdminDashboardServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession(false);
		User user = session == null ? null : (User) session.getAttribute("user");
		if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
			resp.sendRedirect("login.html?error=Admin+access+only");
			return;
		}

		StudentDAO studentDAO = new StudentDAO();
		req.setAttribute("totalStudents", studentDAO.countAll());
		req.setAttribute("students", studentDAO.findAll());
		req.setAttribute("courses", new CourseDAO().findAll());
		req.setAttribute("totalAnnouncements", new AnnouncementDAO().findAll().size());
		req.getRequestDispatcher("admin.jsp").forward(req, resp);
	}
}