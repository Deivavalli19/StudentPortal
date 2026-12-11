package com.servlet;

import java.io.IOException;
import java.io.InputStream;
import java.net.URLEncoder;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.dao.PlacementDAO;
import com.dao.StudentDAO;
import com.main.Position;
import com.main.Student;
import com.main.User;

@WebServlet("/placement/apply")
@MultipartConfig(maxFileSize = 2 * 1024 * 1024, maxRequestSize = 5 * 1024 * 1024)
public class PlacementApplyServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		User user = session == null ? null : (User) session.getAttribute("user");
		if (user == null) {
			resp.sendRedirect(req.getContextPath() + "/login.html?error=Please+login+first");
			return;
		}
		Student s = new StudentDAO().findByUserId(user.getUserId());
		if (s == null) {
			back(req, resp, "err", "Student profile not found.");
			return;
		}

		int positionId;
		double cgpa;
		int backlogs;
		try {
			positionId = Integer.parseInt(req.getParameter("positionId"));
			cgpa = Double.parseDouble(req.getParameter("cgpa"));
			backlogs = Integer.parseInt(req.getParameter("backlogs"));
		} catch (Exception e) {
			back(req, resp, "err", "Please fill all fields with valid numbers.");
			return;
		}
		if (cgpa < 0 || cgpa > 10 || backlogs < 0) {
			back(req, resp, "err", "Invalid CGPA or backlog value.");
			return;
		}

		PlacementDAO dao = new PlacementDAO();
		Position p = dao.findPosition(positionId);
		if (p == null) {
			back(req, resp, "err", "Position not found.");
			return;
		}
		if (cgpa < p.minCgpa || backlogs > p.maxBacklogs) {
			back(req, resp, "err", "You do not meet the eligibility for " + p.title + " (min CGPA " + p.minCgpa
					+ ", max backlogs " + p.maxBacklogs + ").");
			return;
		}

		Part cv = req.getPart("cv");
		Part photo = req.getPart("photo");
		if (cv == null || cv.getSize() == 0 || !ext(cv).equals("pdf")) {
			back(req, resp, "err", "Please upload your CV as a PDF (max 2 MB).");
			return;
		}
		boolean hasPhoto = photo != null && photo.getSize() > 0;
		if (hasPhoto && !(ext(photo).equals("jpg") || ext(photo).equals("jpeg") || ext(photo).equals("png"))) {
			back(req, resp, "err", "Photo must be JPG or PNG.");
			return;
		}

		Path dir = Paths.get(System.getProperty("user.home"), "studentportal_uploads");
		Files.createDirectories(dir);
		long ts = System.currentTimeMillis();
		String cvName = s.getStudentId() + "_" + positionId + "_cv_" + ts + ".pdf";
		String photoName = hasPhoto ? s.getStudentId() + "_" + positionId + "_photo_" + ts + "." + ext(photo) : null;
		save(cv, dir.resolve(cvName));
		if (hasPhoto)
			save(photo, dir.resolve(photoName));

		boolean ok = dao.apply(s.getStudentId(), positionId, cgpa, backlogs, req.getParameter("skills"),
				req.getParameter("note"), cvName, photoName);
		if (ok)
			back(req, resp, "ok", "Application submitted for " + p.title + ". Good luck!");
		else
			back(req, resp, "err", "You have already applied for " + p.title + ".");
	}

	private static String ext(Part part) {
		String n = part.getSubmittedFileName();
		int i = n == null ? -1 : n.lastIndexOf('.');
		return i < 0 ? "" : n.substring(i + 1).toLowerCase();
	}

	private static void save(Part part, Path target) throws IOException {
		try (InputStream in = part.getInputStream()) {
			Files.copy(in, target, StandardCopyOption.REPLACE_EXISTING);
		}
	}

	private void back(HttpServletRequest req, HttpServletResponse resp, String type, String msg) throws IOException {
		resp.sendRedirect(req.getContextPath() + "/placement?type=" + type + "&msg=" + URLEncoder.encode(msg, "UTF-8"));
	}
}