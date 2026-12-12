package com.spring.repository;

import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.stereotype.Repository;
import com.spring.entity.MaterialEntity;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Repository
public class MaterialRepositoryImpl implements MaterialRepository {

    private final SessionFactory factory;

    public Session getSession() {
        return factory.getCurrentSession();
    }

    @Override
    public Integer save(MaterialEntity entity) {
        return (Integer) getSession().save(entity);
    }

    @Override
    public MaterialEntity getById(Integer id) {
        Query<MaterialEntity> query = getSession().createQuery(
            "SELECT DISTINCT m FROM MaterialEntity m "
            + "LEFT JOIN FETCH m.user "
            + "LEFT JOIN FETCH m.topic "
            + "LEFT JOIN FETCH m.course "
            + "LEFT JOIN FETCH m.files "
            + "WHERE m.id = :id",
            MaterialEntity.class
        );
        query.setParameter("id", id);
        List<MaterialEntity> list = query.getResultList();
        return list.isEmpty() ? null : list.get(0);
    }

    @Override
    public List<MaterialEntity> getByCourseId(Integer courseId) {
        Query<MaterialEntity> query = getSession().createQuery(
            "SELECT DISTINCT m FROM MaterialEntity m "
            + "LEFT JOIN FETCH m.topic "
            + "LEFT JOIN FETCH m.user "
            + "LEFT JOIN FETCH m.files "
            + "WHERE m.course.id = :courseId ORDER BY m.createdAt DESC",
            MaterialEntity.class
        );
        query.setParameter("courseId", courseId);
        return query.getResultList();
    }

    @Override
    public void update(MaterialEntity entity) {
        getSession().merge(entity);
    }

    @Override
    public void delete(Integer id) {
        getSession().createQuery("DELETE FROM CommentEntity c WHERE c.material.id = :materialId")
                .setParameter("materialId", id)
                .executeUpdate();

        getSession().createQuery("DELETE FROM MaterialFileEntity f WHERE f.material.id = :materialId")
                .setParameter("materialId", id)
                .executeUpdate();

        MaterialEntity entity = getSession().get(MaterialEntity.class, id);
        if (entity != null) {
            getSession().delete(entity);
        }
    }
}