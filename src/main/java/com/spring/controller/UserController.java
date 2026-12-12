package com.spring.controller;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import javax.servlet.http.HttpSession;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import com.spring.dto.UserDTO;
import com.spring.service.CourseService;
import com.spring.service.UserService;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Controller
@RequestMapping("/settings")
public class UserController {

    private final UserService userService;
    private final CourseService courseService;

    @GetMapping
    public String showSettingsPage(HttpSession session, Model model) {
        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }

        model.addAttribute("teachingCourses", courseService.getTeachingCourses(loginUser.getId()));
        model.addAttribute("enrolledCourses", courseService.getEnrolledCourses(loginUser.getId()));
        return "settings";
    }

    @PostMapping("/profile")
    public String updateProfile(
            @RequestParam("name") String name,
            @RequestParam(value = "profilePhoto", required = false) MultipartFile profilePhoto,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        try {
            UserDTO updatedUser = userService.updateProfile(loginUser.getId(), name, profilePhoto);
            session.setAttribute("loginUser", updatedUser);
            redirectAttributes.addFlashAttribute("profileSuccess", "Profile updated successfully!");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("profileError", e.getMessage());
        }
        return "redirect:/settings";
    }

    @PostMapping("/profile/remove-photo")
    public String removeProfilePhoto(HttpSession session, RedirectAttributes redirectAttributes) {
        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        try {
            UserDTO updatedUser = userService.removeProfileImage(loginUser.getId());
            session.setAttribute("loginUser", updatedUser);
            redirectAttributes.addFlashAttribute("profileSuccess", "Profile photo removed.");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("profileError", e.getMessage());
        }
        return "redirect:/settings";
    }
    
    @PostMapping("/email")
    public String updateEmail(
            @RequestParam("email") String email,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        try {
            UserDTO updatedUser = userService.updateEmail(loginUser.getId(), email);
            session.setAttribute("loginUser", updatedUser);
            redirectAttributes.addFlashAttribute("profileSuccess", "Email updated successfully!");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("profileError", e.getMessage());
        }
        return "redirect:/settings";
    }

    @PostMapping("/password")
    public String changePassword(
            @RequestParam("currentPassword") String currentPassword,
            @RequestParam("newPassword") String newPassword,
            @RequestParam("confirmPassword") String confirmPassword,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        if (!newPassword.equals(confirmPassword)) {
            redirectAttributes.addFlashAttribute("passwordError", "New password and confirm password do not match!");
            return "redirect:/settings";
        }
        try {
            userService.changePassword(loginUser.getId(), currentPassword, newPassword);
            redirectAttributes.addFlashAttribute("passwordSuccess", "Password changed successfully!");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("passwordError", e.getMessage());
        }
        return "redirect:/settings";
    }

    @GetMapping("/profile-image")
    @ResponseBody
    public ResponseEntity<byte[]> viewProfileImage(@RequestParam("name") String fileName) {
        File file = userService.getProfileImageFile(fileName);
        if (file == null) {
            return ResponseEntity.notFound().build();
        }
        try {
            String contentType = Files.probeContentType(file.toPath());
            if (contentType == null) {
                contentType = MediaType.IMAGE_JPEG_VALUE;
            }
            byte[] imageBytes = Files.readAllBytes(file.toPath());
            return ResponseEntity.ok()
                    .contentType(MediaType.parseMediaType(contentType))
                    .body(imageBytes);
        } catch (IOException e) {
            return ResponseEntity.internalServerError().build();
        }
    }
}