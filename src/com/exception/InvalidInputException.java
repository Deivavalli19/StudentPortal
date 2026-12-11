package com.exception;

/**
 * Phase 2: custom checked exception thrown whenever registration/login input
 * fails validation (empty fields, bad email format, duplicate username, wrong
 * credentials, etc).
 */
public class InvalidInputException extends Exception {

	private static final long serialVersionUID = 1L;

	public InvalidInputException(String message) {
		super(message);
	}
}