package com.user.management.controller;

import java.util.LinkedHashMap;
import java.util.Map;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.user.management.dto.PasswordResetDto;
import com.user.management.dto.UserDto;
import com.user.management.service.UserService;

@RestController
@RequestMapping("/api")
public class UserRestController {
	private static final Logger logger = LogManager.getLogger(UserRestController.class);
	private final UserService userService;

	public UserRestController(UserService userService) {
		this.userService = userService;
	}

	@GetMapping("/health")
	public Map<String, String> health() {
		return Map.of("status", "UP", "application", "User Management Application");
	}

	@PostMapping("/users/register")
	public ResponseEntity<Map<String, Object>> register(@RequestBody UserDto userDto) {
		try {
			String userId = userService.registerUser(userDto);
			Map<String, Object> response = new LinkedHashMap<>();
			response.put("success", true);
			response.put("message", "User registered successfully");
			response.put("userId", userId);
			return ResponseEntity.status(HttpStatus.CREATED).body(response);
		} catch (IllegalArgumentException ex) {
			logger.warn("REST registration rejected: {}", ex.getMessage());
			return ResponseEntity.badRequest().body(error(ex.getMessage()));
		}
	}

	@PostMapping("/users/reset-password")
	public ResponseEntity<Map<String, Object>> resetPassword(@RequestBody PasswordResetDto request) {
		try {
			userService.resetPassword(request.getUserId(), request.getEmail(), request.getNewPassword());
			Map<String, Object> response = new LinkedHashMap<>();
			response.put("success", true);
			response.put("message", "Password reset successfully");
			return ResponseEntity.ok(response);
		} catch (IllegalArgumentException ex) {
			logger.warn("REST password reset rejected: {}", ex.getMessage());
			return ResponseEntity.badRequest().body(error(ex.getMessage()));
		}
	}

	private Map<String, Object> error(String message) {
		Map<String, Object> response = new LinkedHashMap<>();
		response.put("success", false);
		response.put("message", message);
		return response;
	}
}
