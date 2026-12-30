package com.gated.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.gated.dto.LoginRequestDTO;
import com.gated.dto.RegisterRequestDTO;
import com.gated.dto.ResidentResponseDTO;
import com.gated.service.AuthService;

import jakarta.servlet.http.HttpSession;


@Controller
public class AuthController {
	
	@Autowired
	private  AuthService authService;
	
	
	@GetMapping("/register")
    public String showRegisterPage(Model model) {
        model.addAttribute("registerRequestDTO", new RegisterRequestDTO());
        return "register";
    }
	
	@PostMapping("/register")
	public String registerUser(
			@ModelAttribute("registerRequestDTO") RegisterRequestDTO registerRequestDTO,
			RedirectAttributes redirectAttributes) {
		try {
			authService.register(registerRequestDTO);
			redirectAttributes.addFlashAttribute("successMessage", "Registration successful. Please log in.");
			return "redirect:/login";
		} catch (IllegalArgumentException ex) {
			redirectAttributes.addFlashAttribute("errorMessage", ex.getMessage());
			return "redirect:/register";
		}
	}
	
	
	
	@GetMapping("/login")
	public String showLoginPage(Model model) {
		if (!model.containsAttribute("loginRequestDTO")) {
			model.addAttribute("loginRequestDTO", new LoginRequestDTO());
		}
		return "login";
	}
	
	@PostMapping("/login")
	public String loginUser(
			@ModelAttribute("loginRequestDTO") LoginRequestDTO loginRequestDTO,
			HttpSession session,
			RedirectAttributes redirectAttributes) {
		try {
			ResidentResponseDTO user = authService.login(loginRequestDTO);
			session.setAttribute("loggedInUser", user);

			if ("PRESIDENT".equalsIgnoreCase(user.getRole())) {
				return "redirect:/complaints/dashboard";
			}
			return "redirect:/complaints/dashboard";
		} catch (IllegalArgumentException ex) {
			redirectAttributes.addFlashAttribute("errorMessage", ex.getMessage());
			return "redirect:/login";
		}
	}
	
	@GetMapping("/logout")
	public String logout(HttpSession session) {
		session.invalidate();
		return "redirect:/login";
	}
	 
	 
}
