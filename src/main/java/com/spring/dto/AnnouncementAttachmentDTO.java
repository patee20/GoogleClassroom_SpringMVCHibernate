package com.spring.dto;

import com.spring.enums.AttachmentType;
import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class AnnouncementAttachmentDTO {

    private Integer id;
    private Integer announcementId;
    private AttachmentType attachmentType;
    private String title;
    private String filePath;
    private String fileType;
}