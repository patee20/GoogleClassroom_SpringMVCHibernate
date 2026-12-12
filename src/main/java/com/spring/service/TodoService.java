package com.spring.service;

import java.util.List;
import java.util.Map;

import com.spring.dto.ToReviewItemDTO;
import com.spring.dto.TodoItemDTO;

public interface TodoService {

    Map<String, List<TodoItemDTO>> getStudentTodoLists(Integer studentId, Integer filterCourseId);

    Map<String, List<ToReviewItemDTO>> getTeacherReviewLists(Integer teacherId, Integer filterCourseId);

    List<TodoItemDTO> getRecentlyDueForDashboard(Integer userId);

    List<TodoItemDTO> getUpcomingByCourse(Integer courseId, Integer userId, boolean isTeacher);
    
    void toggleReviewed(Integer assignmentId, Integer teacherId);
}