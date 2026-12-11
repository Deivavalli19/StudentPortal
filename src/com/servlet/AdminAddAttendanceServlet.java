package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.AttendanceDAO;
import com.dao.CourseDAO;
import com.dao.StudentDAO;
import com.main.Student;
import com.main.User;

@WebServlet("/addAttendance")
public class AdminAddAttendanceServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		HttpSession session = req.getSession(false);
		User user = session == null ? null : (User) session.getAttribute("user");
		if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
			resp.sendRedirect("login.html?error=Admin+access+only");
			return;
		}

		try {
			int studentId = Integer.parseInt(req.getParameter("studentId"));
			int courseId = Integer.parseInt(req.getParameter("courseId"));
			int held = Integer.parseInt(req.getParameter("classesHeld"));
			int attended = Integer.parseInt(req.getParameter("classesAttended"));
			if (held < 0 || attended < 0 || attended > held) {
				resp.sendRedirect("admin?error=Classes+attended+cannot+be+more+than+classes+held");
				return;
			}
			Student student = new StudentDAO().findById(studentId);
			if (student == null) {
				resp.sendRedirect("admin?error=Student+not+found");
				return;
			}
			if (!new CourseDAO().isCourseForStudent(courseId, student.getDepartment(), student.getYear())) {
				resp.sendRedirect("admin?error=That+course+does+not+belong+to+this+student%27s+program+and+year");
				return;
			}
			new AttendanceDAO().save(studentId, courseId, held, attended);
			resp.sendRedirect("admin?added=attendance");
		} catch (NumberFormatException e) {
			resp.sendRedirect("admin?error=Invalid+attendance+input");
		} catch (RuntimeException e) {
			resp.sendRedirect("admin?error=Database+error+while+saving+attendance");
		}
	}
}
