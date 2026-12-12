package com.spring.service;

import java.util.List;
import org.springframework.web.multipart.MultipartFile;
import com.spring.dto.AnnouncementAttachmentDTO;
import com.spring.dto.AnnouncementDTO;

public interface AnnouncementService {

    Integer createAnnouncement(Integer courseId, Integer userId, String title, String content,
                               MultipartFile[] files, String[] links, String[] youtubeLinks);

    List<AnnouncementDTO> getAnnouncementsByCourseId(Integer courseId);

    void updateAnnouncement(Integer announcementId, Integer userId, String title, String content,
            MultipartFile[] files, String[] links, String[] youtubeLinks,
            Integer[] removeAttachmentIds);

    void deleteAnnouncement(Integer announcementId, Integer userId);

    Integer addComment(Integer courseId, Integer announcementId, Integer userId, String content);

    void deleteComment(Integer commentId, Integer userId);

    AnnouncementAttachmentDTO getAttachmentById(Integer attachmentId);
}