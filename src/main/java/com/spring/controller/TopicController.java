package com.spring.controller;

import javax.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import com.spring.service.TopicService;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Controller
@RequestMapping("/classwork/topic")
public class TopicController {

    private final TopicService topicService;

    @PostMapping("/create")
    public String createTopic(
            @RequestParam("courseId") Integer courseId,
            @RequestParam("name") String name,
            HttpSession session) {

        if (session.getAttribute("loginUser") == null) {
            return "redirect:/login";
        }
        if (name != null && !name.trim().isEmpty()) {
            topicService.createTopic(courseId, name);
        }
        session.setAttribute("currentCourseId", courseId);
        return "redirect:/course/classwork";
    }

    @PostMapping("/rename")
    public String renameTopic(
            @RequestParam("topicId") Integer topicId,
            @RequestParam("courseId") Integer courseId,
            @RequestParam("name") String name,
            HttpSession session) {

        if (session.getAttribute("loginUser") == null) {
            return "redirect:/login";
        }
        topicService.renameTopic(topicId, name);
        session.setAttribute("currentCourseId", courseId);
        return "redirect:/course/classwork";
    }

    @PostMapping("/delete")
    public String deleteTopic(
            @RequestParam("topicId") Integer topicId,
            @RequestParam("courseId") Integer courseId,
            HttpSession session) {

        if (session.getAttribute("loginUser") == null) {
            return "redirect:/login";
        }
        topicService.deleteTopic(topicId);
        session.setAttribute("currentCourseId", courseId);
        return "redirect:/course/classwork";
    }
}