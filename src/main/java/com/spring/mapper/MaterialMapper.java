package com.spring.mapper;

import java.io.File;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import com.spring.dto.MaterialDTO;
import com.spring.dto.MaterialFileDTO;
import com.spring.entity.MaterialEntity;
import com.spring.entity.MaterialFileEntity;

public class MaterialMapper {

    private static final DateTimeFormatter DATE_FMT = DateTimeFormatter.ofPattern("MMM dd, yyyy");

    public static MaterialDTO toDTO(MaterialEntity entity) {
        if (entity == null) {
            return null;
        }
        MaterialDTO dto = new MaterialDTO();
        dto.setId(entity.getId());
        dto.setTitle(entity.getTitle());
        dto.setDescription(entity.getDescription());
        dto.setFilePath(entity.getFilePath());

        if (entity.getUser() != null) {
            dto.setUserName(entity.getUser().getName());
        }
        List<MaterialFileDTO> fileDTOs = new ArrayList<>();
        if (entity.getFiles() != null && !entity.getFiles().isEmpty()) {
            for (int i = 0; i < entity.getFiles().size(); i++) {
                MaterialFileEntity fe = entity.getFiles().get(i);
                MaterialFileDTO fDto = new MaterialFileDTO();
                fDto.setId(fe.getId());
                fDto.setFileName(fe.getFileName());
                fDto.setFilePath(fe.getFilePath());

                String path = fe.getFilePath();
                boolean isLink = path != null && (path.startsWith("http://") || path.startsWith("https://"));
                fDto.setLink(isLink);

                if (isLink) {
                    String lower = path.toLowerCase();
                    fDto.setFileType((lower.contains("youtube.com") || lower.contains("youtu.be"))
                            ? "YouTube video" : "Link");
                } else {
                    fDto.setFileType(resolveReadableType(fe.getFileName()));
                }
                fileDTOs.add(fDto);
            }

            MaterialFileDTO first = fileDTOs.get(0);
            dto.setFilePath(first.getFilePath());
            dto.setFileName(first.getFileName());
            dto.setFileType(first.getFileType());
        }
        dto.setFiles(fileDTOs);
        if (!fileDTOs.isEmpty()) {
            MaterialFileDTO first = fileDTOs.get(0);
            dto.setFilePath(first.getFilePath());
            dto.setFileName(first.getFileName());
            dto.setFileType(first.getFileType());
        }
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
        return dto;
    }

    public static List<MaterialDTO> toDTOList(List<MaterialEntity> list) {
        List<MaterialDTO> result = new ArrayList<>();
        if (list != null) {
            for (int i = 0; i < list.size(); i++) {
                result.add(toDTO(list.get(i)));
            }
        }
        return result;
    }

    private static String resolveReadableType(String fileName) {
        if (fileName == null || !fileName.contains(".")) {
            return "File";
        }
        String ext = fileName.substring(fileName.lastIndexOf('.') + 1).toLowerCase();
        if (ext.equals("jpg") || ext.equals("jpeg") || ext.equals("png") || ext.equals("gif") || ext.equals("webp")) {
            return "Image";
        } else if (ext.equals("pdf")) {
            return "PDF";
        } else if (ext.equals("zip") || ext.equals("rar") || ext.equals("7z")) {
            return "Compressed archive";
        } else if (ext.equals("ppt") || ext.equals("pptx")) {
            return "Microsoft PowerPoint";
        } else if (ext.equals("doc") || ext.equals("docx")) {
            return "Microsoft Word";
        } else if (ext.equals("xls") || ext.equals("xlsx")) {
            return "Microsoft Excel";
        } else if (ext.equals("mp4") || ext.equals("mov") || ext.equals("avi")) {
            return "Video";
        }
        return ext.toUpperCase() + " File";
    }
}