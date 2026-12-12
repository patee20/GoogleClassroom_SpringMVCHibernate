package com.spring.dto;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class MaterialDTO {
    private Integer id;
    private Integer courseId;
    private Integer topicId;
    private String topicName;
    private String userName;
    private String title;
    private String description;
    private String filePath;
    private String fileName;
    private String fileType;
    private String formattedDate;
    private LocalDateTime createdAt;
    private List<CommentDTO> comments = new ArrayList<>();
    private List<MaterialFileDTO> files = new ArrayList<>();
}