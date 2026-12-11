package com.main;

import java.sql.Date;
import java.util.ArrayList;
import java.util.List;

public class Company {
	public int id;
	public String name, industry, location, website, logoColor, logoFile;
	public String about, eligibility, criteria, process, packageRange;
	public Date lastDate;
	public List<com.main.Position> positions = new ArrayList<com.main.Position>();

	public String initials() {
		return name == null ? "" : name.substring(0, Math.min(2, name.length())).toUpperCase();
	}
}