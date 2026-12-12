package com.spring.repository;

import java.util.List;
import com.spring.entity.SubmissionEntity;
import com.spring.entity.SubmissionFileEntity;

public interface SubmissionRepository {
    Integer save(SubmissionEntity entity);
    void update(SubmissionEntity entity);
    SubmissionEntity getById(Integer id);
    SubmissionEntity getByAssignmentAndStudent(Integer assignmentId, Integer studentId);
    List<SubmissionEntity> getByAssignmentId(Integer assignmentId);
    SubmissionFileEntity getFileById(Integer fileId);
    List<SubmissionEntity> getByCourseId(Integer courseId);
}