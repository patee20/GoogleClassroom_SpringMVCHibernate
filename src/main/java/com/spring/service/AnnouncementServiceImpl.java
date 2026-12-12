package com.spring.service;

import java.io.File;
import java.io.IOException;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.UUID;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;
import com.spring.dto.AnnouncementAttachmentDTO;
import com.spring.dto.AnnouncementDTO;
import com.spring.entity.AnnouncementAttachmentEntity;
import com.spring.entity.AnnouncementEntity;
import com.spring.entity.CommentEntity;
import com.spring.entity.CourseEntity;
import com.spring.entity.UserEntity;
import com.spring.enums.AttachmentType;
import com.spring.mapper.AnnouncementAttachmentMapper;
import com.spring.mapper.AnnouncementMapper;
import com.spring.repository.AnnouncementRepository;
import com.spring.repository.CommentRepository;
import com.spring.repository.CourseRepository;
import com.spring.repository.UserRepository;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
public class AnnouncementServiceImpl implements AnnouncementService {

    private final AnnouncementRepository announcementRepo;
    private final CommentRepository commentRepo;
    private final CourseRepository courseRepo;
    private final UserRepository userRepo;

    private static final String UPLOAD_DIR =
            System.getProperty("user.home") + File.separator + "classroom_uploads" + File.separator + "announcements";

    @Transactional
    @Override
    public Integer createAnnouncement(Integer courseId, Integer userId, String title, String content,
                                      MultipartFile[] files, String[] links, String[] youtubeLinks) {
        CourseEntity course = courseRepo.getById(courseId);
        UserEntity user = userRepo.getById(userId);
        if (course == null || user == null) {
            throw new RuntimeException("Course or User not found!");
        }

        AnnouncementEntity entity = new AnnouncementEntity();
        entity.setCourse(course);
        entity.setUser(user);
        entity.setTitle(title != null && !title.trim().isEmpty() ? title.trim() : "Announcement");
        entity.setContent(content != null ? content.trim() : "");

        addAttachmentsToEntity(entity, files, links, youtubeLinks);
        return announcementRepo.saveAnnouncement(entity);
    }

    @Transactional(readOnly = true)
    @Override
    public List<AnnouncementDTO> getAnnouncementsByCourseId(Integer courseId) {
        List<AnnouncementEntity> entities = announcementRepo.getByCourseId(courseId);
        return AnnouncementMapper.toAnnouncementDTOList(entities);
    }

    @Transactional
    @Override
    public void updateAnnouncement(Integer announcementId, Integer userId, String title, String content,
                                   MultipartFile[] files, String[] links, String[] youtubeLinks,
                                   Integer[] removeAttachmentIds) {
        AnnouncementEntity entity = announcementRepo.getById(announcementId);
        if (entity == null || !entity.getUser().getId().equals(userId)) {
            return;
        }

        if (title != null && !title.trim().isEmpty()) {
            entity.setTitle(title.trim());
        }
        entity.setContent(content != null ? content.trim() : "");

        if (removeAttachmentIds != null && removeAttachmentIds.length > 0) {
            Set<Integer> removeSet = new HashSet<>();
            for (Integer id : removeAttachmentIds) {
                if (id != null) {
                    removeSet.add(id);
                }
            }
            Iterator<AnnouncementAttachmentEntity> it = entity.getAttachments().iterator();
            while (it.hasNext()) {
                AnnouncementAttachmentEntity att = it.next();
                if (removeSet.contains(att.getId())) {
                    it.remove();
                }
            }
        }
        addAttachmentsToEntity(entity, files, links, youtubeLinks);

        announcementRepo.updateAnnouncement(entity);
    }

    @Transactional
    @Override
    public void deleteAnnouncement(Integer announcementId, Integer userId) {
        AnnouncementEntity entity = announcementRepo.getById(announcementId);
        if (entity != null) {
            boolean isAuthor = entity.getUser().getId().equals(userId);
            boolean isTeacher = entity.getCourse().getTeacher().getId().equals(userId);
            if (isAuthor || isTeacher) {
                announcementRepo.deleteAnnouncement(announcementId);
            }
        }
    }

    @Transactional
    @Override
    public Integer addComment(Integer courseId, Integer announcementId, Integer userId, String content) {
        CourseEntity course = courseRepo.getById(courseId);
        AnnouncementEntity announcement = announcementRepo.getById(announcementId);
        UserEntity user = userRepo.getById(userId);
        if (course == null || announcement == null || user == null) {
            throw new RuntimeException("Unable to post comment!");
        }

        CommentEntity entity = new CommentEntity();
        entity.setCourse(course);
        entity.setAnnouncement(announcement);
        entity.setUser(user);
        entity.setContent(content.trim());
        return commentRepo.saveComment(entity);
    }

    @Transactional
    @Override
    public void deleteComment(Integer commentId, Integer userId) {
        CommentEntity entity = commentRepo.getById(commentId);
        if (entity != null) {
            boolean isAuthor = entity.getUser().getId().equals(userId);
            boolean isTeacher = entity.getCourse().getTeacher().getId().equals(userId);
            if (isAuthor || isTeacher) {
                commentRepo.deleteComment(commentId);
            }
        }
    }

    @Transactional(readOnly = true)
    @Override
    public AnnouncementAttachmentDTO getAttachmentById(Integer attachmentId) {
        return AnnouncementAttachmentMapper.toDTO(announcementRepo.getAttachmentById(attachmentId));
    }

    private void addAttachmentsToEntity(AnnouncementEntity entity, MultipartFile[] files,
                                        String[] links, String[] youtubeLinks) {
        if (files != null && files.length > 0) {
            File dir = new File(UPLOAD_DIR);
            if (!dir.exists()) {
                dir.mkdirs();
            }

            for (MultipartFile file : files) {
                if (file != null && !file.isEmpty()) {
                    String originalName = file.getOriginalFilename();
                    String storedName = UUID.randomUUID().toString() + "_" + originalName;
                    File dest = new File(dir, storedName);
                    try {
                        file.transferTo(dest);
                    } catch (IOException e) {
                        throw new RuntimeException("Failed to upload file: " + originalName, e);
                    }

                    AnnouncementAttachmentEntity attach = new AnnouncementAttachmentEntity();
                    attach.setAnnouncement(entity);
                    attach.setAttachmentType(AttachmentType.FILE);
                    attach.setTitle(originalName);
                    attach.setFilePath(dest.getAbsolutePath());
                    attach.setFileType(getReadableFileType(originalName));
                    entity.getAttachments().add(attach);
                }
            }
        }

        if (links != null) {
            for (String link : links) {
                if (link != null && !link.trim().isEmpty()) {
                    String url = normalizeUrl(link.trim());
                    AnnouncementAttachmentEntity attach = new AnnouncementAttachmentEntity();
                    attach.setAnnouncement(entity);
                    attach.setAttachmentType(AttachmentType.LINK);
                    attach.setTitle(url);
                    attach.setFilePath(url);
                    attach.setFileType("Link");
                    entity.getAttachments().add(attach);
                }
            }
        }

        if (youtubeLinks != null) {
            for (String yt : youtubeLinks) {
                if (yt != null && !yt.trim().isEmpty()) {
                    String url = normalizeUrl(yt.trim());
                    AnnouncementAttachmentEntity attach = new AnnouncementAttachmentEntity();
                    attach.setAnnouncement(entity);
                    attach.setAttachmentType(AttachmentType.YOUTUBE);
                    attach.setTitle(url);
                    attach.setFilePath(url);
                    attach.setFileType("YouTube video");
                    entity.getAttachments().add(attach);
                }
            }
        }
    }

    private String normalizeUrl(String url) {
        if (!url.startsWith("http://") && !url.startsWith("https://")) {
            return "https://" + url;
        }
        return url;
    }

    private String getReadableFileType(String fileName) {
        if (fileName == null || !fileName.contains(".")) {
            return "File";
        }
        String ext = fileName.substring(fileName.lastIndexOf('.') + 1).toLowerCase();
        switch (ext) {
            case "pdf": return "PDF";
            case "zip": case "rar": case "7z": return "Compressed archive";
            case "ppt": case "pptx": return "Microsoft PowerPoint";
            case "doc": case "docx": return "Microsoft Word";
            case "xls": case "xlsx": return "Microsoft Excel";
            case "jpg": case "jpeg": case "png": case "gif": return "Image";
            case "mp4": case "mov": case "avi": return "Video";
            default: return ext.toUpperCase() + " File";
        }
    }
}