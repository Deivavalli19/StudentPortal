package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.main.Course;
import com.util.DBConnection;

public class CourseDAO {

	public List<Course> findAll() {
		String sql = "SELECT * FROM courses ORDER BY program, year, semester, course_code";
		List<Course> list = new ArrayList<>();
		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {
			while (rs.next()) {
				list.add(new Course(rs.getInt("course_id"), rs.getString("course_code"), rs.getString("course_name"),
						rs.getInt("semester"), rs.getString("program"), rs.getInt("year")));
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
		return list;
	}

	/**
	 * Server-side check: is this course really part of the student's program and
	 * year? (year = 0 means the course is shared by every year of that program.)
	 * The admin page only filters in the browser, so this is the real guard.
	 */
	public boolean isCourseForStudent(int courseId, String program, int year) {
		String sql = "SELECT 1 FROM courses WHERE course_id = ? AND program = ? AND (year = 0 OR year = ?)";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, courseId);
			ps.setString(2, program);
			ps.setInt(3, year);
			try (ResultSet rs = ps.executeQuery()) {
				return rs.next();
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
	}
}
