package com.spring.repository;

import java.util.List;

import com.spring.entity.CommentEntity;

public interface CommentRepository {

    Integer saveComment(CommentEntity entity);

    CommentEntity getById(Integer id);
    
    List<CommentEntity> getByMaterialId(Integer materialId);
    
    List<CommentEntity> getByAssignmentId(Integer assignmentId);
    
    List<CommentEntity> getPrivateComments(Integer assignmentId, Integer studentId);

    List<CommentEntity> getAllPrivateCommentsByAssignmentId(Integer assignmentId);

    void deleteComment(Integer id);
}