package com.main;

/** Profile info for a logged-in user, one row per student. */
public class Student {
	private int studentId;
	private int userId;
	private String studentName;
	private String phone;
	private String department;
	private int year;
	private String rollNo;

	public Student() {
	}

	public Student(int userId, String studentName, String phone, String department, int year, String rollNo) {
		this.userId = userId;
		this.studentName = studentName;
		this.phone = phone;
		this.department = department;
		this.year = year;
		this.rollNo = rollNo;
	}

	public int getStudentId() {
		return studentId;
	}

	public void setStudentId(int studentId) {
		this.studentId = studentId;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public String getStudentName() {
		return studentName;
	}

	public void setStudentName(String studentName) {
		this.studentName = studentName;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public String getDepartment() {
		return department;
	}

	public void setDepartment(String department) {
		this.department = department;
	}

	public int getYear() {
		return year;
	}

	public void setYear(int year) {
		this.year = year;
	}

	public String getRollNo() {
		return rollNo;
	}

	public void setRollNo(String rollNo) {
		this.rollNo = rollNo;
	}

	/**
	 * Phase 3 requirement: represent this record as JSON (hand-built, no external
	 * library needed - fine for a "simple structure").
	 */
	public String toJson() {
		return "{" + "\"studentId\":" + studentId + "," + "\"studentName\":\"" + esc(studentName) + "\","
				+ "\"phone\":\"" + esc(phone) + "\"," + "\"department\":\"" + esc(department) + "\"," + "\"year\":"
				+ year + "," + "\"rollNo\":\"" + esc(rollNo) + "\"" + "}";
	}

	private String esc(String s) {
		return s == null ? "" : s.replace("\"", "\\\"");
	}
}