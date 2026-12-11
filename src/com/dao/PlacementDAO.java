package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

import com.main.Company;
import com.main.Position;
import com.util.DBConnection;

public class PlacementDAO {

	public List<Company> findAllCompanies() {
		Map<Integer, Company> map = new LinkedHashMap<>();
		try (Connection con = DBConnection.getConnection()) {
			try (PreparedStatement ps = con.prepareStatement("SELECT * FROM companies ORDER BY company_id");
					ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					Company c = new Company();
					c.id = rs.getInt("company_id");
					c.name = rs.getString("name");
					c.industry = rs.getString("industry");
					c.location = rs.getString("location");
					c.website = rs.getString("website");
					c.logoColor = rs.getString("logo_color");
					c.logoFile = rs.getString("logo_file");
					c.about = rs.getString("about");
					c.eligibility = rs.getString("eligibility");
					c.criteria = rs.getString("criteria");
					c.process = rs.getString("process");
					c.packageRange = rs.getString("package_range");
					c.lastDate = rs.getDate("last_date");
					map.put(c.id, c);
				}
			}
			try (PreparedStatement ps = con
					.prepareStatement("SELECT * FROM placement_positions ORDER BY company_id, position_id");
					ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					Position p = mapPosition(rs);
					Company c = map.get(p.companyId);
					if (c != null) {
						c.positions.add(p);
					}
				}
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
		return new ArrayList<>(map.values());
	}

	public Position findPosition(int positionId) {
		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement("SELECT * FROM placement_positions WHERE position_id=?")) {
			ps.setInt(1, positionId);
			try (ResultSet rs = ps.executeQuery()) {
				return rs.next() ? mapPosition(rs) : null;
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
	}

	public Set<Integer> appliedPositionIds(int studentId) {
		Set<Integer> ids = new HashSet<>();
		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con
						.prepareStatement("SELECT position_id FROM placement_applications WHERE student_id=?")) {
			ps.setInt(1, studentId);
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					ids.add(rs.getInt(1));
				}
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
		return ids;
	}

	/** Returns false if the student already applied to this position. */
	public boolean apply(int studentId, int positionId, double cgpa, int backlogs, String skills, String note,
			String cvFile, String photoFile) {
		String sql = "INSERT INTO placement_applications "
				+ "(student_id, position_id, cgpa, backlogs, skills, cover_note, cv_file, photo_file) "
				+ "VALUES (?,?,?,?,?,?,?,?)";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, studentId);
			ps.setInt(2, positionId);
			ps.setDouble(3, cgpa);
			ps.setInt(4, backlogs);
			ps.setString(5, skills);
			ps.setString(6, note);
			ps.setString(7, cvFile);
			ps.setString(8, photoFile);
			ps.executeUpdate();
			return true;
		} catch (SQLException e) {
			if (e.getErrorCode() == 1062) {
				return false; // duplicate application
			}
			throw new RuntimeException(e);
		}
	}

	private Position mapPosition(ResultSet rs) throws SQLException {
		Position p = new Position();
		p.id = rs.getInt("position_id");
		p.companyId = rs.getInt("company_id");
		p.title = rs.getString("title");
		p.description = rs.getString("description");
		p.requirements = rs.getString("requirements");
		p.openings = rs.getInt("openings");
		p.ctc = rs.getString("ctc");
		p.minCgpa = rs.getDouble("min_cgpa");
		p.maxBacklogs = rs.getInt("max_backlogs");
		return p;
	}
}