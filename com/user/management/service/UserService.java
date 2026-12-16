package com.user.management.service;

import java.util.UUID;
import java.nio.charset.StandardCharsets;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

import com.user.management.dao.UserDao;
import com.user.management.dto.UserDto;
import com.user.management.entity.UserEntity;

@Service
public class UserService {
    private static final Logger logger = LogManager.getLogger(UserService.class);
    private final UserDao userDao;
    private final BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

    public UserService(UserDao userDao) {
        this.userDao = userDao;
    }

    @Transactional
    public String registerUser(UserDto userDto) {
        validateRegistration(userDto);
        String email = userDto.getEmail().trim().toLowerCase();

        if (userDao.findByEmail(email) != null) {
            throw new IllegalArgumentException("Email is already registered");
        }

        UserEntity user = new UserEntity();
        String userId = "USR" + UUID.randomUUID().toString().replace("-", "").substring(0, 12).toUpperCase();
        user.setUserId(userId);
        user.setFirstName(userDto.getFirstName().trim());
        user.setLastName(userDto.getLastName().trim());
        user.setEmail(email);
        user.setMobileNumber(userDto.getMobileNumber().trim());
        user.setPassword(passwordEncoder.encode(userDto.getPassword()));

        userDao.saveUser(user);
        logger.info("User registration completed for userId={}", userId);
        return userId;
    }

    @Transactional
    public void resetPassword(String userId, String email, String newPassword) {
        if (isBlank(userId) || isBlank(email) || isBlank(newPassword)) {
            throw new IllegalArgumentException("User ID, email and new password are required");
        }
        if (newPassword.length() < 8) {
            throw new IllegalArgumentException("New password must contain at least 8 characters");
        }
        if (newPassword.getBytes(StandardCharsets.UTF_8).length > 72) {
            throw new IllegalArgumentException("New password is too long (maximum 72 UTF-8 bytes)");
        }

        UserEntity user = userDao.findByUserId(userId.trim());
        if (user == null) {
            throw new IllegalArgumentException("Invalid User ID");
        }
        if (!user.getEmail().equalsIgnoreCase(email.trim())) {
            throw new IllegalArgumentException("Email does not match");
        }

        user.setPassword(passwordEncoder.encode(newPassword));
        userDao.updateUser(user);
        logger.info("Password reset completed for userId={}", user.getUserId());
    }

    private void validateRegistration(UserDto dto) {
        if (dto == null || isBlank(dto.getFirstName()) || isBlank(dto.getLastName())
                || isBlank(dto.getEmail()) || isBlank(dto.getMobileNumber()) || isBlank(dto.getPassword())) {
            throw new IllegalArgumentException("All registration fields are required");
        }
        if (!dto.getEmail().trim().matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
            throw new IllegalArgumentException("Please enter a valid email address");
        }
        if (dto.getFirstName().trim().length() > 50 || dto.getLastName().trim().length() > 50
                || dto.getEmail().trim().length() > 100) {
            throw new IllegalArgumentException("Name or email exceeds the allowed length");
        }
        if (!dto.getMobileNumber().trim().matches("^[0-9]{10,15}$")) {
            throw new IllegalArgumentException("Mobile number must contain 10 to 15 digits");
        }
        if (dto.getPassword().length() < 8) {
            throw new IllegalArgumentException("Password must contain at least 8 characters");
        }
        if (dto.getPassword().getBytes(StandardCharsets.UTF_8).length > 72) {
            throw new IllegalArgumentException("Password is too long (maximum 72 UTF-8 bytes)");
        }
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }
}
