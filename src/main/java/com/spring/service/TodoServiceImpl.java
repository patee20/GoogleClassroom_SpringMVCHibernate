package com.spring.service;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.spring.dto.AssignmentDTO;
import com.spring.dto.CourseDTO;
import com.spring.dto.SubmissionDTO;
import com.spring.dto.ToReviewItemDTO;
import com.spring.dto.TodoItemDTO;
import com.spring.entity.AssignmentEntity;
import com.spring.entity.SubmissionEntity;
import com.spring.enums.SubmissionStatus;
import com.spring.mapper.AssignmentMapper;
import com.spring.mapper.SubmissionMapper;
import com.spring.repository.AssignmentRepository;
import com.spring.repository.SubmissionRepository;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
public class TodoServiceImpl implements TodoService {

    private final CourseService courseService;
    private final AssignmentRepository assignmentRepo;
    private final SubmissionRepository submissionRepo;

    @Transactional(readOnly = true)
    @Override
    public Map<String, List<TodoItemDTO>> getStudentTodoLists(Integer studentId, Integer filterCourseId) {
        List<TodoItemDTO> assignedList = new ArrayList<>();
        List<TodoItemDTO> missingList = new ArrayList<>();
        List<TodoItemDTO> doneList = new ArrayList<>();

        List<CourseDTO> enrolledCourses = courseService.getEnrolledCourses(studentId);
        LocalDateTime now = LocalDateTime.now();

        for (int i = 0; i < enrolledCourses.size(); i++) {
            CourseDTO course = enrolledCourses.get(i);

            if (filterCourseId != null && !course.getId().equals(filterCourseId)) {
                continue;
            }
            List<AssignmentEntity> assignments = assignmentRepo.getByCourseId(course.getId());
            for (int j = 0; j < assignments.size(); j++) {
                AssignmentEntity asg = assignments.get(j);
                AssignmentDTO asgDto = AssignmentMapper.toDTO(asg);
                SubmissionEntity sub = submissionRepo.getByAssignmentAndStudent(asg.getId(), studentId);

                TodoItemDTO item = new TodoItemDTO();
                item.setAssignmentId(asg.getId());
                item.setCourseId(course.getId());
                item.setCourseName(course.getName());
                item.setCourseSection(course.getSection());
                item.setTitle(asgDto.getTitle());
                item.setFormattedDueDate(asgDto.getFormattedDueDate());
                item.setDueDate(asg.getDueDate());
                item.setMaxPoints(asgDto.getMaxPoints());

                boolean isTurnedIn = sub != null
                        && (sub.getStatus() == SubmissionStatus.SUBMITTED
                            || sub.getStatus() == SubmissionStatus.RETURNED);

                if (isTurnedIn) {
                    SubmissionDTO subDto = SubmissionMapper.toDTO(sub);
                    boolean isLate = asg.getDueDate() != null
                            && sub.getSubmittedAt() != null
                            && sub.getSubmittedAt().isAfter(asg.getDueDate());
                    item.setLate(isLate);

                    if (sub.getStatus() == SubmissionStatus.RETURNED) {
                        item.setStatusLabel("Graded");
                        item.setScoreDisplay(subDto.getScoreDisplay());
                    } else if (isLate) {
                        item.setStatusLabel("Turned in late");
                    } else {
                        item.setStatusLabel("Turned in");
                    }
                    doneList.add(item);

                } else if (asg.getDueDate() != null && asg.getDueDate().isBefore(now)) {
                    item.setStatusLabel("Missing");
                    missingList.add(item);

                } else {
                    item.setStatusLabel("Assigned");
                    assignedList.add(item);
                }
            }
        }

        Collections.sort(assignedList, new Comparator<TodoItemDTO>() {
            @Override
            public int compare(TodoItemDTO a, TodoItemDTO b) {
                if (a.getDueDate() == null && b.getDueDate() == null) return 0;
                if (a.getDueDate() == null) return 1;
                if (b.getDueDate() == null) return -1;
                return a.getDueDate().compareTo(b.getDueDate());
            }
        });

        Comparator<TodoItemDTO> latestFirst = new Comparator<TodoItemDTO>() {
            @Override
            public int compare(TodoItemDTO a, TodoItemDTO b) {
                if (a.getDueDate() == null && b.getDueDate() == null) return 0;
                if (a.getDueDate() == null) return 1;
                if (b.getDueDate() == null) return -1;
                return b.getDueDate().compareTo(a.getDueDate());
            }
        };
        Collections.sort(missingList, latestFirst);
        Collections.sort(doneList, latestFirst);

        Map<String, List<TodoItemDTO>> result = new HashMap<>();
        result.put("assigned", assignedList);
        result.put("missing", missingList);
        result.put("done", doneList);
        return result;
    }
    
    @Transactional(readOnly = true)
    @Override
    public Map<String, List<ToReviewItemDTO>> getTeacherReviewLists(Integer teacherId, Integer filterCourseId) {
        List<ToReviewItemDTO> toReviewList = new ArrayList<>();
        List<ToReviewItemDTO> reviewedList = new ArrayList<>();

        List<CourseDTO> teachingCourses = courseService.getTeachingCourses(teacherId);

        for (int i = 0; i < teachingCourses.size(); i++) {
            CourseDTO course = teachingCourses.get(i);

            if (filterCourseId != null && !course.getId().equals(filterCourseId)) {
                continue;
            }

            int totalStudents = courseService.getActiveStudents(course.getId()).size();
            List<AssignmentEntity> assignments = assignmentRepo.getByCourseId(course.getId());

            for (int j = 0; j < assignments.size(); j++) {
                AssignmentEntity asg = assignments.get(j);
                AssignmentDTO asgDto = AssignmentMapper.toDTO(asg);
                List<SubmissionEntity> submissions = submissionRepo.getByAssignmentId(asg.getId());

                int turnedIn = 0;
                int graded = 0;
                for (int k = 0; k < submissions.size(); k++) {
                    SubmissionStatus status = submissions.get(k).getStatus();
                    if (status == SubmissionStatus.SUBMITTED) {
                        turnedIn++;
                    } else if (status == SubmissionStatus.RETURNED) {
                        graded++;
                    }
                }
                int assigned = totalStudents - turnedIn - graded;
                if (assigned < 0) {
                    assigned = 0;
                }
                ToReviewItemDTO item = new ToReviewItemDTO();
                item.setAssignmentId(asg.getId());
                item.setCourseId(course.getId());
                item.setCourseName(course.getName());
                item.setCourseSection(course.getSection());
                item.setTitle(asgDto.getTitle());
                item.setFormattedDueDate(asgDto.getFormattedDueDate());
                item.setDueDate(asg.getDueDate());
                item.setTurnedInCount(turnedIn);
                item.setAssignedCount(assigned);
                item.setGradedCount(graded);

                boolean allGraded = totalStudents > 0 && turnedIn == 0 && graded >= totalStudents;

                if (asg.isReviewed() || allGraded) {
                    reviewedList.add(item);
                } else {
                    toReviewList.add(item);
                }
            }
        }

        Comparator<ToReviewItemDTO> dueDateComparator = new Comparator<ToReviewItemDTO>() {
            @Override
            public int compare(ToReviewItemDTO a, ToReviewItemDTO b) {
                if (a.getDueDate() == null && b.getDueDate() == null) return 0;
                if (a.getDueDate() == null) return 1;
                if (b.getDueDate() == null) return -1;
                return a.getDueDate().compareTo(b.getDueDate());
            }
        };
        Collections.sort(toReviewList, dueDateComparator);
        Collections.sort(reviewedList, dueDateComparator);

        Map<String, List<ToReviewItemDTO>> result = new HashMap<>();
        result.put("toReview", toReviewList);
        result.put("reviewed", reviewedList);
        return result;
    }

    @Transactional(readOnly = true)
    @Override
    public List<TodoItemDTO> getRecentlyDueForDashboard(Integer userId) {
        List<TodoItemDTO> dueList = new ArrayList<>();
        LocalDateTime now = LocalDateTime.now();
        LocalDateTime sevenDaysAgo = now.minusDays(7);
        LocalDateTime sevenDaysLater = now.plusDays(7);

        List<CourseDTO> enrolledCourses = courseService.getEnrolledCourses(userId);
        for (int i = 0; i < enrolledCourses.size(); i++) {
            CourseDTO course = enrolledCourses.get(i);
            List<AssignmentEntity> assignments = assignmentRepo.getByCourseId(course.getId());

            for (int j = 0; j < assignments.size(); j++) {
                AssignmentEntity asg = assignments.get(j);
                if (asg.getDueDate() == null
                        || asg.getDueDate().isBefore(sevenDaysAgo)
                        || asg.getDueDate().isAfter(sevenDaysLater)) {
                    continue;
                }
                SubmissionEntity sub = submissionRepo.getByAssignmentAndStudent(asg.getId(), userId);
                boolean isTurnedIn = sub != null
                        && (sub.getStatus() == SubmissionStatus.SUBMITTED
                            || sub.getStatus() == SubmissionStatus.RETURNED);
                if (isTurnedIn) {
                    continue;
                }

                AssignmentDTO asgDto = AssignmentMapper.toDTO(asg);
                TodoItemDTO item = new TodoItemDTO();
                item.setAssignmentId(asg.getId());
                item.setCourseId(course.getId());
                item.setCourseName(course.getName());
                item.setTitle(asgDto.getTitle());
                item.setFormattedDueDate(asgDto.getFormattedDueDate());
                item.setDueDate(asg.getDueDate());
                item.setStatusLabel(asg.getDueDate().isBefore(now) ? "Missing" : "Due");
                dueList.add(item);
            }
        }

        List<CourseDTO> teachingCourses = courseService.getTeachingCourses(userId);
        for (int i = 0; i < teachingCourses.size(); i++) {
            CourseDTO course = teachingCourses.get(i);
            List<AssignmentEntity> assignments = assignmentRepo.getByCourseId(course.getId());

            for (int j = 0; j < assignments.size(); j++) {
                AssignmentEntity asg = assignments.get(j);
                if (asg.getDueDate() == null
                        || asg.getDueDate().isBefore(now)
                        || asg.getDueDate().isAfter(sevenDaysLater)) {
                    continue;
                }
                AssignmentDTO asgDto = AssignmentMapper.toDTO(asg);
                TodoItemDTO item = new TodoItemDTO();
                item.setAssignmentId(asg.getId());
                item.setCourseId(course.getId());
                item.setCourseName(course.getName());
                item.setTitle(asgDto.getTitle());
                item.setFormattedDueDate(asgDto.getFormattedDueDate());
                item.setDueDate(asg.getDueDate());
                item.setStatusLabel("Teaching");
                dueList.add(item);
            }
        }

        Collections.sort(dueList, new Comparator<TodoItemDTO>() {
            @Override
            public int compare(TodoItemDTO a, TodoItemDTO b) {
                return a.getDueDate().compareTo(b.getDueDate());
            }
        });
        if (dueList.size() > 4) {
            return new ArrayList<>(dueList.subList(0, 4));
        }
        return dueList;
    }

    @Transactional(readOnly = true)
    @Override
    public List<TodoItemDTO> getUpcomingByCourse(Integer courseId, Integer userId, boolean isTeacher) {
        List<TodoItemDTO> upcoming = new ArrayList<>();
        LocalDateTime now = LocalDateTime.now();

        List<AssignmentEntity> assignments = assignmentRepo.getByCourseId(courseId);
        for (int i = 0; i < assignments.size(); i++) {
            AssignmentEntity asg = assignments.get(i);
            if (asg.getDueDate() == null || asg.getDueDate().isBefore(now)) {
                continue;
            }
            if (!isTeacher) {
                SubmissionEntity sub = submissionRepo.getByAssignmentAndStudent(asg.getId(), userId);
                boolean isTurnedIn = sub != null
                        && (sub.getStatus() == SubmissionStatus.SUBMITTED
                            || sub.getStatus() == SubmissionStatus.RETURNED);
                if (isTurnedIn) {
                    continue;
                }
            }

            AssignmentDTO asgDto = AssignmentMapper.toDTO(asg);
            TodoItemDTO item = new TodoItemDTO();
            item.setAssignmentId(asg.getId());
            item.setCourseId(courseId);
            item.setTitle(asgDto.getTitle());
            item.setFormattedDueDate(asgDto.getFormattedDueDate());
            item.setDueDate(asg.getDueDate());
            upcoming.add(item);
        }

        Collections.sort(upcoming, new Comparator<TodoItemDTO>() {
            @Override
            public int compare(TodoItemDTO a, TodoItemDTO b) {
                return a.getDueDate().compareTo(b.getDueDate());
            }
        });

        if (upcoming.size() > 3) {
            return new ArrayList<>(upcoming.subList(0, 3));
        }
        return upcoming;
    }
    @Transactional
    @Override
    public void toggleReviewed(Integer assignmentId, Integer teacherId) {
        AssignmentEntity asg = assignmentRepo.getById(assignmentId);
        if (asg != null && asg.getTeacher().getId().equals(teacherId)) {
            asg.setReviewed(!asg.isReviewed());
        }
    }
}