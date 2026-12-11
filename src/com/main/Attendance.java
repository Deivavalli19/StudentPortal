package com.main;

public class Attendance {
	private String courseCode;
	private String courseName;
	private int classesHeld;
	private int classesAttended;
	private double percentage;

	public Attendance() {
	}

	public Attendance(String courseCode, String courseName, int classesHeld, int classesAttended, double percentage) {
		this.courseCode = courseCode;
		this.courseName = courseName;
		this.classesHeld = classesHeld;
		this.classesAttended = classesAttended;
		this.percentage = percentage;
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

	public int getClassesHeld() {
		return classesHeld;
	}

	public void setClassesHeld(int classesHeld) {
		this.classesHeld = classesHeld;
	}

	public int getClassesAttended() {
		return classesAttended;
	}

	public void setClassesAttended(int classesAttended) {
		this.classesAttended = classesAttended;
	}

	public double getPercentage() {
		return percentage;
	}

	public void setPercentage(double percentage) {
		this.percentage = percentage;
	}
}