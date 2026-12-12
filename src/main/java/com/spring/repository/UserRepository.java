package com.spring.repository;

import java.util.List;
import com.spring.entity.UserEntity;

public interface UserRepository {

    Integer saveUser(UserEntity entity);

    UserEntity getById(Integer id);

    UserEntity getByEmail(String email);

    List<UserEntity> getAllUsers();

    void updateUser(UserEntity entity);

    void deleteUser(Integer id);
}