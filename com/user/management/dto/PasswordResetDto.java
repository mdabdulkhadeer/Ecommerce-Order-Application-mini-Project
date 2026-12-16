package com.user.management.dto;

/** Request body used by the password-reset REST endpoint. */
public class PasswordResetDto {
    private String userId;
    private String email;
    private String newPassword;

    public String getUserId() { return userId; }
    public void setUserId(String userId) { this.userId = userId; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getNewPassword() { return newPassword; }
    public void setNewPassword(String newPassword) { this.newPassword = newPassword; }
}
