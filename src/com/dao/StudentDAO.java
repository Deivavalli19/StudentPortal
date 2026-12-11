package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.main.Student;
import com.util.DBConnection;

public class StudentDAO {

	public void insert(Student s) {
		String sql = "INSERT INTO students (user_id, student_name, phone, department, year, roll_no) VALUES (?,?,?,?,?,?)";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, s.getUserId());
			ps.setString(2, s.getStudentName());
			ps.setString(3, s.getPhone());
			ps.setString(4, s.getDepartment());
			ps.setInt(5, s.getYear());
			ps.setString(6, s.getRollNo());
			ps.executeUpdate();
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
	}

	public Student findByUserId(int userId) {
		String sql = "SELECT * FROM students WHERE user_id = ?";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, userId);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					Student s = new Student();
					s.setStudentId(rs.getInt("student_id"));
					s.setUserId(rs.getInt("user_id"));
					s.setStudentName(rs.getString("student_name"));
					s.setPhone(rs.getString("phone"));
					s.setDepartment(rs.getString("department"));
					s.setYear(rs.getInt("year"));
					s.setRollNo(rs.getString("roll_no"));
					return s;
				}
				return null;
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
	}

	public Student findById(int studentId) {
		String sql = "SELECT * FROM students WHERE student_id = ?";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, studentId);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					Student s = new Student();
					s.setStudentId(rs.getInt("student_id"));
					s.setUserId(rs.getInt("user_id"));
					s.setStudentName(rs.getString("student_name"));
					s.setPhone(rs.getString("phone"));
					s.setDepartment(rs.getString("department"));
					s.setYear(rs.getInt("year"));
					s.setRollNo(rs.getString("roll_no"));
					return s;
				}
				return null;
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
	}

	public List<Student> findAll() {
		String sql = "SELECT * FROM students ORDER BY student_name";
		List<Student> list = new ArrayList<>();
		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {
			while (rs.next()) {
				Student s = new Student();
				s.setStudentId(rs.getInt("student_id"));
				s.setUserId(rs.getInt("user_id"));
				s.setStudentName(rs.getString("student_name"));
				s.setPhone(rs.getString("phone"));
				s.setDepartment(rs.getString("department"));
				s.setYear(rs.getInt("year"));
				s.setRollNo(rs.getString("roll_no"));
				list.add(s);
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
		return list;
	}

	public int countAll() {
		String sql = "SELECT COUNT(*) FROM students";
		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {
			return rs.next() ? rs.getInt(1) : 0;
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
	}
}