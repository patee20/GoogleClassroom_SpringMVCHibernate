package com.spring.mapper;

import java.util.ArrayList;
import java.util.List;
import com.spring.dto.UserDTO;
import com.spring.entity.UserEntity;

public class UserMapper {

    public static UserEntity toUserEntity(UserDTO dto) {
        if (dto == null) {
            return null;
        }
        UserEntity entity = new UserEntity();
        entity.setId(dto.getId());
        entity.setName(dto.getName());
        entity.setEmail(dto.getEmail());
        entity.setPassword(dto.getPassword());
        entity.setRole(dto.getRole());
        entity.setProfileImage(dto.getProfileImage());
        return entity;
    }

    public static UserDTO toUserDTO(UserEntity entity) {
        if (entity == null) {
            return null;
        }
        UserDTO dto = new UserDTO();
        dto.setId(entity.getId());
        dto.setName(entity.getName());
        dto.setEmail(entity.getEmail());
        dto.setPassword(entity.getPassword());
        dto.setRole(entity.getRole());
        dto.setProfileImage(entity.getProfileImage());
        return dto;
    }

    public static List<UserDTO> toUserDTOList(List<UserEntity> entityList) {
        List<UserDTO> dtoList = new ArrayList<>();
        if (entityList != null) {
            for (UserEntity entity : entityList) {
                dtoList.add(toUserDTO(entity));
            }
        }
        return dtoList;
    }
}