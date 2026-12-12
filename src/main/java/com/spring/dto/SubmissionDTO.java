package com.spring.dto;

import java.util.ArrayList;
import java.util.List;
import com.spring.enums.SubmissionStatus;
import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class SubmissionDTO {
    private Integer id;
    private Integer assignmentId;
    private Integer studentId;
    private String studentName;
    private String studentEmail;
    private String content;
    private SubmissionStatus status;
    private String formattedSubmittedAt;
    private String scoreDisplay;
    private String feedback;
    private List<SubmissionFileDTO> files = new ArrayList<>();
    private boolean late;
    private String studentProfileImage;
}