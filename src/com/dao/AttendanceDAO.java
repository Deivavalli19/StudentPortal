package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.main.Attendance;
import com.util.DBConnection;

public class AttendanceDAO {

	public List<Attendance> findByStudentId(int studentId) {
		// Percentage is calculated here from the two counts, so it can never be stale
		// or disagree with classes_held / classes_attended.
		String sql = "SELECT c.course_code, c.course_name, a.classes_held, a.classes_attended, "
				+ "COALESCE(ROUND(a.classes_attended * 100.0 / NULLIF(a.classes_held, 0), 2), 0) AS pct "
				+ "FROM attendance a JOIN courses c ON a.course_id = c.course_id " + "WHERE a.student_id = ? "
				+ "ORDER BY c.course_code";
		List<Attendance> list = new ArrayList<>();
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, studentId);
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					list.add(new Attendance(rs.getString("course_code"), rs.getString("course_name"),
							rs.getInt("classes_held"), rs.getInt("classes_attended"), rs.getDouble("pct")));
				}
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
		return list;
	}

	public double averagePercentage(int studentId) {
		List<Attendance> list = findByStudentId(studentId);
		if (list.isEmpty())
			return 0;
		double sum = 0;
		for (Attendance a : list)
			sum += a.getPercentage();
		return sum / list.size();
	}

	/**
	 * Adds attendance for a student+course, or UPDATES it if one already exists
	 * (needs the UNIQUE KEY from schema.sql). Previously every submit inserted a
	 * new duplicate row.
	 */
	public void save(int studentId, int courseId, int classesHeld, int classesAttended) {
		String sql = "INSERT INTO attendance (student_id, course_id, classes_held, classes_attended, percentage) "
				+ "VALUES (?,?,?,?,?) ON DUPLICATE KEY UPDATE classes_held = VALUES(classes_held), "
				+ "classes_attended = VALUES(classes_attended), percentage = VALUES(percentage)";
		double percentage = classesHeld == 0 ? 0 : (classesAttended * 100.0 / classesHeld);
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, studentId);
			ps.setInt(2, courseId);
			ps.setInt(3, classesHeld);
			ps.setInt(4, classesAttended);
			ps.setDouble(5, percentage);
			ps.executeUpdate();
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
	}
}
