package com.spring.service;

import java.util.List;
import java.util.Map;

import org.springframework.web.multipart.MultipartFile;
import com.spring.dto.AssignmentDTO;
import com.spring.dto.CommentDTO;

public interface AssignmentService {

	Integer createAssignment(Integer courseId, Integer teacherId, Integer topicId, String newTopicName,
            String title, String description, String dueDateStr,
            Integer maxPoints, MultipartFile[] files, List<String> linkUrls);

	void updateAssignment(Integer assignmentId, Integer courseId, Integer topicId, String newTopicName, String title,
			String description, String dueDateStr, Integer maxPoints, MultipartFile[] files, List<String> linkUrls,
			List<Integer> removeFileIds);

    List<AssignmentDTO> getAssignmentsByCourseId(Integer courseId);
    AssignmentDTO getAssignmentById(Integer assignmentId);
    void deleteAssignment(Integer assignmentId);
    
    List<CommentDTO> getCommentsByAssignmentId(Integer assignmentId);
    void addComment(Integer assignmentId, Integer courseId, Integer userId, String content);
    void deleteComment(Integer commentId, Integer userId);
    
    List<CommentDTO> getPrivateComments(Integer assignmentId, Integer studentId);

    Map<Integer, List<CommentDTO>> getPrivateCommentsMapByAssignmentId(Integer assignmentId);

    void addPrivateComment(Integer assignmentId, Integer courseId, Integer senderId, Integer targetStudentId, String content);
    
 

    
}