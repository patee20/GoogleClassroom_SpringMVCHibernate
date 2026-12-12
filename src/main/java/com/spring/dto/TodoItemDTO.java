package com.spring.dto;

import java.time.LocalDateTime;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class TodoItemDTO {
    private Integer assignmentId;
    private Integer courseId;
    private String courseName;
    private String courseSection;
    private String title;
    private String formattedDueDate;
    private LocalDateTime dueDate;
    private Integer maxPoints;
    private String statusLabel;   // "Assigned", "Missing", "Turned in", "Turned in late", "Graded"
    private String scoreDisplay;  // ဥပမာ "85" (အမှတ်ပေးပြီးရင် ပြရန်)
    private boolean late;         // နောက်ကျမှ တင်ထားခြင်း ဟုတ်/မဟုတ်
}