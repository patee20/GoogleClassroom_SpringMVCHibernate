package com.spring.repository;

import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.stereotype.Repository;
import com.spring.entity.SubmissionEntity;
import com.spring.entity.SubmissionFileEntity;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Repository
public class SubmissionRepositoryImpl implements SubmissionRepository {

    private final SessionFactory factory;

    public Session getSession() {
        return factory.getCurrentSession();
    }

    @Override
    public Integer save(SubmissionEntity entity) {
        return (Integer) getSession().save(entity);
    }

    @Override
    public void update(SubmissionEntity entity) {
        getSession().merge(entity);
    }

    @Override
    public SubmissionEntity getById(Integer id) {
        Query<SubmissionEntity> query = getSession().createQuery(
            "SELECT DISTINCT s FROM SubmissionEntity s "
            + "LEFT JOIN FETCH s.student "
            + "LEFT JOIN FETCH s.assignment "
            + "LEFT JOIN FETCH s.files "
            + "WHERE s.id = :id",
            SubmissionEntity.class
        );
        query.setParameter("id", id);
        List<SubmissionEntity> list = query.getResultList();
        return list.isEmpty() ? null : list.get(0);
    }

    @Override
    public SubmissionEntity getByAssignmentAndStudent(Integer assignmentId, Integer studentId) {
        Query<SubmissionEntity> query = getSession().createQuery(
            "SELECT DISTINCT s FROM SubmissionEntity s "
            + "LEFT JOIN FETCH s.student "
            + "LEFT JOIN FETCH s.assignment "
            + "LEFT JOIN FETCH s.files "
            + "WHERE s.assignment.id = :assignmentId AND s.student.id = :studentId",
            SubmissionEntity.class
        );
        query.setParameter("assignmentId", assignmentId);
        query.setParameter("studentId", studentId);
        List<SubmissionEntity> list = query.getResultList();
        return list.isEmpty() ? null : list.get(0);
    }

    @Override
    public List<SubmissionEntity> getByAssignmentId(Integer assignmentId) {
        Query<SubmissionEntity> query = getSession().createQuery(
            "SELECT DISTINCT s FROM SubmissionEntity s "
            + "JOIN FETCH s.student "
            + "LEFT JOIN FETCH s.files "
            + "WHERE s.assignment.id = :assignmentId "
            + "ORDER BY s.submittedAt DESC, s.id DESC",
            SubmissionEntity.class
        );
        query.setParameter("assignmentId", assignmentId);
        return query.getResultList();
    }

    @Override
    public SubmissionFileEntity getFileById(Integer fileId) {
        return getSession().get(SubmissionFileEntity.class, fileId);
    }

    @Override
    public List<SubmissionEntity> getByCourseId(Integer courseId) {
        Query<SubmissionEntity> query = getSession().createQuery(
            "SELECT s FROM SubmissionEntity s "
            + "JOIN FETCH s.student "
            + "JOIN FETCH s.assignment a "
            + "WHERE a.course.id = :courseId",
            SubmissionEntity.class
        );
        query.setParameter("courseId", courseId);
        return query.getResultList();
    }
}