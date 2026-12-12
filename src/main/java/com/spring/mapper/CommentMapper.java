package com.spring.mapper;

import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import com.spring.dto.CommentDTO;
import com.spring.entity.CommentEntity;

public class CommentMapper {

    private static final DateTimeFormatter FORMATTER = DateTimeFormatter.ofPattern("MMM dd, yyyy hh:mm a");

    public static CommentDTO toCommentDTO(CommentEntity entity) {
        if (entity == null) {
            return null;
        }
        CommentDTO dto = new CommentDTO();
        dto.setId(entity.getId());
        dto.setContent(entity.getContent());

        if (entity.getUser() != null) {
            dto.setUserId(entity.getUser().getId());
            dto.setUserName(entity.getUser().getName());
            dto.setUserProfileImage(entity.getUser().getProfileImage());
        }
        if (entity.getCourse() != null) {
            dto.setCourseId(entity.getCourse().getId());
        }
        if (entity.getAnnouncement() != null) {
            dto.setAnnouncementId(entity.getAnnouncement().getId());
        }
        if (entity.getMaterial() != null) {
            dto.setMaterialId(entity.getMaterial().getId());
        }
        if (entity.getAssignment() != null) {
            dto.setAssignmentId(entity.getAssignment().getId());
        }
        if (entity.getTargetStudent() != null) {
            dto.setTargetStudentId(entity.getTargetStudent().getId());
        }
        if (entity.getCreatedAt() != null) {
            dto.setFormattedDate(entity.getCreatedAt().format(FORMATTER));
        }
        return dto;
    }

    public static List<CommentDTO> toCommentDTOList(List<CommentEntity> entityList) {
        List<CommentDTO> dtoList = new ArrayList<>();
        if (entityList != null) {
            for (CommentEntity entity : entityList) {
                dtoList.add(toCommentDTO(entity));
            }
        }
        return dtoList;
    }
}