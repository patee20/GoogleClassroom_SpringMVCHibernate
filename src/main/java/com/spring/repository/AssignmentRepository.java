package com.spring.repository;

import java.util.List;
import com.spring.entity.AssignmentEntity;

public interface AssignmentRepository {
    Integer save(AssignmentEntity entity);
    AssignmentEntity getById(Integer id);
    List<AssignmentEntity> getByCourseId(Integer courseId);
    void update(AssignmentEntity entity);
    void delete(Integer id);
}