package com.spring.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import com.spring.dto.CourseDTO;
import com.spring.dto.UserDTO;
import com.spring.enums.Role;
import com.spring.service.AnnouncementService;
import com.spring.service.AssignmentService;
import com.spring.service.CourseService;
import com.spring.service.MaterialService;
import com.spring.service.StreamService;
import com.spring.service.SubmissionService;
import com.spring.service.TodoService;
import com.spring.service.TopicService;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Controller
@RequestMapping("/course")
public class CourseController {

    private final CourseService courseService;
    private final AnnouncementService announcementService;
    private final TopicService topicService;
    private final MaterialService materialService;
    private final AssignmentService assignmentService;
    private final SubmissionService submissionService;
    private final StreamService streamService;
    private final TodoService todoService;

    @GetMapping("/list")
    public String showDashboard(HttpSession session, Model model) {
        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }

        List<CourseDTO> teachingCourses = courseService.getTeachingCourses(loginUser.getId());
        List<CourseDTO> enrolledCourses = courseService.getEnrolledCourses(loginUser.getId());
        List<CourseDTO> pendingInvites = courseService.getPendingTeacherInvites(loginUser.getId());

        model.addAttribute("teachingCourses", teachingCourses);
        model.addAttribute("enrolledCourses", enrolledCourses);
        model.addAttribute("pendingInvites", pendingInvites);
        model.addAttribute("courseObj", new CourseDTO());
        List<CourseDTO> pendingStudentInvites = courseService.getPendingStudentInvites(loginUser.getId());
        model.addAttribute("pendingStudentInvites", pendingStudentInvites);
        model.addAttribute("recentlyDueList", todoService.getRecentlyDueForDashboard(loginUser.getId()));
        return "dashboard";
    }

    @PostMapping("/create")
    public String createCourse(
            @ModelAttribute("courseObj") CourseDTO courseObj,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        try {
            courseService.createCourse(courseObj, loginUser.getId());
            loginUser.setRole(Role.TEACHER);
            session.setAttribute("loginUser", loginUser);
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/course/list";
    }

    @PostMapping("/update")
    public String updateCourse(
            @RequestParam("courseId") Integer courseId,
            @RequestParam("name") String name,
            @RequestParam(value = "section", required = false) String section,
            @RequestParam(value = "level", required = false) String level,
            @RequestParam(value = "subject", required = false) String subject,
            @RequestParam(value = "room", required = false) String room,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        java.util.List<String> parts = new java.util.ArrayList<>();
        if (level != null && !level.trim().isEmpty()) {
            parts.add("Level: " + level.trim());
        }
        if (subject != null && !subject.trim().isEmpty()) {
            parts.add("Subject: " + subject.trim());
        }
        if (room != null && !room.trim().isEmpty()) {
            parts.add("Room: " + room.trim());
        }
        String description = String.join(" | ", parts);

        try {
            courseService.updateCourse(courseId, name, section, description);
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/course/list";
    }
    
    @PostMapping("/delete")
    public String deleteCourse(
            @RequestParam("courseId") Integer courseId,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        courseService.deleteCourse(courseId, loginUser.getId());
        return "redirect:/course/list";
    }

    @PostMapping("/detail")
    public String openCourseDetail(
            @RequestParam("courseId") Integer courseId,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        session.setAttribute("currentCourseId", courseId);
        return "redirect:/course/stream";
    }

    private CourseDTO loadCourseContext(HttpSession session, Model model) {
        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return null;
        }
        Integer courseId = (Integer) session.getAttribute("currentCourseId");
        if (courseId == null) {
            return null;
        }
        CourseDTO course = courseService.getCourseById(courseId);
        if (course == null) {
            return null;
        }
        boolean isPrimaryTeacher = course.getTeacherId().equals(loginUser.getId());
        boolean isTeacher = courseService.isTeacher(course.getId(), loginUser.getId());

        model.addAttribute("teachingCourses", courseService.getTeachingCourses(loginUser.getId()));
        model.addAttribute("enrolledCourses", courseService.getEnrolledCourses(loginUser.getId()));
        model.addAttribute("course", course);
        model.addAttribute("isTeacher", isTeacher);
        model.addAttribute("isPrimaryTeacher", isPrimaryTeacher);
        return course;
    }

    @GetMapping("/stream")
    public String showCourseStream(HttpSession session, Model model) {
        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        CourseDTO course = loadCourseContext(session, model);
        if (course == null) {
            return "redirect:/course/list";
        }
        boolean isTeacher = Boolean.TRUE.equals(model.getAttribute("isTeacher"));

        model.addAttribute("announcements", announcementService.getAnnouncementsByCourseId(course.getId()));
        model.addAttribute("streamItems", streamService.getStreamItemsByCourseId(course.getId()));
        model.addAttribute("upcomingList", todoService.getUpcomingByCourse(course.getId(), loginUser.getId(), isTeacher));
        return "course_stream";
    }
    
    @GetMapping("/classwork")
    public String showCourseClasswork(
            @RequestParam(value = "topicId", required = false) Integer topicId,
            HttpSession session,
            Model model) {
        if (session.getAttribute("loginUser") == null) return "redirect:/login";
        CourseDTO course = loadCourseContext(session, model);
        if (course == null) return "redirect:/course/list";

        model.addAttribute("topics", topicService.getTopicsByCourseId(course.getId()));
        model.addAttribute("materials", materialService.getMaterialsByCourseId(course.getId()));
        model.addAttribute("assignments", assignmentService.getAssignmentsByCourseId(course.getId()));
        model.addAttribute("selectedTopicId", topicId);
        return "course_classwork";
    }

    @GetMapping("/people")
    public String showCoursePeople(HttpSession session, Model model) {
        if (session.getAttribute("loginUser") == null) return "redirect:/login";
        CourseDTO course = loadCourseContext(session, model);
        if (course == null) return "redirect:/course/list";

        model.addAttribute("coTeachers", courseService.getActiveCoTeachers(course.getId()));
        model.addAttribute("invitedTeachers", courseService.getInvitedCoTeachers(course.getId()));
        model.addAttribute("students", courseService.getActiveStudents(course.getId()));
        model.addAttribute("invitedStudents", courseService.getInvitedStudents(course.getId()));
        return "course_people";
    }

    @GetMapping("/marks")
    public String showCourseMarks(HttpSession session, Model model) {
        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) return "redirect:/login";
        CourseDTO course = loadCourseContext(session, model);
        if (course == null) return "redirect:/course/list";

        if (!courseService.isTeacher(course.getId(), loginUser.getId())) {
            return "redirect:/course/stream";
        }

        model.addAttribute("students", courseService.getActiveStudents(course.getId()));
        model.addAttribute("assignments", assignmentService.getAssignmentsByCourseId(course.getId()));
        model.addAttribute("submissionMap", submissionService.getSubmissionMapByCourseId(course.getId()));
        return "course_marks";
    }
    
    @GetMapping("/archived")
    public String showArchivedCourses(HttpSession session, Model model) {
        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }

        List<CourseDTO> archivedCourses = courseService.getArchivedCourses(loginUser.getId());
        Map<Integer, Boolean> teacherArchivedMap = new HashMap<>();
        for (int i = 0; i < archivedCourses.size(); i++) {
            CourseDTO c = archivedCourses.get(i);
            teacherArchivedMap.put(c.getId(), courseService.isTeacher(c.getId(), loginUser.getId()));
        }

        model.addAttribute("teachingCourses", courseService.getTeachingCourses(loginUser.getId()));
        model.addAttribute("enrolledCourses", courseService.getEnrolledCourses(loginUser.getId()));
        model.addAttribute("archivedCourses", archivedCourses);
        model.addAttribute("teacherArchivedMap", teacherArchivedMap);
        return "course_archived";
    }

    @PostMapping("/archive")
    public String archiveCourse(
            @RequestParam("courseId") Integer courseId,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        courseService.archiveCourse(courseId, loginUser.getId());
        return "redirect:/course/list";
    }

    @PostMapping("/restore")
    public String restoreCourse(
            @RequestParam("courseId") Integer courseId,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        courseService.restoreCourse(courseId, loginUser.getId());
        return "redirect:/course/archived";
    }
}