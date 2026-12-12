package com.spring.repository;

import java.util.List;
import com.spring.entity.CourseEntity;

public interface CourseRepository {

    Integer saveCourse(CourseEntity entity);

    CourseEntity getById(Integer id);

    CourseEntity getByClassCode(String classCode);

    List<CourseEntity> getCoursesByTeacherId(Integer teacherId);

    void updateCourse(CourseEntity entity);

    void deleteCourse(Integer id);
    
    List<CourseEntity> getArchivedCoursesByTeacherId(Integer teacherId);
}