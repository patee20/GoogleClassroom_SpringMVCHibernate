package com.spring.dto;

import java.time.LocalDateTime;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class StreamItemDTO {
    private String type; // "ANNOUNCEMENT" or "MATERIAL", "ASSIGNMENT"
    private LocalDateTime createdAt;
    private AnnouncementDTO announcement;
    private MaterialDTO material;
    private AssignmentDTO assignment;
}