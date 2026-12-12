package com.spring.repository;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.stereotype.Repository;

import org.hibernate.query.Query;
import com.spring.entity.CommentEntity;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Repository
public class CommentRepositoryImpl implements CommentRepository {

    private final SessionFactory factory;

    public Session getSession() {
        return factory.getCurrentSession();
    }

    @Override
    public Integer saveComment(CommentEntity entity) {
        return (Integer) getSession().save(entity);
    }

    @Override
    public CommentEntity getById(Integer id) {
        return getSession().get(CommentEntity.class, id);
    }

    @Override
    public List<CommentEntity> getByMaterialId(Integer materialId) {
        Query<CommentEntity> query = getSession().createQuery(
            "SELECT c FROM CommentEntity c JOIN FETCH c.user "
            + "WHERE c.material.id = :materialId ORDER BY c.createdAt ASC",
            CommentEntity.class
        );
        query.setParameter("materialId", materialId);
        return query.getResultList();
    }
    
    @Override
    public List<CommentEntity> getByAssignmentId(Integer assignmentId) {
        Query<CommentEntity> query = getSession().createQuery(
            "SELECT c FROM CommentEntity c JOIN FETCH c.user "
            + "WHERE c.assignment.id = :assignmentId AND c.targetStudent IS NULL "
            + "ORDER BY c.createdAt ASC",
            CommentEntity.class
        );
        query.setParameter("assignmentId", assignmentId);
        return query.getResultList();
    }

    @Override
    public List<CommentEntity> getPrivateComments(Integer assignmentId, Integer studentId) {
        Query<CommentEntity> query = getSession().createQuery(
            "SELECT c FROM CommentEntity c JOIN FETCH c.user "
            + "WHERE c.assignment.id = :assignmentId AND c.targetStudent.id = :studentId "
            + "ORDER BY c.createdAt ASC",
            CommentEntity.class
        );
        query.setParameter("assignmentId", assignmentId);
        query.setParameter("studentId", studentId);
        return query.getResultList();
    }

    @Override
    public List<CommentEntity> getAllPrivateCommentsByAssignmentId(Integer assignmentId) {
        Query<CommentEntity> query = getSession().createQuery(
            "SELECT c FROM CommentEntity c JOIN FETCH c.user JOIN FETCH c.targetStudent "
            + "WHERE c.assignment.id = :assignmentId AND c.targetStudent IS NOT NULL "
            + "ORDER BY c.createdAt ASC",
            CommentEntity.class
        );
        query.setParameter("assignmentId", assignmentId);
        return query.getResultList();
    }
    
    @Override
    public void deleteComment(Integer id) {
        CommentEntity entity = getSession().get(CommentEntity.class, id);
        if (entity != null) {
            getSession().delete(entity);
        }
    }
}