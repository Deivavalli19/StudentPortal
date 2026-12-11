package com.main;

/**
 * One row of the marks table, joined with course_code/course_name for display.
 */
public class Marks {
	private String courseCode;
	private String courseName;
	private int internalMark;
	private int externalMark;
	private int total;

	public Marks() {
	}

	public Marks(String courseCode, String courseName, int internalMark, int externalMark, int total) {
		this.courseCode = courseCode;
		this.courseName = courseName;
		this.internalMark = internalMark;
		this.externalMark = externalMark;
		this.total = total;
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

	public int getInternalMark() {
		return internalMark;
	}

	public void setInternalMark(int internalMark) {
		this.internalMark = internalMark;
	}

	public int getExternalMark() {
		return externalMark;
	}

	public void setExternalMark(int externalMark) {
		this.externalMark = externalMark;
	}

	public int getTotal() {
		return total;
	}

	public void setTotal(int total) {
		this.total = total;
	}
}