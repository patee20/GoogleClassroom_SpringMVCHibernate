package com.spring.dto;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class CommentDTO {

    private Integer id;
    private Integer userId;
    private String userName;
    private Integer courseId;
    private Integer announcementId;
    private Integer materialId;
    private String content;
    private String formattedDate;
    private String userProfileImage;
    private Integer assignmentId;
    private Integer targetStudentId;
}