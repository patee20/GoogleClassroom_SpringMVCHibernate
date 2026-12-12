package com.spring.service;

import java.util.List;
import com.spring.dto.CourseDTO;
import com.spring.dto.UserDTO;

public interface CourseService {

    Integer createCourse(CourseDTO dto, Integer teacherId);

    List<CourseDTO> getTeachingCourses(Integer teacherId);

    List<CourseDTO> getEnrolledCourses(Integer studentId);

    CourseDTO getCourseById(Integer courseId);

    void joinCourseByCode(String classCode, Integer studentId);

    void updateCourse(Integer courseId, String name, String section, String description);
    
    void deleteCourse(Integer courseId, Integer teacherId);

    void leaveCourse(Integer courseId, Integer studentId);
    
    List<UserDTO> getActiveStudents(Integer courseId);
    
    boolean isTeacher(Integer courseId, Integer userId);

    List<UserDTO> getActiveCoTeachers(Integer courseId);

    List<UserDTO> getInvitedCoTeachers(Integer courseId);

    List<CourseDTO> getPendingTeacherInvites(Integer userId);

    void inviteCoTeacher(Integer courseId, String email, Integer inviterId);

    void acceptTeacherInvite(Integer courseId, Integer userId);

    void declineTeacherInvite(Integer courseId, Integer userId);
   
    void removeCoTeacher(Integer courseId, Integer targetUserId, Integer requesterId);

    void removeStudent(Integer courseId, Integer studentId, Integer requesterId);

    void archiveCourse(Integer courseId, Integer userId);

    void restoreCourse(Integer courseId, Integer userId);

    List<CourseDTO> getArchivedCourses(Integer userId);
    
    List<UserDTO> getInvitedStudents(Integer courseId);

    List<CourseDTO> getPendingStudentInvites(Integer userId);

    void inviteStudent(Integer courseId, String email, Integer inviterId);

    void acceptStudentInvite(Integer courseId, Integer userId);

    void declineStudentInvite(Integer courseId, Integer userId);
}