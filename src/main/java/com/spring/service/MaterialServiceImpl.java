package com.spring.service;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;
import com.spring.dto.CommentDTO;
import com.spring.dto.MaterialDTO;
import com.spring.entity.CommentEntity;
import com.spring.entity.CourseEntity;
import com.spring.entity.MaterialEntity;
import com.spring.entity.TopicEntity;
import com.spring.entity.UserEntity;
import com.spring.enums.MaterialType;
import com.spring.mapper.CommentMapper;
import com.spring.mapper.MaterialMapper;
import com.spring.repository.CommentRepository;
import com.spring.repository.CourseRepository;
import com.spring.repository.MaterialRepository;
import com.spring.repository.TopicRepository;
import com.spring.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import java.util.Iterator;
import com.spring.entity.MaterialFileEntity;
@RequiredArgsConstructor
@Service
public class MaterialServiceImpl implements MaterialService {

    private final MaterialRepository materialRepo;
    private final TopicRepository topicRepo;
    private final CourseRepository courseRepo;
    private final CommentRepository commentRepo;
    private final UserRepository userRepo;
    private final CourseService courseService;

    private static final String MATERIAL_UPLOAD_DIR =
            System.getProperty("user.home") + File.separator + "classroom_uploads" + File.separator + "materials";

    @Transactional
    @Override
    public Integer createMaterial(Integer courseId, Integer userId, Integer topicId, String newTopicName,
                                  String title, String description, MultipartFile[] files, List<String> linkUrls) {
        CourseEntity course = courseRepo.getById(courseId);
        if (course == null) {
            throw new RuntimeException("Course not found!");
        }

        UserEntity creator = userRepo.getById(userId);
        if (creator == null) {
            throw new RuntimeException("User not found!");
        }

        MaterialEntity entity = new MaterialEntity();
        entity.setCourse(course);
        entity.setUser(creator);
        entity.setTitle(title.trim());
        entity.setDescription(description != null ? description.trim() : "");
        entity.setFilePath("");
        entity.setMaterialType(MaterialType.OTHER);

        applyTopic(entity, course, topicId, newTopicName);
        if (files != null) {
            for (int i = 0; i < files.length; i++) {
                if (files[i] != null && !files[i].isEmpty()) {
                    attachUploadedFile(entity, files[i]);
                }
            }
        }
        if (linkUrls != null) {
            for (int i = 0; i < linkUrls.size(); i++) {
                String url = linkUrls.get(i);
                if (url != null && !url.trim().isEmpty()) {
                    attachLinkUrl(entity, url);
                }
            }
        }
        syncPrimaryMaterialType(entity);
        return materialRepo.save(entity);
    }

    @Transactional
    @Override
    public void updateMaterial(Integer materialId, Integer courseId, Integer topicId, String newTopicName,
                               String title, String description, MultipartFile[] files, List<String> linkUrls,
                               List<Integer> removeFileIds) {
        MaterialEntity entity = materialRepo.getById(materialId);
        if (entity == null) {
            return;
        }

        CourseEntity course = courseRepo.getById(courseId);
        entity.setTitle(title.trim());
        entity.setDescription(description != null ? description.trim() : "");

        applyTopic(entity, course, topicId, newTopicName);

        if (removeFileIds != null && !removeFileIds.isEmpty()) {
            Iterator<MaterialFileEntity> it = entity.getFiles().iterator();
            while (it.hasNext()) {
                MaterialFileEntity f = it.next();
                if (removeFileIds.contains(f.getId())) {
                    it.remove();
                }
            }
        }
        if (files != null) {
            for (int i = 0; i < files.length; i++) {
                if (files[i] != null && !files[i].isEmpty()) {
                    attachUploadedFile(entity, files[i]);
                }
            }
        }
        if (linkUrls != null) {
            for (int i = 0; i < linkUrls.size(); i++) {
                String url = linkUrls.get(i);
                if (url != null && !url.trim().isEmpty()) {
                    attachLinkUrl(entity, url);
                }
            }
        }

        syncPrimaryMaterialType(entity);
        materialRepo.update(entity);
    }

    @Transactional(readOnly = true)
    @Override
    public List<MaterialDTO> getMaterialsByCourseId(Integer courseId) {
        List<MaterialDTO> list = MaterialMapper.toDTOList(materialRepo.getByCourseId(courseId));
        for (MaterialDTO dto : list) {
            dto.setComments(CommentMapper.toCommentDTOList(commentRepo.getByMaterialId(dto.getId())));
        }
        return list;
    }

    @Transactional(readOnly = true)
    @Override
    public MaterialDTO getMaterialById(Integer materialId) {
        return MaterialMapper.toDTO(materialRepo.getById(materialId));
    }

    @Transactional
    @Override
    public void deleteMaterial(Integer materialId) {
        materialRepo.delete(materialId);
    }

    @Transactional(readOnly = true)
    @Override
    public List<CommentDTO> getMaterialComments(Integer materialId) {
        return CommentMapper.toCommentDTOList(commentRepo.getByMaterialId(materialId));
    }

    @Transactional
    @Override
    public Integer addMaterialComment(Integer courseId, Integer materialId, Integer userId, String content) {
        CourseEntity course = courseRepo.getById(courseId);
        MaterialEntity material = materialRepo.getById(materialId);
        UserEntity user = userRepo.getById(userId);
        if (course == null || material == null || user == null) {
            throw new RuntimeException("Unable to post comment!");
        }

        CommentEntity entity = new CommentEntity();
        entity.setCourse(course);
        entity.setMaterial(material);
        entity.setUser(user);
        entity.setContent(content.trim());
        return commentRepo.saveComment(entity);
    }

    @Transactional
    @Override
    public void deleteMaterialComment(Integer commentId, Integer userId) {
        CommentEntity entity = commentRepo.getById(commentId);
        if (entity != null) {
            boolean isAuthor = entity.getUser().getId().equals(userId);
            boolean isTeacher = courseService.isTeacher(entity.getCourse().getId(), userId);
            if (isAuthor || isTeacher) {
                commentRepo.deleteComment(commentId);
            }
        }
    }

    private void applyTopic(MaterialEntity entity, CourseEntity course, Integer topicId, String newTopicName) {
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

    private void attachUploadedFile(MaterialEntity entity, MultipartFile file) {
        File dir = new File(MATERIAL_UPLOAD_DIR);
        if (!dir.exists()) {
            dir.mkdirs();
        }
        String originalName = file.getOriginalFilename();
        String storedName = UUID.randomUUID().toString() + "_" + originalName;
        File dest = new File(dir, storedName);
        try {
            file.transferTo(dest);
        } catch (IOException e) {
            throw new RuntimeException("Failed to upload material file!", e);
        }

        MaterialFileEntity fileEntity = new MaterialFileEntity();
        fileEntity.setMaterial(entity);
        fileEntity.setFileName(originalName);
        fileEntity.setFilePath(dest.getAbsolutePath());
        fileEntity.setFileType(resolveFileMaterialType(originalName).name());
        entity.getFiles().add(fileEntity);
    }

    private void attachLinkUrl(MaterialEntity entity, String linkUrl) {
        String url = linkUrl.trim();
        if (!url.startsWith("http://") && !url.startsWith("https://")) {
            url = "https://" + url;
        }
        String lowerUrl = url.toLowerCase();
        boolean isYt = lowerUrl.contains("youtube.com") || lowerUrl.contains("youtu.be");

        MaterialFileEntity fileEntity = new MaterialFileEntity();
        fileEntity.setMaterial(entity);
        fileEntity.setFileName(url.length() > 255 ? url.substring(0, 255) : url);
        fileEntity.setFilePath(url);
        fileEntity.setFileType(isYt ? MaterialType.VIDEO.name() : MaterialType.LINK.name());
        entity.getFiles().add(fileEntity);
    }

    private void syncPrimaryMaterialType(MaterialEntity entity) {
        if (entity.getFiles() != null && !entity.getFiles().isEmpty()) {
            MaterialFileEntity first = entity.getFiles().get(0);
            String path = first.getFilePath();
            if (path != null && (path.startsWith("http://") || path.startsWith("https://"))) {
                String lower = path.toLowerCase();
                entity.setMaterialType((lower.contains("youtube.com") || lower.contains("youtu.be"))
                        ? MaterialType.VIDEO : MaterialType.LINK);
            } else {
                entity.setMaterialType(resolveFileMaterialType(first.getFileName()));
            }
        } else {
            entity.setMaterialType(MaterialType.OTHER);
        }
    }

    private MaterialType resolveFileMaterialType(String fileName) {
        if (fileName == null || !fileName.contains(".")) {
            return MaterialType.OTHER;
        }
        String ext = fileName.substring(fileName.lastIndexOf('.') + 1).toLowerCase();
        if (ext.equals("pdf")) {
            return MaterialType.PDF;
        } else if (ext.equals("mp4") || ext.equals("mov") || ext.equals("avi") || ext.equals("mkv") || ext.equals("webm")) {
            return MaterialType.VIDEO;
        } else if (ext.equals("doc") || ext.equals("docx") || ext.equals("ppt") || ext.equals("pptx")
                || ext.equals("xls") || ext.equals("xlsx") || ext.equals("txt")) {
            return MaterialType.DOCUMENT;
        }
        return MaterialType.OTHER;
    }
}