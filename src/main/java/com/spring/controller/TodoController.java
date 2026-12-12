package com.spring.controller;

import java.util.List;
import java.util.Map;
import javax.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.spring.dto.ToReviewItemDTO;
import com.spring.dto.TodoItemDTO;
import com.spring.dto.UserDTO;
import com.spring.service.CourseService;
import com.spring.service.TodoService;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Controller
public class TodoController {

    private final TodoService todoService;
    private final CourseService courseService;

    @GetMapping("/todo")
    public String showTodoPage(
            @RequestParam(value = "courseId", required = false) Integer courseId,
            HttpSession session,
            Model model) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }

        Map<String, List<TodoItemDTO>> todoMap = todoService.getStudentTodoLists(loginUser.getId(), courseId);

        model.addAttribute("teachingCourses", courseService.getTeachingCourses(loginUser.getId()));
        model.addAttribute("enrolledCourses", courseService.getEnrolledCourses(loginUser.getId()));
        model.addAttribute("assignedList", todoMap.get("assigned"));
        model.addAttribute("missingList", todoMap.get("missing"));
        model.addAttribute("doneList", todoMap.get("done"));
        model.addAttribute("selectedCourseId", courseId);

        return "todo";
    }
    @GetMapping("/to-review")
    public String showToReviewPage(
            @RequestParam(value = "courseId", required = false) Integer courseId,
            HttpSession session,
            Model model) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }

        Map<String, List<ToReviewItemDTO>> reviewMap = todoService.getTeacherReviewLists(loginUser.getId(), courseId);

        model.addAttribute("teachingCourses", courseService.getTeachingCourses(loginUser.getId()));
        model.addAttribute("enrolledCourses", courseService.getEnrolledCourses(loginUser.getId()));
        model.addAttribute("toReviewList", reviewMap.get("toReview"));
        model.addAttribute("reviewedList", reviewMap.get("reviewed"));
        model.addAttribute("selectedCourseId", courseId);

        return "to_review";
    }
    @PostMapping("/to-review/toggle")
    public String toggleReviewed(
            @RequestParam("assignmentId") Integer assignmentId,
            @RequestParam(value = "courseId", required = false) Integer courseId,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        todoService.toggleReviewed(assignmentId, loginUser.getId());

        if (courseId != null) {
            return "redirect:/to-review?courseId=" + courseId;
        }
        return "redirect:/to-review";
    }
}