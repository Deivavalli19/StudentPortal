package com.main;

public class Course {
	private int courseId;
	private String courseCode;
	private String courseName;
	private int semester;
	private String program;
	private int year;

	public Course() {
	}

	public Course(int courseId, String courseCode, String courseName, int semester, String program, int year) {
		this.courseId = courseId;
		this.courseCode = courseCode;
		this.courseName = courseName;
		this.semester = semester;
		this.program = program;
		this.year = year;
	}

	public int getCourseId() {
		return courseId;
	}

	public void setCourseId(int courseId) {
		this.courseId = courseId;
	}

	public String getCourseCode() {
		return courseCode;
	}

	public void setCourseCode(String courseCode) {
		this.courseCode = courseCode;
	}

	public String getCourseName() {
		return courseName;
	}

	public void setCourseName(String courseName) {
		this.courseName = courseName;
	}

	public int getSemester() {
		return semester;
	}

	public void setSemester(int semester) {
		this.semester = semester;
	}

	public String getProgram() {
		return program;
	}

	public void setProgram(String program) {
		this.program = program;
	}

	public int getYear() {
		return year;
	}

	public void setYear(int year) {
		this.year = year;
	}
}