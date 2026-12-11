package com.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Single place that knows how to open a MySQL connection. Change DB_URL /
 * DB_USER / DB_PASSWORD to match your own MySQL setup. Requires
 * mysql-connector-j-<version>.jar in WebContent/WEB-INF/lib.
 */
public class DBConnection {

	private static final String DB_URL = "jdbc:mysql://localhost:3306/student_portal?useSSL=false&serverTimezone=UTC";
	private static final String DB_USER = "root";
	private static final String DB_PASSWORD = "root123"; // <-- change to your MySQL password

	public static Connection getConnection() throws SQLException {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			throw new SQLException(
					"MySQL JDBC driver not found. Download mysql-connector-j and put the "
							+ "jar in WebContent/WEB-INF/lib, then right-click it -> Build Path -> Add to Build Path.",
					e);
		}
		return DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
	}
}