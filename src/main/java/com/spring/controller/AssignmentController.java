package com.spring.controller;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import com.spring.dto.AssignmentDTO;
import com.spring.dto.AssignmentFileDTO;
import com.spring.dto.CourseDTO;
import com.spring.dto.SubmissionDTO;
import com.spring.dto.UserDTO;
import com.spring.service.AssignmentService;
import com.spring.service.CourseService;
import com.spring.service.SubmissionService;
import com.spring.service.TopicService;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Controller
@RequestMapping("/classwork/assignment")
public class AssignmentController {

    private final AssignmentService assignmentService;
    private final TopicService topicService;
    private final CourseService courseService;
    private final SubmissionService submissionService;

    @GetMapping("/new")
    public String showCreateAssignmentPage(
            @RequestParam(value = "type", required = false, defaultValue = "ASSIGNMENT") String type,
            HttpSession session, Model model) {
        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        Integer courseId = (Integer) session.getAttribute("currentCourseId");
        if (courseId == null) {
            return "redirect:/course/list";
        }
        CourseDTO course = courseService.getCourseById(courseId);
        if (course == null) {
            return "redirect:/course/list";
        }
        if (!courseService.isTeacher(courseId, loginUser.getId())) {
            return "redirect:/course/classwork";
        }

        String itemType = "QUESTION".equalsIgnoreCase(type) ? "QUESTION" : "ASSIGNMENT";
        model.addAttribute("itemType", itemType);
        model.addAttribute("course", course);
        model.addAttribute("topics", topicService.getTopicsByCourseId(courseId));
        model.addAttribute("teachingCourses", courseService.getTeachingCourses(loginUser.getId()));
        model.addAttribute("enrolledCourses", courseService.getEnrolledCourses(loginUser.getId()));
        return "assignment_create";
    }

    @PostMapping("/create")
    public String createAssignment(
            @RequestParam("courseId") Integer courseId,
            @RequestParam(value = "topicId", required = false) Integer topicId,
            @RequestParam(value = "newTopicName", required = false) String newTopicName,
            @RequestParam("title") String title,
            @RequestParam(value = "description", required = false) String description,
            @RequestParam(value = "dueDate", required = false) String dueDate,
            @RequestParam(value = "maxPoints", required = false) Integer maxPoints,
            @RequestParam(value = "files", required = false) MultipartFile[] files,
            @RequestParam(value = "linkUrls", required = false) List<String> linkUrls,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        if (!courseService.isTeacher(courseId, loginUser.getId())) {
            return "redirect:/course/classwork";
        }

        if (title != null && !title.trim().isEmpty()) {
            assignmentService.createAssignment(
                courseId, loginUser.getId(), topicId, newTopicName,
                title, description, dueDate, maxPoints, files, linkUrls
            );
        }
        session.setAttribute("currentCourseId", courseId);
        return "redirect:/course/classwork";
    }

    @PostMapping("/edit")
    public String openEditAssignmentPage(
            @RequestParam("assignmentId") Integer assignmentId,
            HttpSession session) {

        if (session.getAttribute("loginUser") == null) {
            return "redirect:/login";
        }
        session.setAttribute("editAssignmentId", assignmentId);
        return "redirect:/classwork/assignment/edit";
    }

    @GetMapping("/edit")
    public String showEditAssignmentPage(HttpSession session, Model model) {
        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        Integer assignmentId = (Integer) session.getAttribute("editAssignmentId");
        if (assignmentId == null) {
            return "redirect:/course/classwork";
        }
        AssignmentDTO assignment = assignmentService.getAssignmentById(assignmentId);
        if (assignment == null) {
            return "redirect:/course/classwork";
        }
        CourseDTO course = courseService.getCourseById(assignment.getCourseId());
        if (course == null) {
            return "redirect:/course/list";
        }
        if (!courseService.isTeacher(course.getId(), loginUser.getId())) {
            return "redirect:/course/classwork";
        }

        model.addAttribute("course", course);
        model.addAttribute("topics", topicService.getTopicsByCourseId(course.getId()));
        model.addAttribute("assignment", assignment);
        model.addAttribute("teachingCourses", courseService.getTeachingCourses(loginUser.getId()));
        model.addAttribute("enrolledCourses", courseService.getEnrolledCourses(loginUser.getId()));
        return "assignment_edit";
    }

    @PostMapping("/detail")
    public String openAssignmentDetail(
            @RequestParam("assignmentId") Integer assignmentId,
            HttpSession session) {

        if (session.getAttribute("loginUser") == null) {
            return "redirect:/login";
        }
        session.setAttribute("currentAssignmentId", assignmentId);
        return "redirect:/classwork/assignment/detail";
    }

    @GetMapping("/detail")
    public String showAssignmentDetail(HttpSession session, Model model) {
        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        Integer assignmentId = (Integer) session.getAttribute("currentAssignmentId");
        if (assignmentId == null) {
            return "redirect:/course/classwork";
        }
        AssignmentDTO assignment = assignmentService.getAssignmentById(assignmentId);
        if (assignment == null) {
            return "redirect:/course/classwork";
        }
        CourseDTO course = courseService.getCourseById(assignment.getCourseId());
        if (course == null) {
            return "redirect:/course/list";
        }

        boolean isTeacher = courseService.isTeacher(course.getId(), loginUser.getId());
        session.setAttribute("currentCourseId", course.getId());

        model.addAttribute("teachingCourses", courseService.getTeachingCourses(loginUser.getId()));
        model.addAttribute("enrolledCourses", courseService.getEnrolledCourses(loginUser.getId()));
        model.addAttribute("course", course);
        model.addAttribute("isTeacher", isTeacher);
        model.addAttribute("assignment", assignment);
        model.addAttribute("comments", assignmentService.getCommentsByAssignmentId(assignmentId));

        if (isTeacher) {
            List<SubmissionDTO> submissions = submissionService.getSubmissionsByAssignmentId(assignmentId);
            List<UserDTO> allStudents = courseService.getActiveStudents(course.getId());

            Set<Integer> submittedStudentIds = new HashSet<>();
            for (int i = 0; i < submissions.size(); i++) {
                submittedStudentIds.add(submissions.get(i).getStudentId());
            }
            List<UserDTO> unsubmittedStudents = new ArrayList<>();
            for (int i = 0; i < allStudents.size(); i++) {
                UserDTO stud = allStudents.get(i);
                if (!submittedStudentIds.contains(stud.getId())) {
                    unsubmittedStudents.add(stud);
                }
            }

            model.addAttribute("submissions", submissions);
            model.addAttribute("unsubmittedStudents", unsubmittedStudents);
            model.addAttribute("privateCommentsMap", assignmentService.getPrivateCommentsMapByAssignmentId(assignmentId));
        } else {
            model.addAttribute("mySubmission", submissionService.getStudentSubmission(assignmentId, loginUser.getId()));
            model.addAttribute("privateComments", assignmentService.getPrivateComments(assignmentId, loginUser.getId()));
        }

        return "assignment_detail";
    }

    @PostMapping("/update")
    public String updateAssignment(
            @RequestParam("assignmentId") Integer assignmentId,
            @RequestParam("courseId") Integer courseId,
            @RequestParam(value = "topicId", required = false) Integer topicId,
            @RequestParam(value = "newTopicName", required = false) String newTopicName,
            @RequestParam("title") String title,
            @RequestParam(value = "description", required = false) String description,
            @RequestParam(value = "dueDate", required = false) String dueDate,
            @RequestParam(value = "maxPoints", required = false) Integer maxPoints,
            @RequestParam(value = "files", required = false) MultipartFile[] files,
            @RequestParam(value = "linkUrls", required = false) List<String> linkUrls,
            @RequestParam(value = "removeFileIds", required = false) List<Integer> removeFileIds,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        if (!courseService.isTeacher(courseId, loginUser.getId())) {
            return "redirect:/course/classwork";
        }

        if (title != null && !title.trim().isEmpty()) {
            assignmentService.updateAssignment(
                assignmentId, courseId, topicId, newTopicName,
                title, description, dueDate, maxPoints, files, linkUrls, removeFileIds
            );
        }
        session.removeAttribute("editAssignmentId");
        session.setAttribute("currentCourseId", courseId);
        return "redirect:/course/classwork";
    }

    @PostMapping("/download")
    public void downloadAssignmentFile(
            @RequestParam("assignmentId") Integer assignmentId,
            @RequestParam(value = "fileId", required = false) Integer fileId,
            HttpServletResponse response) throws IOException {

        AssignmentDTO asg = assignmentService.getAssignmentById(assignmentId);
        if (asg == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        String targetPath = asg.getFilePath();
        String targetName = asg.getFileName();

        if (fileId != null && asg.getFiles() != null) {
            for (int i = 0; i < asg.getFiles().size(); i++) {
                AssignmentFileDTO f = asg.getFiles().get(i);
                if (fileId.equals(f.getId())) {
                    targetPath = f.getFilePath();
                    targetName = f.getFileName();
                    break;
                }
            }
        }
        if (targetPath == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        File file = new File(targetPath);
        if (!file.exists()) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        String encodedName = URLEncoder.encode(targetName, StandardCharsets.UTF_8.toString()).replace("+", "%20");
        response.setContentType("application/octet-stream");
        response.setHeader("Content-Disposition", "attachment; filename=\"" + encodedName + "\"");
        response.setContentLengthLong(file.length());

        try (FileInputStream in = new FileInputStream(file);
             OutputStream out = response.getOutputStream()) {
            byte[] buffer = new byte[4096];
            int bytesRead;
            while ((bytesRead = in.read(buffer)) != -1) {
                out.write(buffer, 0, bytesRead);
            }
        }
    }

    @PostMapping("/delete")
    public String deleteAssignment(
            @RequestParam("assignmentId") Integer assignmentId,
            @RequestParam("courseId") Integer courseId,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        if (!courseService.isTeacher(courseId, loginUser.getId())) {
            return "redirect:/course/classwork";
        }

        assignmentService.deleteAssignment(assignmentId);
        session.setAttribute("currentCourseId", courseId);
        return "redirect:/course/classwork";
    }

    @PostMapping("/comment/create")
    public String addAssignmentComment(
            @RequestParam("assignmentId") Integer assignmentId,
            @RequestParam("courseId") Integer courseId,
            @RequestParam("content") String content,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        if (content != null && !content.trim().isEmpty()) {
            assignmentService.addComment(assignmentId, courseId, loginUser.getId(), content.trim());
        }
        session.setAttribute("currentAssignmentId", assignmentId);
        return "redirect:/classwork/assignment/detail";
    }

    @PostMapping("/comment/delete")
    public String deleteAssignmentComment(
            @RequestParam("commentId") Integer commentId,
            @RequestParam("assignmentId") Integer assignmentId,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        assignmentService.deleteComment(commentId, loginUser.getId());
        session.setAttribute("currentAssignmentId", assignmentId);
        return "redirect:/classwork/assignment/detail";
    }
    
    @PostMapping("/private-comment/create")
    public String addPrivateComment(
            @RequestParam("assignmentId") Integer assignmentId,
            @RequestParam("courseId") Integer courseId,
            @RequestParam(value = "studentId", required = false) Integer studentId,
            @RequestParam("content") String content,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }

        boolean isTeacher = courseService.isTeacher(courseId, loginUser.getId());
        Integer targetStudentId = isTeacher ? studentId : loginUser.getId();

        if (targetStudentId != null && content != null && !content.trim().isEmpty()) {
            assignmentService.addPrivateComment(
                assignmentId, courseId, loginUser.getId(), targetStudentId, content.trim()
            );
        }
        session.setAttribute("currentAssignmentId", assignmentId);
        return "redirect:/classwork/assignment/detail";
    }
}