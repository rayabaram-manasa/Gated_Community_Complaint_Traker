package com.gated.exception;

public class ComplaintNotFoundException extends RuntimeException{

	public ComplaintNotFoundException(String message) {
        super(message);
    }
}
