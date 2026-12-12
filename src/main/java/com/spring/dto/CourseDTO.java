package com.spring.dto;

import java.time.LocalDateTime;
import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class CourseDTO {

    private Integer id;
    private Integer teacherId;
    private String teacherName;
    private String name;
    private String description;
    private String classCode;
    private String section;
    private LocalDateTime createdAt;
    private boolean archived;
    private String teacherProfileImage;
}