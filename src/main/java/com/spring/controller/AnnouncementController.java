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
import com.spring.dto.AnnouncementAttachmentDTO;
import com.spring.dto.UserDTO;
import com.spring.service.AnnouncementService;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Controller
@RequestMapping("/announcement")
public class AnnouncementController {

    private final AnnouncementService announcementService;

    @PostMapping("/create")
    public String createAnnouncement(
            @RequestParam("courseId") Integer courseId,
            @RequestParam(value = "title", required = false) String title,
            @RequestParam(value = "content", required = false) String content,
            @RequestParam(value = "files", required = false) MultipartFile[] files,
            @RequestParam(value = "links", required = false) String[] links,
            @RequestParam(value = "youtubeLinks", required = false) String[] youtubeLinks,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }

        boolean hasContent = content != null && !content.trim().isEmpty();
        boolean hasFiles = files != null && files.length > 0 && !files[0].isEmpty();
        boolean hasLinks = links != null && links.length > 0;
        boolean hasYoutube = youtubeLinks != null && youtubeLinks.length > 0;

        if (hasContent || hasFiles || hasLinks || hasYoutube) {
            announcementService.createAnnouncement(courseId, loginUser.getId(), title, content, files, links, youtubeLinks);
        }

        session.setAttribute("currentCourseId", courseId);
        return "redirect:/course/stream";
    }

    @PostMapping("/attachment/download")
    public void downloadAttachment(
            @RequestParam("attachmentId") Integer attachmentId,
            HttpServletResponse response) throws IOException {

        AnnouncementAttachmentDTO attach = announcementService.getAttachmentById(attachmentId);
        if (attach == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        File file = new File(attach.getFilePath());
        if (!file.exists()) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        String encodedName = URLEncoder.encode(attach.getTitle(), StandardCharsets.UTF_8.toString()).replace("+", "%20");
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

    @PostMapping("/update")
    public String updateAnnouncement(
            @RequestParam("announcementId") Integer announcementId,
            @RequestParam("courseId") Integer courseId,
            @RequestParam(value = "title", required = false) String title,
            @RequestParam(value = "content", required = false) String content,
            @RequestParam(value = "files", required = false) MultipartFile[] files,
            @RequestParam(value = "links", required = false) String[] links,
            @RequestParam(value = "youtubeLinks", required = false) String[] youtubeLinks,
            @RequestParam(value = "removeAttachmentIds", required = false) Integer[] removeAttachmentIds,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }

        announcementService.updateAnnouncement(
            announcementId, loginUser.getId(), title, content,
            files, links, youtubeLinks, removeAttachmentIds
        );

        session.setAttribute("currentCourseId", courseId);
        return "redirect:/course/stream";
    }

    @PostMapping("/delete")
    public String deleteAnnouncement(
            @RequestParam("announcementId") Integer announcementId,
            @RequestParam("courseId") Integer courseId,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }

        announcementService.deleteAnnouncement(announcementId, loginUser.getId());
        session.setAttribute("currentCourseId", courseId);
        return "redirect:/course/stream";
    }

    @PostMapping("/comment/create")
    public String addComment(
            @RequestParam("courseId") Integer courseId,
            @RequestParam("announcementId") Integer announcementId,
            @RequestParam("content") String content,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }

        if (content != null && !content.trim().isEmpty()) {
            announcementService.addComment(courseId, announcementId, loginUser.getId(), content);
        }
        session.setAttribute("currentCourseId", courseId);
        return "redirect:/course/stream";
    }

    @PostMapping("/comment/delete")
    public String deleteComment(
            @RequestParam("commentId") Integer commentId,
            @RequestParam("courseId") Integer courseId,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }

        announcementService.deleteComment(commentId, loginUser.getId());
        session.setAttribute("currentCourseId", courseId);
        return "redirect:/course/stream";
    }
}