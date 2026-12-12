package com.spring.mapper;

import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import com.spring.dto.SubmissionDTO;
import com.spring.dto.SubmissionFileDTO;
import com.spring.entity.SubmissionEntity;
import com.spring.entity.SubmissionFileEntity;

public class SubmissionMapper {

    private static final DateTimeFormatter DATE_FMT = DateTimeFormatter.ofPattern("MMM dd, hh:mm a");

    public static SubmissionDTO toDTO(SubmissionEntity entity) {
        if (entity == null) {
            return null;
        }
        SubmissionDTO dto = new SubmissionDTO();
        dto.setId(entity.getId());
        dto.setContent(entity.getContent());
        dto.setStatus(entity.getStatus());
        dto.setFeedback(entity.getFeedback());

        if (entity.getAssignment() != null) {
            dto.setAssignmentId(entity.getAssignment().getId());
        }
        if (entity.getStudent() != null) {
            dto.setStudentId(entity.getStudent().getId());
            dto.setStudentName(entity.getStudent().getName());
            dto.setStudentEmail(entity.getStudent().getEmail());
            dto.setStudentProfileImage(entity.getStudent().getProfileImage());
        }
        if (entity.getSubmittedAt() != null) {
            dto.setFormattedSubmittedAt(entity.getSubmittedAt().format(DATE_FMT));
        }
        if (entity.getScore() != null) {
            dto.setScoreDisplay(entity.getScore().stripTrailingZeros().toPlainString());
        }

        List<SubmissionFileDTO> fileDTOs = new ArrayList<>();
        if (entity.getFiles() != null) {
            for (int i = 0; i < entity.getFiles().size(); i++) {
                SubmissionFileEntity f = entity.getFiles().get(i);
                SubmissionFileDTO fDto = new SubmissionFileDTO();
                fDto.setId(f.getId());
                fDto.setFileName(f.getFileName());
                fDto.setFilePath(f.getFilePath());
                String path = f.getFilePath();
                fDto.setLink(path != null && (path.startsWith("http://") || path.startsWith("https://")));
                fileDTOs.add(fDto);
            }
        }
        dto.setFiles(fileDTOs);
        if (entity.getSubmittedAt() != null
                && entity.getAssignment() != null
                && entity.getAssignment().getDueDate() != null
                && entity.getSubmittedAt().isAfter(entity.getAssignment().getDueDate())) {
            dto.setLate(true);
        }
        return dto;
    }

    public static List<SubmissionDTO> toDTOList(List<SubmissionEntity> list) {
        List<SubmissionDTO> result = new ArrayList<>();
        if (list != null) {
            for (int i = 0; i < list.size(); i++) {
                result.add(toDTO(list.get(i)));
            }
        }
        return result;
    }
}