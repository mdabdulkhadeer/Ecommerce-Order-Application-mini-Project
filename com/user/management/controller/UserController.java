package com.user.management.controller;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ModelAttribute;

import com.user.management.dto.UserDto;
import com.user.management.service.UserService;

@Controller
@RequestMapping("/user")
public class UserController 
{

	private static final Logger logger = LogManager.getLogger(UserController.class);

	@Autowired
	private UserService userService;

	// Display Registration Page
	@GetMapping("/register")
	public String showRegistrationPage() {

		logger.info("Opening user registration page");

		return "register";
	}

	// Process Registration Form
	@PostMapping("/register")
	public String registerUser(@ModelAttribute UserDto userDto, Model model) {

		logger.info("Registration request received");

		try {

			// Call Service layer
			String userId = userService.registerUser(userDto);

			// Send generated User ID to success page
			model.addAttribute("userId", userId);

			logger.info("Registration successful");

			return "registration-success";

		} catch (IllegalArgumentException e) {

			logger.warn("Registration failed: {}", e.getMessage());

			model.addAttribute("errorMessage", e.getMessage());

			return "register";
		}
	}

	// Display Password Reset Page
	@GetMapping("/reset-password")
	public String showPasswordResetPage() {

		logger.info("Opening password reset page");

		return "reset-password";
	}

	// Process Password Reset Form
	@PostMapping("/reset-password")
	public String resetPassword(@RequestParam String userId, @RequestParam String email,
			@RequestParam String newPassword, Model model) {

		logger.info("Password reset request received");

		try {

			// Call Service layer
			userService.resetPassword(userId, email, newPassword);

			model.addAttribute("message", "Your password has been reset successfully");

			logger.info("Password reset successful");

			return "password-reset-success";

		} catch (IllegalArgumentException e) {

			logger.warn("Password reset failed: {}", e.getMessage());

			model.addAttribute("errorMessage", e.getMessage());

			return "reset-password";
		}
	}

}