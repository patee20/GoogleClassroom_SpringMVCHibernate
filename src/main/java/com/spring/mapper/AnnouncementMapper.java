package com.spring.mapper;

import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import com.spring.dto.AnnouncementDTO;
import com.spring.entity.AnnouncementEntity;

public class AnnouncementMapper {

    private static final DateTimeFormatter FORMATTER = DateTimeFormatter.ofPattern("MMM dd, yyyy hh:mm a");

    public static AnnouncementDTO toAnnouncementDTO(AnnouncementEntity entity) {
        if (entity == null) {
            return null;
        }
        AnnouncementDTO dto = new AnnouncementDTO();
        dto.setId(entity.getId());
        dto.setTitle(entity.getTitle());
        dto.setContent(entity.getContent());

        if (entity.getCourse() != null) {
            dto.setCourseId(entity.getCourse().getId());
            dto.setUserProfileImage(entity.getUser().getProfileImage());
        }
        if (entity.getUser() != null) {
            dto.setUserId(entity.getUser().getId());
            dto.setUserName(entity.getUser().getName());
        }
        if (entity.getCreatedAt() != null) {
        	dto.setCreatedAt(entity.getCreatedAt());
        	dto.setFormattedDate(entity.getCreatedAt().format(FORMATTER));
        }
        if (entity.getComments() != null) {
            dto.setComments(CommentMapper.toCommentDTOList(entity.getComments()));
        }
        if (entity.getAttachments() != null) {
            dto.setAttachments(AnnouncementAttachmentMapper.toDTOList(entity.getAttachments()));
        }
        return dto;
    }

    public static List<AnnouncementDTO> toAnnouncementDTOList(List<AnnouncementEntity> entityList) {
        List<AnnouncementDTO> dtoList = new ArrayList<>();
        if (entityList != null) {
            for (AnnouncementEntity entity : entityList) {
                dtoList.add(toAnnouncementDTO(entity));
            }
        }
        return dtoList;
    }
}