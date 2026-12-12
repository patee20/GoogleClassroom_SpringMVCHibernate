package com.spring.service;

import java.util.List;
import java.util.Map;

import org.springframework.web.multipart.MultipartFile;
import com.spring.dto.SubmissionDTO;
import com.spring.dto.SubmissionFileDTO;

public interface SubmissionService {
    SubmissionDTO getStudentSubmission(Integer assignmentId, Integer studentId);
    List<SubmissionDTO> getSubmissionsByAssignmentId(Integer assignmentId);
    void addAttachment(Integer assignmentId, Integer studentId, MultipartFile file, String linkUrl);
    void removeAttachment(Integer assignmentId, Integer studentId, Integer fileId);
    void turnIn(Integer assignmentId, Integer studentId, String content);
    void unsubmit(Integer assignmentId, Integer studentId);
    void gradeSubmission(Integer submissionId, String scoreStr, String feedback);
    SubmissionFileDTO getSubmissionFileById(Integer fileId);
    Map<Integer, Map<Integer, SubmissionDTO>> getSubmissionMapByCourseId(Integer courseId);
}