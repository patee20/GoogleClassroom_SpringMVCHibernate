package com.spring.controller;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import com.spring.dto.AssignmentDTO;
import com.spring.dto.SubmissionFileDTO;
import com.spring.dto.UserDTO;
import com.spring.service.AssignmentService;
import com.spring.service.CourseService;
import com.spring.service.SubmissionService;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Controller
@RequestMapping("/classwork/submission")
public class SubmissionController {

    private final SubmissionService submissionService;
    private final AssignmentService assignmentService;
    private final CourseService courseService;

    @PostMapping("/attach")
    public String addAttachment(
            @RequestParam("assignmentId") Integer assignmentId,
            @RequestParam(value = "file", required = false) MultipartFile file,
            @RequestParam(value = "linkUrl", required = false) String linkUrl,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        submissionService.addAttachment(assignmentId, loginUser.getId(), file, linkUrl);
        session.setAttribute("currentAssignmentId", assignmentId);
        return "redirect:/classwork/assignment/detail";
    }

    @PostMapping("/remove-file")
    public String removeAttachment(
            @RequestParam("assignmentId") Integer assignmentId,
            @RequestParam("fileId") Integer fileId,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        submissionService.removeAttachment(assignmentId, loginUser.getId(), fileId);
        session.setAttribute("currentAssignmentId", assignmentId);
        return "redirect:/classwork/assignment/detail";
    }

    @PostMapping("/turn-in")
    public String turnIn(
            @RequestParam("assignmentId") Integer assignmentId,
            @RequestParam(value = "content", required = false) String content,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        submissionService.turnIn(assignmentId, loginUser.getId(), content);
        session.setAttribute("currentAssignmentId", assignmentId);
        return "redirect:/classwork/assignment/detail";
    }

    @PostMapping("/unsubmit")
    public String unsubmit(
            @RequestParam("assignmentId") Integer assignmentId,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        submissionService.unsubmit(assignmentId, loginUser.getId());
        session.setAttribute("currentAssignmentId", assignmentId);
        return "redirect:/classwork/assignment/detail";
    }

    @PostMapping("/grade")
    public String gradeSubmission(
            @RequestParam("submissionId") Integer submissionId,
            @RequestParam("assignmentId") Integer assignmentId,
            @RequestParam(value = "score", required = false) String score,
            @RequestParam(value = "feedback", required = false) String feedback,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        AssignmentDTO assignment = assignmentService.getAssignmentById(assignmentId);
        if (assignment == null || !courseService.isTeacher(assignment.getCourseId(), loginUser.getId())) {
            return "redirect:/course/list";
        }
        submissionService.gradeSubmission(submissionId, score, feedback);
        session.setAttribute("currentAssignmentId", assignmentId);
        return "redirect:/classwork/assignment/detail";
    }

    @PostMapping("/download")
    public void downloadSubmissionFile(
            @RequestParam("fileId") Integer fileId,
            HttpServletResponse response) throws IOException {

        SubmissionFileDTO fileDto = submissionService.getSubmissionFileById(fileId);
        if (fileDto == null || fileDto.getFilePath() == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        File file = new File(fileDto.getFilePath());
        if (!file.exists()) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        String encodedName = URLEncoder.encode(fileDto.getFileName(), StandardCharsets.UTF_8.toString()).replace("+", "%20");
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
}