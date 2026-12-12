package com.spring.repository;

import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.stereotype.Repository;
import com.spring.entity.AssignmentEntity;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Repository
public class AssignmentRepositoryImpl implements AssignmentRepository {

    private final SessionFactory factory;

    public Session getSession() {
        return factory.getCurrentSession();
    }

    @Override
    public Integer save(AssignmentEntity entity) {
        return (Integer) getSession().save(entity);
    }

    @Override
    public AssignmentEntity getById(Integer id) {
        Query<AssignmentEntity> query = getSession().createQuery(
            "SELECT DISTINCT a FROM AssignmentEntity a "
            + "LEFT JOIN FETCH a.topic "
            + "LEFT JOIN FETCH a.course "
            + "LEFT JOIN FETCH a.teacher "
            + "LEFT JOIN FETCH a.files "
            + "WHERE a.id = :id",
            AssignmentEntity.class
        );
        query.setParameter("id", id);
        List<AssignmentEntity> list = query.getResultList();
        return list.isEmpty() ? null : list.get(0);
    }

    @Override
    public List<AssignmentEntity> getByCourseId(Integer courseId) {
        Query<AssignmentEntity> query = getSession().createQuery(
            "SELECT DISTINCT a FROM AssignmentEntity a "
            + "LEFT JOIN FETCH a.topic "
            + "LEFT JOIN FETCH a.files "
            + "WHERE a.course.id = :courseId ORDER BY a.createdAt DESC",
            AssignmentEntity.class
        );
        query.setParameter("courseId", courseId);
        return query.getResultList();
    }

    @Override
    public void update(AssignmentEntity entity) {
        getSession().merge(entity);
    }

    @Override
    public void delete(Integer id) {

    	getSession().createQuery("DELETE FROM CommentEntity c WHERE c.assignment.id = :assignmentId")
                .setParameter("assignmentId", id)
                .executeUpdate();

        getSession().createQuery(
                "DELETE FROM SubmissionFileEntity sf WHERE sf.submission.id IN "
                + "(SELECT s.id FROM SubmissionEntity s WHERE s.assignment.id = :assignmentId)")
                .setParameter("assignmentId", id)
                .executeUpdate();

        getSession().createQuery("DELETE FROM SubmissionEntity s WHERE s.assignment.id = :assignmentId")
                .setParameter("assignmentId", id)
                .executeUpdate();

        AssignmentEntity entity = getSession().get(AssignmentEntity.class, id);
        if (entity != null) {
            getSession().delete(entity);
        }
    }
}