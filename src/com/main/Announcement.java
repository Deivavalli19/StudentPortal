package com.main;

import java.sql.Date;

public class Announcement {
	private int announcementId;
	private String title;
	private String description;
	private Date announcementDate;

	public Announcement() {
	}

	public Announcement(int announcementId, String title, String description, Date announcementDate) {
		this.announcementId = announcementId;
		this.title = title;
		this.description = description;
		this.announcementDate = announcementDate;
	}

	public int getAnnouncementId() {
		return announcementId;
	}

	public void setAnnouncementId(int announcementId) {
		this.announcementId = announcementId;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public Date getAnnouncementDate() {
		return announcementDate;
	}

	public void setAnnouncementDate(Date announcementDate) {
		this.announcementDate = announcementDate;
	}
}