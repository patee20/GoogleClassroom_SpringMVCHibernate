package com.spring.repository;

import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.stereotype.Repository;
import com.spring.entity.AnnouncementAttachmentEntity;
import com.spring.entity.AnnouncementEntity;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Repository
public class AnnouncementRepositoryImpl implements AnnouncementRepository {

    private final SessionFactory factory;

    public Session getSession() {
        return factory.getCurrentSession();
    }

    @Override
    public Integer saveAnnouncement(AnnouncementEntity entity) {
        return (Integer) getSession().save(entity);
    }

    @Override
    public AnnouncementEntity getById(Integer id) {
        return getSession().get(AnnouncementEntity.class, id);
    }

    @Override
    public List<AnnouncementEntity> getByCourseId(Integer courseId) {
        Query<AnnouncementEntity> query = getSession().createQuery(
            "SELECT a FROM AnnouncementEntity a JOIN FETCH a.user "
            + "WHERE a.course.id = :courseId ORDER BY a.createdAt DESC",
            AnnouncementEntity.class
        );
        query.setParameter("courseId", courseId);
        return query.getResultList();
    }

    @Override
    public void updateAnnouncement(AnnouncementEntity entity) {
        getSession().merge(entity);
    }

    @Override
    public void deleteAnnouncement(Integer id) {
        AnnouncementEntity entity = getSession().get(AnnouncementEntity.class, id);
        if (entity != null) {
            getSession().delete(entity);
        }
    }

    @Override
    public AnnouncementAttachmentEntity getAttachmentById(Integer attachmentId) {
        return getSession().get(AnnouncementAttachmentEntity.class, attachmentId);
    }
}