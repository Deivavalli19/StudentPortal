package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.main.Marks;
import com.util.DBConnection;

public class MarksDAO {

	/** Marks scheme. Change these two numbers if your college uses a different split. */
	public static final int MAX_INTERNAL = 40;
	public static final int MAX_EXTERNAL = 60;

	public List<Marks> findByStudentId(int studentId) {
		// total is calculated from the two marks so it can never be out of sync.
		String sql = "SELECT c.course_code, c.course_name, m.internal_mark, m.external_mark, "
				+ "(m.internal_mark + m.external_mark) AS total "
				+ "FROM marks m JOIN courses c ON m.course_id = c.course_id " + "WHERE m.student_id = ? "
				+ "ORDER BY c.course_code";
		List<Marks> list = new ArrayList<>();
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, studentId);
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					list.add(new Marks(rs.getString("course_code"), rs.getString("course_name"),
							rs.getInt("internal_mark"), rs.getInt("external_mark"), rs.getInt("total")));
				}
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
		return list;
	}

	public double averageTotal(int studentId) {
		List<Marks> list = findByStudentId(studentId);
		if (list.isEmpty())
			return 0;
		double sum = 0;
		for (Marks m : list)
			sum += m.getTotal();
		return sum / list.size();
	}

	/** Adds marks, or UPDATES the existing row for that student+course (no duplicates). */
	public void save(int studentId, int courseId, int internalMark, int externalMark) {
		String sql = "INSERT INTO marks (student_id, course_id, internal_mark, external_mark, total) VALUES (?,?,?,?,?) "
				+ "ON DUPLICATE KEY UPDATE internal_mark = VALUES(internal_mark), "
				+ "external_mark = VALUES(external_mark), total = VALUES(total)";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, studentId);
			ps.setInt(2, courseId);
			ps.setInt(3, internalMark);
			ps.setInt(4, externalMark);
			ps.setInt(5, internalMark + externalMark);
			ps.executeUpdate();
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
	}
}
