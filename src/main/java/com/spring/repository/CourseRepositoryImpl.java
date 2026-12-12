package com.spring.repository;

import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.stereotype.Repository;
import com.spring.entity.CourseEntity;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Repository
public class CourseRepositoryImpl implements CourseRepository {

    private final SessionFactory factory;

    public Session getSession() {
        return factory.getCurrentSession();
    }

    @Override
    public Integer saveCourse(CourseEntity entity) {
        return (Integer) getSession().save(entity);
    }

    @Override
    public CourseEntity getById(Integer id) {
        Query<CourseEntity> query = getSession().createQuery(
            "SELECT c FROM CourseEntity c JOIN FETCH c.teacher WHERE c.id = :id",
            CourseEntity.class
        );
        query.setParameter("id", id);
        return query.uniqueResult();
    }

    @Override
    public CourseEntity getByClassCode(String classCode) {
        Query<CourseEntity> query = getSession().createQuery(
            "SELECT c FROM CourseEntity c JOIN FETCH c.teacher WHERE c.classCode = :classCode",
            CourseEntity.class
        );
        query.setParameter("classCode", classCode);
        return query.uniqueResult();
    }

    @Override
    public List<CourseEntity> getCoursesByTeacherId(Integer teacherId) {
        Query<CourseEntity> query = getSession().createQuery(
            "SELECT c FROM CourseEntity c JOIN FETCH c.teacher "
            + "WHERE c.teacher.id = :teacherId AND c.archived = false "
            + "ORDER BY c.createdAt DESC",
            CourseEntity.class
        );
        query.setParameter("teacherId", teacherId);
        return query.getResultList();
    }

    @Override
    public List<CourseEntity> getArchivedCoursesByTeacherId(Integer teacherId) {
        Query<CourseEntity> query = getSession().createQuery(
            "SELECT c FROM CourseEntity c JOIN FETCH c.teacher "
            + "WHERE c.teacher.id = :teacherId AND c.archived = true "
            + "ORDER BY c.updatedAt DESC",
            CourseEntity.class
        );
        query.setParameter("teacherId", teacherId);
        return query.getResultList();
    }

    @Override
    public void updateCourse(CourseEntity entity) {
        getSession().merge(entity);
    }

    @Override
    public void deleteCourse(Integer id) {
        CourseEntity course = getSession().get(CourseEntity.class, id);
        if (course != null) {
            getSession().delete(course);
        }
    }
}