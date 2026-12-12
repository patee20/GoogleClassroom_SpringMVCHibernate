package com.spring.repository;

import java.util.List;
import com.spring.entity.MaterialEntity;

public interface MaterialRepository {
    Integer save(MaterialEntity entity);
    MaterialEntity getById(Integer id);
    List<MaterialEntity> getByCourseId(Integer courseId);
    void update(MaterialEntity entity);
    void delete(Integer id);
}