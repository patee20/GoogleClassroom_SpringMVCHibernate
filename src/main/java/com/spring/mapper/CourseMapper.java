package com.spring.mapper;

import java.util.ArrayList;
import java.util.List;
import com.spring.dto.CourseDTO;
import com.spring.entity.CourseEntity;

public class CourseMapper {

    public static CourseDTO toCourseDTO(CourseEntity entity) {
        if (entity == null) {
            return null;
        }
        CourseDTO dto = new CourseDTO();
        dto.setId(entity.getId());
        dto.setName(entity.getName());
        dto.setDescription(entity.getDescription());
        dto.setClassCode(entity.getClassCode());
        dto.setSection(entity.getSection());
        dto.setCreatedAt(entity.getCreatedAt());
        dto.setArchived(entity.isArchived());

        if (entity.getTeacher() != null) {
            dto.setTeacherId(entity.getTeacher().getId());
            dto.setTeacherName(entity.getTeacher().getName());
            dto.setTeacherProfileImage(entity.getTeacher().getProfileImage());
        }
        return dto;
    }

    public static List<CourseDTO> toCourseDTOList(List<CourseEntity> entityList) {
        List<CourseDTO> dtoList = new ArrayList<>();
        if (entityList != null) {
            for (CourseEntity entity : entityList) {
                dtoList.add(toCourseDTO(entity));
            }
        }
        return dtoList;
    }
}