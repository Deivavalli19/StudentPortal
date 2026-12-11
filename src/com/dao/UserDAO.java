package com.dao;

import com.main.User;

public interface UserDAO {
	boolean existsUsername(String username);

	User findByUsername(String username);

	int insert(User user); // returns generated user_id

	void updatePassword(String username, String newPassword);
}