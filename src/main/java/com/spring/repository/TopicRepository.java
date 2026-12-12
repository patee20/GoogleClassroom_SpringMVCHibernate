package com.spring.repository;

import java.util.List;
import com.spring.entity.TopicEntity;

public interface TopicRepository {
    Integer save(TopicEntity entity);
    TopicEntity getById(Integer id);
    List<TopicEntity> getByCourseId(Integer courseId);
    void update(TopicEntity entity);
    void delete(Integer id);
}