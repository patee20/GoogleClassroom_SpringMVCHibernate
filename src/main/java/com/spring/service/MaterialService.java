package com.spring.service;

import java.util.List;
import org.springframework.web.multipart.MultipartFile;
import com.spring.dto.CommentDTO;
import com.spring.dto.MaterialDTO;

public interface MaterialService {

	Integer createMaterial(Integer courseId, Integer userId, Integer topicId, String newTopicName,
                           String title, String description, MultipartFile[] files, List<String> linkUrls);

    void updateMaterial(Integer materialId, Integer courseId, Integer topicId, String newTopicName,
                        String title, String description, MultipartFile[] files, List<String> linkUrls,
                        List<Integer> removeFileIds);
    List<MaterialDTO> getMaterialsByCourseId(Integer courseId);
    MaterialDTO getMaterialById(Integer materialId);
    void deleteMaterial(Integer materialId);

    List<CommentDTO> getMaterialComments(Integer materialId);
    Integer addMaterialComment(Integer courseId, Integer materialId, Integer userId, String content);
    void deleteMaterialComment(Integer commentId, Integer userId);
}