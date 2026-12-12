package com.spring.repository;

import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.stereotype.Repository;
import com.spring.entity.TopicEntity;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Repository
public class TopicRepositoryImpl implements TopicRepository {

    private final SessionFactory factory;

    public Session getSession() {
        return factory.getCurrentSession();
    }

    @Override
    public Integer save(TopicEntity entity) {
        return (Integer) getSession().save(entity);
    }

    @Override
    public TopicEntity getById(Integer id) {
        return getSession().get(TopicEntity.class, id);
    }

    @Override
    public List<TopicEntity> getByCourseId(Integer courseId) {
        Query<TopicEntity> query = getSession().createQuery(
            "FROM TopicEntity t WHERE t.course.id = :courseId ORDER BY t.id DESC",
            TopicEntity.class
        );
        query.setParameter("courseId", courseId);
        return query.getResultList();
    }

    @Override
    public void update(TopicEntity entity) {
        getSession().merge(entity);
    }

    @Override
    public void delete(Integer id) {
        getSession().createQuery("UPDATE MaterialEntity m SET m.topic = NULL WHERE m.topic.id = :topicId")
                .setParameter("topicId", id)
                .executeUpdate();

        getSession().createQuery("UPDATE AssignmentEntity a SET a.topic = NULL WHERE a.topic.id = :topicId")
                .setParameter("topicId", id)
                .executeUpdate();

        TopicEntity entity = getSession().get(TopicEntity.class, id);
        if (entity != null) {
            getSession().delete(entity);
        }
    }
}