package com.spring.service;

import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.spring.dto.TopicDTO;
import com.spring.entity.CourseEntity;
import com.spring.entity.TopicEntity;
import com.spring.mapper.TopicMapper;
import com.spring.repository.CourseRepository;
import com.spring.repository.TopicRepository;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
public class TopicServiceImpl implements TopicService {

    private final TopicRepository topicRepo;
    private final CourseRepository courseRepo;

    @Transactional
    @Override
    public Integer createTopic(Integer courseId, String name) {
        CourseEntity course = courseRepo.getById(courseId);
        if (course == null) {
            throw new RuntimeException("Course not found!");
        }
        TopicEntity entity = new TopicEntity();
        entity.setCourse(course);
        entity.setName(name.trim());
        return topicRepo.save(entity);
    }

    @Transactional(readOnly = true)
    @Override
    public List<TopicDTO> getTopicsByCourseId(Integer courseId) {
        return TopicMapper.toDTOList(topicRepo.getByCourseId(courseId));
    }

    @Transactional
    @Override
    public void renameTopic(Integer topicId, String name) {
        TopicEntity entity = topicRepo.getById(topicId);
        if (entity != null && name != null && !name.trim().isEmpty()) {
            entity.setName(name.trim());
            topicRepo.update(entity);
        }
    }

    @Transactional
    @Override
    public void deleteTopic(Integer topicId) {
        topicRepo.delete(topicId);
    }
}