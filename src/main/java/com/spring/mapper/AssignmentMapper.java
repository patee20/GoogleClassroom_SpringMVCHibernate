package com.spring.mapper;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import com.spring.dto.AssignmentDTO;
import com.spring.dto.AssignmentFileDTO;
import com.spring.entity.AssignmentEntity;
import com.spring.entity.AssignmentFileEntity;

public class AssignmentMapper {

    private static final DateTimeFormatter DATE_FMT = DateTimeFormatter.ofPattern("MMM dd, yyyy");
    private static final DateTimeFormatter DUE_FMT = DateTimeFormatter.ofPattern("MMM dd, hh:mm a");
    private static final DateTimeFormatter INPUT_FMT = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");

    public static AssignmentDTO toDTO(AssignmentEntity entity) {
        if (entity == null) {
            return null;
        }
        AssignmentDTO dto = new AssignmentDTO();
        dto.setId(entity.getId());
        dto.setTitle(entity.getTitle());
        dto.setDescription(entity.getDescription());

        if (entity.getPoints() != null) {
            dto.setMaxPoints(entity.getPoints().intValue());
        }

        List<AssignmentFileDTO> fileDTOs = new ArrayList<>();
        if (entity.getFiles() != null && !entity.getFiles().isEmpty()) {
            for (int i = 0; i < entity.getFiles().size(); i++) {
                AssignmentFileEntity fileEntity = entity.getFiles().get(i);
                AssignmentFileDTO fDto = new AssignmentFileDTO();
                fDto.setId(fileEntity.getId());
                fDto.setFileName(fileEntity.getFileName());
                fDto.setFilePath(fileEntity.getFilePath());

                String path = fileEntity.getFilePath();
                boolean isLink = path != null && (path.startsWith("http://") || path.startsWith("https://"));
                fDto.setLink(isLink);

                if (isLink) {
                    String lower = path.toLowerCase();
                    fDto.setFileType((lower.contains("youtube.com") || lower.contains("youtu.be"))
                            ? "YouTube video" : "Link");
                } else {
                    fDto.setFileType("Uploaded file");
                }
                fileDTOs.add(fDto);
            }

            AssignmentFileDTO first = fileDTOs.get(0);
            dto.setFilePath(first.getFilePath());
            dto.setFileName(first.getFileName());
            dto.setFileType(first.getFileType());
        }
        dto.setFiles(fileDTOs);

        if (entity.getCourse() != null) {
            dto.setCourseId(entity.getCourse().getId());
        }
        if (entity.getTopic() != null) {
            dto.setTopicId(entity.getTopic().getId());
            dto.setTopicName(entity.getTopic().getName());
        }
        if (entity.getCreatedAt() != null) {
            dto.setCreatedAt(entity.getCreatedAt());
            dto.setFormattedDate(entity.getCreatedAt().format(DATE_FMT));
        }
        if (entity.getDueDate() != null) {
            dto.setFormattedDueDate(entity.getDueDate().format(DUE_FMT));
            dto.setDueDateInput(entity.getDueDate().format(INPUT_FMT));
        }
        if (entity.getDueDate() != null && entity.getDueDate().isBefore(LocalDateTime.now())) {
            dto.setOverdue(true);
        }
        return dto;
    }

    public static List<AssignmentDTO> toDTOList(List<AssignmentEntity> list) {
        List<AssignmentDTO> result = new ArrayList<>();
        if (list != null) {
            for (int i = 0; i < list.size(); i++) {
                result.add(toDTO(list.get(i)));
            }
        }
        return result;
    }
}