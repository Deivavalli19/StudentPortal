package com.service;

import com.exception.InvalidInputException;
import com.main.User;

public interface AuthService {
	void register(User user, String confirmPassword, String studentName, String phone, String department, int year,
			String rollNo) throws InvalidInputException;

	User login(String username, String password) throws InvalidInputException;

	void resetPassword(String username, String email, String newPassword, String confirmPassword)
			throws InvalidInputException;
}