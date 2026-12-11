package com.service;

import java.util.regex.Pattern;

import com.dao.StudentDAO;
import com.dao.UserDAO;
import com.exception.InvalidInputException;
import com.main.Student;
import com.main.User;

public class AuthServiceImpl implements AuthService {

	private static final Pattern EMAIL_PATTERN = Pattern.compile("^[\\w.+-]+@[\\w-]+\\.[a-zA-Z]{2,}$");

	private final UserDAO userDAO;
	private final StudentDAO studentDAO;

	public AuthServiceImpl(UserDAO userDAO, StudentDAO studentDAO) {
		this.userDAO = userDAO;
		this.studentDAO = studentDAO;
	}

	@Override
	public void register(User user, String confirmPassword, String studentName, String phone, String department,
			int year, String rollNo) throws InvalidInputException {

		if (isBlank(user.getUsername()) || isBlank(user.getPassword()) || isBlank(user.getEmail())
				|| isBlank(studentName) || isBlank(department) || isBlank(rollNo)) {
			throw new InvalidInputException("All fields are required.");
		}
		if (user.getUsername().length() < 4) {
			throw new InvalidInputException("Username must be at least 4 characters.");
		}
		if (user.getPassword().length() < 6) {
			throw new InvalidInputException("Password must be at least 6 characters.");
		}
		if (!user.getPassword().equals(confirmPassword)) {
			throw new InvalidInputException("Passwords do not match.");
		}
		if (!EMAIL_PATTERN.matcher(user.getEmail()).matches()) {
			throw new InvalidInputException("Email format is invalid.");
		}
		if (userDAO.existsUsername(user.getUsername())) {
			throw new InvalidInputException("Username is already taken.");
		}

		int userId = userDAO.insert(user);
		studentDAO.insert(new Student(userId, studentName, phone, department, year, rollNo));
	}

	@Override
	public User login(String username, String password) throws InvalidInputException {
		if (isBlank(username) || isBlank(password)) {
			throw new InvalidInputException("Username and password are required.");
		}
		User user = userDAO.findByUsername(username);
		if (user == null || !user.getPassword().equals(password)) {
			throw new InvalidInputException("Invalid username or password.");
		}
		return user;
	}

	@Override
	public void resetPassword(String username, String email, String newPassword, String confirmPassword)
			throws InvalidInputException {

		if (isBlank(username) || isBlank(email) || isBlank(newPassword)) {
			throw new InvalidInputException("All fields are required.");
		}
		if (newPassword.length() < 6) {
			throw new InvalidInputException("New password must be at least 6 characters.");
		}
		if (!newPassword.equals(confirmPassword)) {
			throw new InvalidInputException("Passwords do not match.");
		}
		User user = userDAO.findByUsername(username);
		if (user == null || !user.getEmail().equalsIgnoreCase(email)) {
			throw new InvalidInputException("Username and email do not match our records.");
		}
		userDAO.updatePassword(username, newPassword);
	}

	private boolean isBlank(String s) {
		return s == null || s.trim().isEmpty();
	}
}