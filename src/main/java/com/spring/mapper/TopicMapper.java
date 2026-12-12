package com.spring.mapper;

import java.util.ArrayList;
import java.util.List;
import com.spring.dto.TopicDTO;
import com.spring.entity.TopicEntity;

public class TopicMapper {

    public static TopicDTO toDTO(TopicEntity entity) {
        if (entity == null) {
            return null;
        }
        TopicDTO dto = new TopicDTO();
        dto.setId(entity.getId());
        dto.setName(entity.getName());
        if (entity.getCourse() != null) {
            dto.setCourseId(entity.getCourse().getId());
        }
        return dto;
    }

    public static List<TopicDTO> toDTOList(List<TopicEntity> list) {
        List<TopicDTO> result = new ArrayList<>();
        if (list != null) {
            for (int i = 0; i < list.size(); i++) {
                result.add(toDTO(list.get(i)));
            }
        }
        return result;
    }
}