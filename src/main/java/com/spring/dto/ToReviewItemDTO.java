package com.spring.dto;

import java.time.LocalDateTime;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class ToReviewItemDTO {
    private Integer assignmentId;
    private Integer courseId;
    private String courseName;
    private String courseSection;
    private String title;
    private String formattedDueDate;
    private LocalDateTime dueDate;
    private int turnedInCount;   // SUBMITTED ဖြစ်ပြီး အမှတ်မပေးရသေးသူ အရေအတွက်
    private int assignedCount;   // မတင်ရသေးသူ အရေအတွက်
    private int gradedCount;     // RETURNED (အမှတ်ပေးပြီးသူ) အရေအတွက်
}