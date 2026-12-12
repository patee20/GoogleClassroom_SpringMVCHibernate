package com.spring.service;

import java.io.File;

import org.springframework.web.multipart.MultipartFile;

import com.spring.dto.UserDTO;

public interface UserService {

    Integer registerUser(UserDTO dto);

    UserDTO login(String email, String password);

    UserDTO getById(Integer id);

    UserDTO getByEmail(String email);

    boolean isEmailExist(String email);
    
    UserDTO updateProfile(Integer userId, String name, MultipartFile profilePhoto);
    
    UserDTO removeProfileImage(Integer userId);

    void changePassword(Integer userId, String currentPassword, String newPassword);

    UserDTO updateEmail(Integer userId, String newEmail);
    
    File getProfileImageFile(String fileName);
}