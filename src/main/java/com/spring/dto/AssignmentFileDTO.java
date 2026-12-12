package com.spring.dto;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class AssignmentFileDTO {
    private Integer id;
    private String fileName;
    private String filePath;
    private String fileType;
    private boolean link;
}