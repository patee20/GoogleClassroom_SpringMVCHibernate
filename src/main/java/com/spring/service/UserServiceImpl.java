package com.spring.service;

import java.io.File;
import java.io.IOException;
import java.util.UUID;

import org.mindrot.jbcrypt.BCrypt;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import com.spring.dto.UserDTO;
import com.spring.entity.UserEntity;
import com.spring.enums.Role;
import com.spring.mapper.UserMapper;
import com.spring.repository.UserRepository;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
public class UserServiceImpl implements UserService {

    private final UserRepository userRepo;
    private static final String PROFILE_UPLOAD_DIR =
            System.getProperty("user.home") + File.separator + "classroom_uploads" + File.separator + "profiles";

    @Transactional
    @Override
    public Integer registerUser(UserDTO dto) {
        if (isEmailExist(dto.getEmail())) {
            throw new RuntimeException("Email already exists!");
        }
        if (dto.getRole() == null) {
            dto.setRole(Role.STUDENT);
        }
        String hashedPassword = BCrypt.hashpw(dto.getPassword(), BCrypt.gensalt(10));
        dto.setPassword(hashedPassword);
        
        UserEntity entity = UserMapper.toUserEntity(dto);
        return userRepo.saveUser(entity);
    }

    @Transactional(readOnly = true)
    @Override
    public UserDTO login(String email, String password) {
        UserEntity entity = userRepo.getByEmail(email);
        
        if (entity == null || entity.getPassword() == null) {
            return null;
        }
        boolean matched;
        if (entity.getPassword().startsWith("$2")) {
            matched = BCrypt.checkpw(password, entity.getPassword());
        } else {
            matched = entity.getPassword().equals(password);
        }
        if (!matched) {
            return null;
        }
        return UserMapper.toUserDTO(entity);
    }

    @Transactional(readOnly = true)
    @Override
    public UserDTO getById(Integer id) {
        return UserMapper.toUserDTO(userRepo.getById(id));
    }

    @Transactional(readOnly = true)
    @Override
    public UserDTO getByEmail(String email) {
        return UserMapper.toUserDTO(userRepo.getByEmail(email));
    }

    @Transactional(readOnly = true)
    @Override
    public boolean isEmailExist(String email) {
        return userRepo.getByEmail(email) != null;
    }
    
    @Transactional
    @Override
    public UserDTO updateProfile(Integer userId, String name, MultipartFile profilePhoto) {
        UserEntity entity = userRepo.getById(userId);
        if (entity == null) {
            throw new RuntimeException("User not found!");
        }
        if (name == null || name.trim().length() < 2 || name.trim().length() > 50) {
            throw new RuntimeException("Name must be between 2 and 50 characters!");
        }
        entity.setName(name.trim());

        if (profilePhoto != null && !profilePhoto.isEmpty()) {
            String contentType = profilePhoto.getContentType();
            if (contentType == null || !contentType.startsWith("image/")) {
                throw new RuntimeException("Please upload a valid image file (JPG, PNG, etc.)!");
            }
            File dir = new File(PROFILE_UPLOAD_DIR);
            if (!dir.exists()) {
                dir.mkdirs();
            }
            if (entity.getProfileImage() != null && !entity.getProfileImage().isEmpty()) {
                File oldFile = new File(dir, entity.getProfileImage());
                if (oldFile.exists()) {
                    oldFile.delete();
                }
            }

            String originalName = profilePhoto.getOriginalFilename();
            String safeName = (originalName != null) ? originalName.replaceAll("[^a-zA-Z0-9._-]", "_") : "avatar.png";
            String storedName = UUID.randomUUID().toString() + "_" + safeName;
            File dest = new File(dir, storedName);

            try {
                profilePhoto.transferTo(dest);
            } catch (IOException e) {
                throw new RuntimeException("Failed to upload profile photo!", e);
            }
            entity.setProfileImage(storedName);
        }
        return UserMapper.toUserDTO(entity);
    }

    @Transactional
    @Override
    public UserDTO removeProfileImage(Integer userId) {
        UserEntity entity = userRepo.getById(userId);
        if (entity == null) {
            throw new RuntimeException("User not found!");
        }
        if (entity.getProfileImage() != null && !entity.getProfileImage().isEmpty()) {
            File oldFile = new File(PROFILE_UPLOAD_DIR, entity.getProfileImage());
            if (oldFile.exists()) {
                oldFile.delete();
            }
            entity.setProfileImage(null);
        }
        return UserMapper.toUserDTO(entity);
    }

    @Transactional
    @Override
    public void changePassword(Integer userId, String currentPassword, String newPassword) {
        UserEntity entity = userRepo.getById(userId);
        if (entity == null) {
            throw new RuntimeException("User not found!");
        }
        boolean matched;
        if (entity.getPassword().startsWith("$2")) {
            matched = BCrypt.checkpw(currentPassword, entity.getPassword());
        } else {
            matched = entity.getPassword().equals(currentPassword);
        }
        if (!matched) {
            throw new RuntimeException("Current password is incorrect!");
        }
        if (newPassword == null || newPassword.length() < 6) {
            throw new RuntimeException("New password must be at least 6 characters!");
        }
        entity.setPassword(BCrypt.hashpw(newPassword, BCrypt.gensalt(10)));
    }
    
    @Transactional
    @Override
    public UserDTO updateEmail(Integer userId, String newEmail) {
        UserEntity entity = userRepo.getById(userId);
        if (entity == null) {
            throw new RuntimeException("User not found!");
        }
        if (newEmail == null || newEmail.trim().isEmpty()) {
            throw new RuntimeException("Email is required!");
        }
        String trimmedEmail = newEmail.trim();
        if (!trimmedEmail.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$")) {
            throw new RuntimeException("Please enter a valid email address!");
        }
        if (entity.getEmail().equalsIgnoreCase(trimmedEmail)) {
            return UserMapper.toUserDTO(entity);
        }
        UserEntity existing = userRepo.getByEmail(trimmedEmail);
        if (existing != null && !existing.getId().equals(userId)) {
            throw new RuntimeException("Email already exists!");
        }
        entity.setEmail(trimmedEmail);
        return UserMapper.toUserDTO(entity);
    }

    @Override
    public File getProfileImageFile(String fileName) {
        if (fileName == null || fileName.trim().isEmpty()) {
            return null;
        }
        String safeFileName = new File(fileName).getName();
        File file = new File(PROFILE_UPLOAD_DIR, safeFileName);
        return file.exists() ? file : null;
    }
}