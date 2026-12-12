package com.spring.dto;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class TopicDTO {
    private Integer id;
    private Integer courseId;
    private String name;
}