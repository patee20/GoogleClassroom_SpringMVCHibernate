package com.spring.dto;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class CalendarItemDTO {

    private Integer assignmentId;
    private String title;
    private String courseName;
    private String dueTime;
    private boolean teacher;
}