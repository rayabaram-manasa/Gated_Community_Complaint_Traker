package com.gated.exception;

import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpServletRequest;

@ControllerAdvice
public class GlobalExceptionHandler {

	@ExceptionHandler(IllegalArgumentException.class)
	public String handleIllegalArgument(
			IllegalArgumentException ex,
			HttpServletRequest request,
			RedirectAttributes redirectAttributes,
			Model model) {
		String message = (ex.getMessage() != null && !ex.getMessage().isBlank())
				? ex.getMessage()
				: "Invalid request.";

		String referer = request.getHeader("Referer");
		if (referer != null && !referer.isBlank()) {
			redirectAttributes.addFlashAttribute("errorMessage", message);
			return "redirect:" + referer;
		}

		// Fallback when there is no Referer header (matches the complaint dashboard redirect)
		redirectAttributes.addFlashAttribute("errorMessage", message);
		return "redirect:/complaints/dashboard";
	}

	@ExceptionHandler(Exception.class)
	public String handleGenericException(Exception ex, Model model) {
		model.addAttribute("errorMessage", "Something went wrong. Please try again.");
		return "error";
	}

	@ExceptionHandler(ComplaintNotFoundException.class)
	public String handleNotFound(ComplaintNotFoundException ex, RedirectAttributes redirectAttributes) {
		redirectAttributes.addFlashAttribute("errorMessage", ex.getMessage());
		return "redirect:/complaints/dashboard";
	}

	@ExceptionHandler(UnauthorizedComplaintActionException.class)
	public String handleUnauthorized(UnauthorizedComplaintActionException ex, RedirectAttributes redirectAttributes) {
		redirectAttributes.addFlashAttribute("errorMessage", ex.getMessage());
		return "redirect:/complaints/dashboard";
	}
}