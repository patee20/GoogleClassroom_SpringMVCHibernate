package com.spring.service;

import java.util.List;
import com.spring.dto.TopicDTO;

public interface TopicService {
    Integer createTopic(Integer courseId, String name);
    List<TopicDTO> getTopicsByCourseId(Integer courseId);
    void renameTopic(Integer topicId, String name);
    void deleteTopic(Integer topicId);
}