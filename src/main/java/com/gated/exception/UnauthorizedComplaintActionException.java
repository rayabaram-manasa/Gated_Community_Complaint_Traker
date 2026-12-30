package com.gated.exception;

public class UnauthorizedComplaintActionException extends RuntimeException {
    public UnauthorizedComplaintActionException(String message) {
        super(message);
    }
}
