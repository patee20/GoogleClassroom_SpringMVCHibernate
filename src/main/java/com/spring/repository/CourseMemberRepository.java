package com.spring.repository;

import java.util.List;
import com.spring.entity.CourseEntity;
import com.spring.entity.CourseMemberEntity;
import com.spring.entity.UserEntity;

public interface CourseMemberRepository {

    Integer saveMember(CourseMemberEntity entity);

    void updateMember(CourseMemberEntity entity);

    CourseMemberEntity getByCourseAndStudent(Integer courseId, Integer studentId);

    List<CourseEntity> getEnrolledCoursesByStudentId(Integer studentId);

    List<UserEntity> getActiveStudentsByCourseId(Integer courseId);
    
    List<CourseEntity> getCoTeachingCoursesByUserId(Integer userId);

    List<UserEntity> getActiveCoTeachersByCourseId(Integer courseId);

    List<UserEntity> getInvitedCoTeachersByCourseId(Integer courseId);

    List<CourseEntity> getPendingTeacherInvitesByUserId(Integer userId);
    
    List<UserEntity> getInvitedStudentsByCourseId(Integer courseId);

    List<CourseEntity> getPendingStudentInvitesByUserId(Integer userId);
}