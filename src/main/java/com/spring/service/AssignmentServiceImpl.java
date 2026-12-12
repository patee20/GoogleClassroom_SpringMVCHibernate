package com.spring.service;

import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;
import com.spring.dto.AssignmentDTO;
import com.spring.dto.CommentDTO;
import com.spring.entity.AssignmentEntity;
import com.spring.entity.AssignmentFileEntity;
import com.spring.entity.CommentEntity;
import com.spring.entity.CourseEntity;
import com.spring.entity.TopicEntity;
import com.spring.entity.UserEntity;
import com.spring.mapper.AssignmentMapper;
import com.spring.mapper.CommentMapper;
import com.spring.repository.AssignmentRepository;
import com.spring.repository.CommentRepository;
import com.spring.repository.CourseRepository;
import com.spring.repository.TopicRepository;
import com.spring.repository.UserRepository;

import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
public class AssignmentServiceImpl implements AssignmentService {

    private final AssignmentRepository assignmentRepo;
    private final TopicRepository topicRepo;
    private final CourseRepository courseRepo;
    private final CommentRepository commentRepo;
    private final UserRepository userRepo;
    private final CourseService courseService;

    private static final String ASSIGNMENT_UPLOAD_DIR =
            System.getProperty("user.home") + File.separator + "classroom_uploads" + File.separator + "assignments";

    @Transactional
    @Override
    public Integer createAssignment(Integer courseId, Integer teacherId, Integer topicId, String newTopicName,
                                    String title, String description, String dueDateStr,
                                    Integer maxPoints, MultipartFile[] files, List<String> linkUrls) {
        CourseEntity course = courseRepo.getById(courseId);
        if (course == null) {
            throw new RuntimeException("Course not found!");
        }
        UserEntity teacher = userRepo.getById(teacherId);
        if (teacher == null) {
            throw new RuntimeException("Teacher not found!");
        }
        AssignmentEntity entity = new AssignmentEntity();
        entity.setCourse(course);
        entity.setTeacher(teacher);
        entity.setTitle(title.trim());
        entity.setDescription(description != null ? description.trim() : "");
        entity.setPoints(BigDecimal.valueOf(maxPoints != null ? maxPoints : 100));

        if (dueDateStr != null && !dueDateStr.trim().isEmpty()) {
            entity.setDueDate(LocalDateTime.parse(dueDateStr.trim()));
        }
        applyTopic(entity, course, topicId, newTopicName);

        if (files != null) {
            for (int i = 0; i < files.length; i++) {
                if (files[i] != null && !files[i].isEmpty()) {
                    attachUploadedFile(entity, files[i]);
                }}}
        if (linkUrls != null) {
            for (int i = 0; i < linkUrls.size(); i++) {
                String url = linkUrls.get(i);
                if (url != null && !url.trim().isEmpty()) {
                    attachLinkUrl(entity, url);
                }}}
        return assignmentRepo.save(entity);
    }

    @Transactional
    @Override
    public void updateAssignment(Integer assignmentId, Integer courseId, Integer topicId, String newTopicName,
                                 String title, String description, String dueDateStr,
                                 Integer maxPoints, MultipartFile[] files, List<String> linkUrls,
                                 List<Integer> removeFileIds) {
        AssignmentEntity entity = assignmentRepo.getById(assignmentId);
        if (entity == null) {
            return;
        }
        CourseEntity course = courseRepo.getById(courseId);
        entity.setTitle(title.trim());
        entity.setDescription(description != null ? description.trim() : "");
        entity.setPoints(BigDecimal.valueOf(maxPoints != null ? maxPoints : 100));

        if (dueDateStr != null && !dueDateStr.trim().isEmpty()) {
            entity.setDueDate(LocalDateTime.parse(dueDateStr.trim()));
        } else {
            entity.setDueDate(null);
        }
        applyTopic(entity, course, topicId, newTopicName);

        if (removeFileIds != null && !removeFileIds.isEmpty()) {
            Iterator<AssignmentFileEntity> it = entity.getFiles().iterator();
            while (it.hasNext()) {
                AssignmentFileEntity f = it.next();
                if (removeFileIds.contains(f.getId())) {
                    it.remove();
                }}}
        if (files != null) {
            for (int i = 0; i < files.length; i++) {
                if (files[i] != null && !files[i].isEmpty()) {
                    attachUploadedFile(entity, files[i]);
                }}}
        if (linkUrls != null) {
            for (int i = 0; i < linkUrls.size(); i++) {
                String url = linkUrls.get(i);
                if (url != null && !url.trim().isEmpty()) {
                    attachLinkUrl(entity, url);
                }}}
        assignmentRepo.update(entity);
    }

    @Transactional(readOnly = true)
    @Override
    public List<AssignmentDTO> getAssignmentsByCourseId(Integer courseId) {
        List<AssignmentDTO> list = AssignmentMapper.toDTOList(assignmentRepo.getByCourseId(courseId));
        for (AssignmentDTO dto : list) {
            dto.setComments(CommentMapper.toCommentDTOList(commentRepo.getByAssignmentId(dto.getId())));
        }
        return list;
    }

    @Transactional(readOnly = true)
    @Override
    public AssignmentDTO getAssignmentById(Integer assignmentId) {
        return AssignmentMapper.toDTO(assignmentRepo.getById(assignmentId));
    }

    @Transactional
    @Override
    public void deleteAssignment(Integer assignmentId) {
        assignmentRepo.delete(assignmentId);
    }

    private void applyTopic(AssignmentEntity entity, CourseEntity course, Integer topicId, String newTopicName) {
        if (newTopicName != null && !newTopicName.trim().isEmpty()) {
            TopicEntity newTopic = new TopicEntity();
            newTopic.setCourse(course);
            newTopic.setName(newTopicName.trim());
            topicRepo.save(newTopic);
            entity.setTopic(newTopic);
        } else if (topicId != null && topicId > 0) {
            entity.setTopic(topicRepo.getById(topicId));
        } else {
            entity.setTopic(null);
        }
    }
    
    @Transactional(readOnly = true)
    @Override
    public List<CommentDTO> getCommentsByAssignmentId(Integer assignmentId) {
        List<CommentEntity> entities = commentRepo.getByAssignmentId(assignmentId);
        List<CommentDTO> dtoList = new ArrayList<>();
        for (CommentEntity entity : entities) {
            dtoList.add(CommentMapper.toCommentDTO(entity));
        }
        return dtoList;
    }

    @Transactional
    @Override
    public void addComment(Integer assignmentId, Integer courseId, Integer userId, String content) {
        AssignmentEntity assignment = assignmentRepo.getById(assignmentId);
        CourseEntity course = courseRepo.getById(courseId);
        UserEntity user = userRepo.getById(userId);

        if (assignment != null && course != null && user != null) {
            CommentEntity comment = new CommentEntity();
            comment.setAssignment(assignment);
            comment.setCourse(course);
            comment.setUser(user);
            comment.setContent(content);
            commentRepo.saveComment(comment);
        }
    }

    @Transactional
    @Override
    public void deleteComment(Integer commentId, Integer userId) {
        CommentEntity entity = commentRepo.getById(commentId);
        if (entity != null) {
            boolean isAuthor = entity.getUser().getId().equals(userId);
            boolean isTeacher = courseService.isTeacher(entity.getCourse().getId(), userId);
            if (isAuthor || isTeacher) {
                commentRepo.deleteComment(commentId);
            }
        }
    }

    private void attachUploadedFile(AssignmentEntity entity, MultipartFile file) {
        File dir = new File(ASSIGNMENT_UPLOAD_DIR);
        if (!dir.exists()) {
            dir.mkdirs();
        }
        String originalName = file.getOriginalFilename();
        String storedName = UUID.randomUUID().toString() + "_" + originalName;
        File dest = new File(dir, storedName);
        try {
            file.transferTo(dest);
        } catch (IOException e) {
            throw new RuntimeException("Failed to upload assignment file!", e);
        }

        AssignmentFileEntity fileEntity = new AssignmentFileEntity();
        fileEntity.setAssignment(entity);
        fileEntity.setFileName(originalName);
        fileEntity.setFilePath(dest.getAbsolutePath());
        entity.getFiles().add(fileEntity);
    }

    private void attachLinkUrl(AssignmentEntity entity, String linkUrl) {
        String url = linkUrl.trim();
        if (!url.startsWith("http://") && !url.startsWith("https://")) {
            url = "https://" + url;
        }

        AssignmentFileEntity fileEntity = new AssignmentFileEntity();
        fileEntity.setAssignment(entity);
        fileEntity.setFileName(url.length() > 200 ? url.substring(0, 200) : url);
        fileEntity.setFilePath(url);
        entity.getFiles().add(fileEntity);
    }
    
    @Transactional(readOnly = true)
    @Override
    public List<CommentDTO> getPrivateComments(Integer assignmentId, Integer studentId) {
        List<CommentEntity> entities = commentRepo.getPrivateComments(assignmentId, studentId);
        return CommentMapper.toCommentDTOList(entities);
    }

    @Transactional(readOnly = true)
    @Override
    public Map<Integer, List<CommentDTO>> getPrivateCommentsMapByAssignmentId(Integer assignmentId) {
        List<CommentEntity> entities = commentRepo.getAllPrivateCommentsByAssignmentId(assignmentId);
        Map<Integer, List<CommentDTO>> resultMap = new HashMap<>();

        for (int i = 0; i < entities.size(); i++) {
            CommentEntity entity = entities.get(i);
            Integer studId = entity.getTargetStudent().getId();
            List<CommentDTO> list = resultMap.get(studId);
            if (list == null) {
                list = new ArrayList<>();
                resultMap.put(studId, list);
            }
            list.add(CommentMapper.toCommentDTO(entity));
        }
        return resultMap;
    }

    @Transactional
    @Override
    public void addPrivateComment(Integer assignmentId, Integer courseId, Integer senderId, Integer targetStudentId, String content) {
        AssignmentEntity assignment = assignmentRepo.getById(assignmentId);
        CourseEntity course = courseRepo.getById(courseId);
        UserEntity sender = userRepo.getById(senderId);
        UserEntity targetStudent = userRepo.getById(targetStudentId);

        if (assignment == null || course == null || sender == null || targetStudent == null) {
            return;
        }

        CommentEntity entity = new CommentEntity();
        entity.setAssignment(assignment);
        entity.setCourse(course);
        entity.setUser(sender);
        entity.setTargetStudent(targetStudent);
        entity.setContent(content);
        commentRepo.saveComment(entity);
    }
}