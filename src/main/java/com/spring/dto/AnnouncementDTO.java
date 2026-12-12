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
public class AnnouncementDTO {

    private Integer id;
    private Integer courseId;
    private Integer userId;
    private String userName;
    private String title;
    private String content;
    private String formattedDate;
    private LocalDateTime createdAt;
    private List<CommentDTO> comments = new ArrayList<>();
    private List<AnnouncementAttachmentDTO> attachments = new ArrayList<>();
    private String userProfileImage;
}