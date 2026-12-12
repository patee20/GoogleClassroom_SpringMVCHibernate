package com.spring.mapper;

import java.util.ArrayList;
import java.util.List;
import com.spring.dto.AnnouncementAttachmentDTO;
import com.spring.entity.AnnouncementAttachmentEntity;

public class AnnouncementAttachmentMapper {

    public static AnnouncementAttachmentDTO toDTO(AnnouncementAttachmentEntity entity) {
        if (entity == null) {
            return null;
        }
        AnnouncementAttachmentDTO dto = new AnnouncementAttachmentDTO();
        dto.setId(entity.getId());
        dto.setAttachmentType(entity.getAttachmentType());
        dto.setTitle(entity.getTitle());
        dto.setFilePath(entity.getFilePath());
        dto.setFileType(entity.getFileType());
        if (entity.getAnnouncement() != null) {
            dto.setAnnouncementId(entity.getAnnouncement().getId());
        }
        return dto;
    }

    public static List<AnnouncementAttachmentDTO> toDTOList(List<AnnouncementAttachmentEntity> entityList) {
        List<AnnouncementAttachmentDTO> dtoList = new ArrayList<>();
        if (entityList != null) {
            for (AnnouncementAttachmentEntity entity : entityList) {
                dtoList.add(toDTO(entity));
            }
        }
        return dtoList;
    }
}