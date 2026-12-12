package com.spring.repository;

import java.util.List;
import com.spring.entity.AnnouncementAttachmentEntity;
import com.spring.entity.AnnouncementEntity;

public interface AnnouncementRepository {

    Integer saveAnnouncement(AnnouncementEntity entity);

    AnnouncementEntity getById(Integer id);

    List<AnnouncementEntity> getByCourseId(Integer courseId);

    void updateAnnouncement(AnnouncementEntity entity);

    void deleteAnnouncement(Integer id);

    AnnouncementAttachmentEntity getAttachmentById(Integer attachmentId);
}