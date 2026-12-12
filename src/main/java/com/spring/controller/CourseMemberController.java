package com.spring.controller;

import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.spring.dto.UserDTO;
import com.spring.enums.Role;
import com.spring.service.CourseService;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Controller
@RequestMapping("/course")
public class CourseMemberController {
	
	private final CourseService courseService;
	
    @PostMapping("/join")
    public String joinCourse(
            @RequestParam("classCode") String classCode,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        try {
            courseService.joinCourseByCode(classCode, loginUser.getId());
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/course/list";
    }
    
    @PostMapping("/leave")
    public String leaveCourse(
            @RequestParam("courseId") Integer courseId,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }

        courseService.leaveCourse(courseId, loginUser.getId());
        return "redirect:/course/list";
    }
    
    @PostMapping("/invite-teacher")
    public String inviteCoTeacher(
            @RequestParam("courseId") Integer courseId,
            @RequestParam("email") String email,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        try {
            courseService.inviteCoTeacher(courseId, email, loginUser.getId());
            redirectAttributes.addFlashAttribute("success", "Invitation sent to " + email.trim());
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        session.setAttribute("currentCourseId", courseId);
        return "redirect:/course/people";
    }
    
    @PostMapping("/accept-invite")
    public String acceptTeacherInvite(
            @RequestParam("courseId") Integer courseId,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }

        courseService.acceptTeacherInvite(courseId, loginUser.getId());
        loginUser.setRole(Role.TEACHER);
        session.setAttribute("loginUser", loginUser);
        return "redirect:/course/list";
    }
    
    @PostMapping("/decline-invite")
    public String declineTeacherInvite(
            @RequestParam("courseId") Integer courseId,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }

        courseService.declineTeacherInvite(courseId, loginUser.getId());
        return "redirect:/course/list";
    }
    
    @PostMapping("/remove-teacher")
    public String removeCoTeacher(
            @RequestParam("courseId") Integer courseId,
            @RequestParam("userId") Integer targetUserId,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        courseService.removeCoTeacher(courseId, targetUserId, loginUser.getId());
        if (targetUserId.equals(loginUser.getId())) {
            return "redirect:/course/list";
        }

        session.setAttribute("currentCourseId", courseId);
        return "redirect:/course/people";
    }
    
    @PostMapping("/remove-student")
    public String removeStudent(
            @RequestParam("courseId") Integer courseId,
            @RequestParam("userId") Integer targetUserId,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        try {
            courseService.removeStudent(courseId, targetUserId, loginUser.getId());
            redirectAttributes.addFlashAttribute("success", "Student removed from the class.");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }

        session.setAttribute("currentCourseId", courseId);
        return "redirect:/course/people";
    }
    
    @PostMapping("/invite-student")
    public String inviteStudent(
            @RequestParam("courseId") Integer courseId,
            @RequestParam("email") String email,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        try {
            courseService.inviteStudent(courseId, email, loginUser.getId());
            redirectAttributes.addFlashAttribute("success", "Invitation sent to student: " + email.trim());
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        session.setAttribute("currentCourseId", courseId);
        return "redirect:/course/people";
    }

    @PostMapping("/accept-student-invite")
    public String acceptStudentInvite(
            @RequestParam("courseId") Integer courseId,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }

        courseService.acceptStudentInvite(courseId, loginUser.getId());
        return "redirect:/course/list";
    }

    @PostMapping("/decline-student-invite")
    public String declineStudentInvite(
            @RequestParam("courseId") Integer courseId,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        courseService.declineStudentInvite(courseId, loginUser.getId());
        return "redirect:/course/list";
    }
}
