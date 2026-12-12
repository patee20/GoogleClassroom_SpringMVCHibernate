package com.spring.controller;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.List;

import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import com.spring.dto.CourseDTO;
import com.spring.dto.MaterialDTO;
import com.spring.dto.MaterialFileDTO;
import com.spring.dto.UserDTO;
import com.spring.service.CourseService;
import com.spring.service.MaterialService;
import com.spring.service.TopicService;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Controller
@RequestMapping("/classwork/material")
public class MaterialController {

    private final MaterialService materialService;
    private final TopicService topicService;
    private final CourseService courseService;

    @GetMapping("/new")
    public String showCreateMaterialPage(HttpSession session, Model model) {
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

        model.addAttribute("course", course);
        model.addAttribute("topics", topicService.getTopicsByCourseId(courseId));
        model.addAttribute("teachingCourses", courseService.getTeachingCourses(loginUser.getId()));
        model.addAttribute("enrolledCourses", courseService.getEnrolledCourses(loginUser.getId()));
        return "material_create";
    }

    @PostMapping("/create")
    public String createMaterial(
            @RequestParam("courseId") Integer courseId,
            @RequestParam(value = "topicId", required = false) Integer topicId,
            @RequestParam(value = "newTopicName", required = false) String newTopicName,
            @RequestParam("title") String title,
            @RequestParam(value = "description", required = false) String description,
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
            materialService.createMaterial(
                courseId, loginUser.getId(), topicId, newTopicName,
                title, description, files, linkUrls
            );
        }
        session.setAttribute("currentCourseId", courseId);
        return "redirect:/course/classwork";
    }

    @PostMapping("/update")
    public String updateMaterial(
            @RequestParam("materialId") Integer materialId,
            @RequestParam("courseId") Integer courseId,
            @RequestParam(value = "topicId", required = false) Integer topicId,
            @RequestParam(value = "newTopicName", required = false) String newTopicName,
            @RequestParam("title") String title,
            @RequestParam(value = "description", required = false) String description,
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
            materialService.updateMaterial(
                materialId, courseId, topicId, newTopicName,
                title, description, files, linkUrls, removeFileIds
            );
        }
        session.removeAttribute("editMaterialId");
        session.setAttribute("currentCourseId", courseId);
        return "redirect:/course/classwork";
    }

    @PostMapping("/download")
    public void downloadMaterial(
            @RequestParam("materialId") Integer materialId,
            @RequestParam(value = "fileId", required = false) Integer fileId,
            HttpServletResponse response) throws IOException {

        MaterialDTO mat = materialService.getMaterialById(materialId);
        if (mat == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        String targetPath = mat.getFilePath();
        String targetName = mat.getFileName();

        if (fileId != null && mat.getFiles() != null) {
            for (int i = 0; i < mat.getFiles().size(); i++) {
                MaterialFileDTO f = mat.getFiles().get(i);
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

    @PostMapping("/edit")
    public String openEditMaterialPage(
            @RequestParam("materialId") Integer materialId,
            HttpSession session) {

        if (session.getAttribute("loginUser") == null) {
            return "redirect:/login";
        }
        session.setAttribute("editMaterialId", materialId);
        return "redirect:/classwork/material/edit";
    }

    @GetMapping("/edit")
    public String showEditMaterialPage(HttpSession session, Model model) {
        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        Integer materialId = (Integer) session.getAttribute("editMaterialId");
        if (materialId == null) {
            return "redirect:/course/classwork";
        }
        MaterialDTO material = materialService.getMaterialById(materialId);
        if (material == null) {
            return "redirect:/course/classwork";
        }
        CourseDTO course = courseService.getCourseById(material.getCourseId());
        if (course == null) {
            return "redirect:/course/list";
        }
        if (!courseService.isTeacher(course.getId(), loginUser.getId())) {
            return "redirect:/course/classwork";
        }

        model.addAttribute("course", course);
        model.addAttribute("topics", topicService.getTopicsByCourseId(course.getId()));
        model.addAttribute("material", material);
        model.addAttribute("teachingCourses", courseService.getTeachingCourses(loginUser.getId()));
        model.addAttribute("enrolledCourses", courseService.getEnrolledCourses(loginUser.getId()));
        return "material_edit";
    }

    @PostMapping("/detail")
    public String openMaterialDetail(
            @RequestParam("materialId") Integer materialId,
            HttpSession session) {

        if (session.getAttribute("loginUser") == null) {
            return "redirect:/login";
        }
        session.setAttribute("currentMaterialId", materialId);
        return "redirect:/classwork/material/detail";
    }

    @GetMapping("/detail")
    public String showMaterialDetail(HttpSession session, Model model) {
        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        Integer materialId = (Integer) session.getAttribute("currentMaterialId");
        if (materialId == null) {
            return "redirect:/course/classwork";
        }
        MaterialDTO material = materialService.getMaterialById(materialId);
        if (material == null) {
            return "redirect:/course/classwork";
        }
        CourseDTO course = courseService.getCourseById(material.getCourseId());
        if (course == null) {
            return "redirect:/course/list";
        }

        boolean isTeacher = courseService.isTeacher(course.getId(), loginUser.getId());
        session.setAttribute("currentCourseId", course.getId());

        model.addAttribute("teachingCourses", courseService.getTeachingCourses(loginUser.getId()));
        model.addAttribute("enrolledCourses", courseService.getEnrolledCourses(loginUser.getId()));
        model.addAttribute("course", course);
        model.addAttribute("isTeacher", isTeacher);
        model.addAttribute("material", material);
        model.addAttribute("comments", materialService.getMaterialComments(materialId));
        return "material_detail";
    }

    @PostMapping("/delete")
    public String deleteMaterial(
            @RequestParam("materialId") Integer materialId,
            @RequestParam("courseId") Integer courseId,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        if (!courseService.isTeacher(courseId, loginUser.getId())) {
            return "redirect:/course/classwork";
        }

        materialService.deleteMaterial(materialId);
        session.setAttribute("currentCourseId", courseId);
        return "redirect:/course/classwork";
    }

    @PostMapping("/comment/create")
    public String addMaterialComment(
            @RequestParam("courseId") Integer courseId,
            @RequestParam("materialId") Integer materialId,
            @RequestParam("content") String content,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        if (content != null && !content.trim().isEmpty()) {
            materialService.addMaterialComment(courseId, materialId, loginUser.getId(), content);
        }
        session.setAttribute("currentMaterialId", materialId);
        return "redirect:/classwork/material/detail";
    }

    @PostMapping("/comment/delete")
    public String deleteMaterialComment(
            @RequestParam("commentId") Integer commentId,
            @RequestParam("materialId") Integer materialId,
            HttpSession session) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }
        materialService.deleteMaterialComment(commentId, loginUser.getId());
        session.setAttribute("currentMaterialId", materialId);
        return "redirect:/classwork/material/detail";
    }
}