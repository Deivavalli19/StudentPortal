package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.main.Announcement;
import com.util.DBConnection;

public class AnnouncementDAO {

	public List<Announcement> findAll() {
		String sql = "SELECT * FROM announcements ORDER BY announcement_date DESC, announcement_id DESC";
		List<Announcement> list = new ArrayList<>();
		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {
			while (rs.next()) {
				list.add(new Announcement(rs.getInt("announcement_id"), rs.getString("title"),
						rs.getString("description"), rs.getDate("announcement_date")));
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
		return list;
	}

	public void insert(String title, String description) {
		String sql = "INSERT INTO announcements (title, description, announcement_date) VALUES (?, ?, CURRENT_DATE())";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, title);
			ps.setString(2, description);
			ps.executeUpdate();
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
	}
}