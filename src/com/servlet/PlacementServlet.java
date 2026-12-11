package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.PlacementDAO;
import com.dao.StudentDAO;
import com.main.Student;
import com.main.User;

@WebServlet("/placement")
public class PlacementServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		User user = session == null ? null : (User) session.getAttribute("user");
		if (user == null) {
			resp.sendRedirect("login.html?error=Please+login+first");
			return;
		}
		PlacementDAO dao = new PlacementDAO();
		Student s = new StudentDAO().findByUserId(user.getUserId());
		req.setAttribute("companies", dao.findAllCompanies());
		req.setAttribute("applied",
				s == null ? new java.util.HashSet<Integer>() : dao.appliedPositionIds(s.getStudentId()));
		req.setAttribute("student", s);
		req.getRequestDispatcher("placement.jsp").forward(req, resp);
	}
}