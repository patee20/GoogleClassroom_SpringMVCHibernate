package com.spring.repository;

import java.util.List;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.stereotype.Repository;
import com.spring.entity.CourseEntity;
import com.spring.entity.CourseMemberEntity;
import com.spring.entity.UserEntity;
import com.spring.enums.MemberStatus;
import com.spring.enums.Role;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Repository
public class CourseMemberRepositoryImpl implements CourseMemberRepository {

    private final SessionFactory factory;

    public Session getSession() {
        return factory.getCurrentSession();
    }

    @Override
    public Integer saveMember(CourseMemberEntity entity) {
        return (Integer) getSession().save(entity);
    }

    @Override
    public void updateMember(CourseMemberEntity entity) {
        getSession().merge(entity);
    }

    @Override
    public CourseMemberEntity getByCourseAndStudent(Integer courseId, Integer studentId) {
        Query<CourseMemberEntity> query = getSession().createQuery(
            "FROM CourseMemberEntity cm WHERE cm.course.id = :courseId AND cm.student.id = :studentId",
            CourseMemberEntity.class
        );
        query.setParameter("courseId", courseId);
        query.setParameter("studentId", studentId);
        return query.uniqueResult();
    }

    @Override
    public List<CourseEntity> getEnrolledCoursesByStudentId(Integer studentId) {
        Query<CourseEntity> query = getSession().createQuery(
            "SELECT c FROM CourseMemberEntity cm JOIN cm.course c JOIN FETCH c.teacher "
            + "WHERE cm.student.id = :studentId AND cm.memberRole = :role "
            + "AND cm.status = :status ORDER BY cm.joinedAt DESC",
            CourseEntity.class
        );
        query.setParameter("studentId", studentId);
        query.setParameter("role", Role.STUDENT);
        query.setParameter("status", MemberStatus.ACTIVE);
        return query.getResultList();
    }

    @Override
    public List<UserEntity> getActiveStudentsByCourseId(Integer courseId) {
        Query<UserEntity> query = getSession().createQuery(
            "SELECT cm.student FROM CourseMemberEntity cm "
            + "WHERE cm.course.id = :courseId AND cm.memberRole = :role AND cm.status = :status "
            + "ORDER BY cm.student.name ASC",
            UserEntity.class
        );
        query.setParameter("courseId", courseId);
        query.setParameter("role", Role.STUDENT);
        query.setParameter("status", MemberStatus.ACTIVE);
        return query.getResultList();
    }

    @Override
    public List<CourseEntity> getCoTeachingCoursesByUserId(Integer userId) {
        Query<CourseEntity> query = getSession().createQuery(
            "SELECT c FROM CourseMemberEntity cm JOIN cm.course c JOIN FETCH c.teacher "
            + "WHERE cm.student.id = :userId AND cm.memberRole = :role "
            + "AND cm.status = :status ORDER BY cm.joinedAt DESC",
            CourseEntity.class
        );
        query.setParameter("userId", userId);
        query.setParameter("role", Role.TEACHER);
        query.setParameter("status", MemberStatus.ACTIVE);
        return query.getResultList();
    }

    @Override
    public List<UserEntity> getActiveCoTeachersByCourseId(Integer courseId) {
        Query<UserEntity> query = getSession().createQuery(
            "SELECT cm.student FROM CourseMemberEntity cm "
            + "WHERE cm.course.id = :courseId AND cm.memberRole = :role AND cm.status = :status "
            + "ORDER BY cm.student.name ASC",
            UserEntity.class
        );
        query.setParameter("courseId", courseId);
        query.setParameter("role", Role.TEACHER);
        query.setParameter("status", MemberStatus.ACTIVE);
        return query.getResultList();
    }

    @Override
    public List<UserEntity> getInvitedCoTeachersByCourseId(Integer courseId) {
        Query<UserEntity> query = getSession().createQuery(
            "SELECT cm.student FROM CourseMemberEntity cm "
            + "WHERE cm.course.id = :courseId AND cm.memberRole = :role AND cm.status = :status "
            + "ORDER BY cm.joinedAt DESC",
            UserEntity.class
        );
        query.setParameter("courseId", courseId);
        query.setParameter("role", Role.TEACHER);
        query.setParameter("status", MemberStatus.INVITED);
        return query.getResultList();
    }

    @Override
    public List<CourseEntity> getPendingTeacherInvitesByUserId(Integer userId) {
        Query<CourseEntity> query = getSession().createQuery(
            "SELECT c FROM CourseMemberEntity cm JOIN cm.course c JOIN FETCH c.teacher "
            + "WHERE cm.student.id = :userId AND cm.memberRole = :role "
            + "AND cm.status = :status ORDER BY cm.joinedAt DESC",
            CourseEntity.class
        );
        query.setParameter("userId", userId);
        query.setParameter("role", Role.TEACHER);
        query.setParameter("status", MemberStatus.INVITED);
        return query.getResultList();
    }

    @Override
    public List<UserEntity> getInvitedStudentsByCourseId(Integer courseId) {
        Query<UserEntity> query = getSession().createQuery(
            "SELECT cm.student FROM CourseMemberEntity cm "
            + "WHERE cm.course.id = :courseId AND cm.memberRole = :role AND cm.status = :status "
            + "ORDER BY cm.joinedAt DESC",
            UserEntity.class
        );
        query.setParameter("courseId", courseId);
        query.setParameter("role", Role.STUDENT);
        query.setParameter("status", MemberStatus.INVITED);
        return query.getResultList();
    }

    @Override
    public List<CourseEntity> getPendingStudentInvitesByUserId(Integer userId) {
        Query<CourseEntity> query = getSession().createQuery(
            "SELECT c FROM CourseMemberEntity cm JOIN cm.course c JOIN FETCH c.teacher "
            + "WHERE cm.student.id = :userId AND cm.memberRole = :role "
            + "AND cm.status = :status ORDER BY cm.joinedAt DESC",
            CourseEntity.class
        );
        query.setParameter("userId", userId);
        query.setParameter("role", Role.STUDENT);
        query.setParameter("status", MemberStatus.INVITED);
        return query.getResultList();
    }
}