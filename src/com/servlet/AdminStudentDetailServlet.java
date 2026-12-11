package com.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.AttendanceDAO;
import com.dao.MarksDAO;
import com.dao.StudentDAO;
import com.main.Attendance;
import com.main.Marks;
import com.main.Student;
import com.main.User;

@WebServlet("/api/student-detail")
public class AdminStudentDetailServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		User user = session == null ? null : (User) session.getAttribute("user");
		if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
			resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Admin access required");
			return;
		}

		String idParam = req.getParameter("studentId");
		if (idParam == null) {
			resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing studentId");
			return;
		}

		int studentId;
		try {
			studentId = Integer.parseInt(idParam);
		} catch (NumberFormatException e) {
			resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid studentId");
			return;
		}

		Student student = new StudentDAO().findById(studentId);
		if (student == null) {
			resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Student not found");
			return;
		}

		List<Marks> marks = new MarksDAO().findByStudentId(studentId);
		List<Attendance> attendance = new AttendanceDAO().findByStudentId(studentId);

		resp.setContentType("application/json");
		resp.setCharacterEncoding("UTF-8");

		try (PrintWriter out = resp.getWriter()) {
			StringBuilder json = new StringBuilder();
			json.append("{");
			json.append("\"student\":").append(student.toJson()).append(",");

			// Marks array
			json.append("\"marks\":[");
			for (int i = 0; i < marks.size(); i++) {
				Marks m = marks.get(i);
				if (i > 0)
					json.append(",");
				json.append(String.format(
						"{\"code\":\"%s\",\"name\":\"%s\",\"internal\":%d,\"external\":%d,\"total\":%d}",
						m.getCourseCode(), m.getCourseName(), m.getInternalMark(), m.getExternalMark(), m.getTotal()));
			}
			json.append("],");

			// Attendance array
			json.append("\"attendance\":[");
			for (int i = 0; i < attendance.size(); i++) {
				Attendance a = attendance.get(i);
				if (i > 0)
					json.append(",");
				json.append(String.format("{\"code\":\"%s\",\"name\":\"%s\",\"held\":%d,\"attended\":%d,\"pct\":%.2f}",
						a.getCourseCode(), a.getCourseName(), a.getClassesHeld(), a.getClassesAttended(),
						a.getPercentage()));
			}
			json.append("]}");

			out.print(json.toString());
		}
	}
}