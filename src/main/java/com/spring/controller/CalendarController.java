package com.spring.controller;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.time.temporal.TemporalAdjusters;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import javax.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.spring.dto.AssignmentDTO;
import com.spring.dto.CalendarDayDTO;
import com.spring.dto.CalendarItemDTO;
import com.spring.dto.CourseDTO;
import com.spring.dto.UserDTO;
import com.spring.service.AssignmentService;
import com.spring.service.CourseService;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Controller
public class CalendarController {

    private final CourseService courseService;
    private final AssignmentService assignmentService;

    @GetMapping("/calendar")
    public String showCalendarPage(
            @RequestParam(value = "weekStart", required = false) String weekStartStr,
            @RequestParam(value = "courseId", required = false) Integer courseId,
            HttpSession session,
            Model model) {

        UserDTO loginUser = (UserDTO) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/login";
        }

        LocalDate today = LocalDate.now();
        LocalDate startOfWeek = today.with(TemporalAdjusters.previousOrSame(DayOfWeek.MONDAY));

        if (weekStartStr != null && !weekStartStr.trim().isEmpty()) {
            try {
                LocalDate parsed = LocalDate.parse(weekStartStr.trim());
                startOfWeek = parsed.with(TemporalAdjusters.previousOrSame(DayOfWeek.MONDAY));
            } catch (Exception e) {
                // Fallback to current week if date format is invalid
            }
        }

        LocalDate endOfWeek = startOfWeek.plusDays(6);

        DateTimeFormatter dayNameFmt = DateTimeFormatter.ofPattern("EEE", Locale.ENGLISH);
        List<CalendarDayDTO> weekDays = new ArrayList<>();
        Map<LocalDate, CalendarDayDTO> dayMap = new HashMap<>();

        for (int i = 0; i < 7; i++) {
            LocalDate current = startOfWeek.plusDays(i);
            CalendarDayDTO dayDto = new CalendarDayDTO();
            dayDto.setDate(current);
            dayDto.setDayOfWeek(current.format(dayNameFmt).toUpperCase());
            dayDto.setDayNumber(current.getDayOfMonth());
            dayDto.setToday(current.equals(today));
            weekDays.add(dayDto);
            dayMap.put(current, dayDto);
        }

        List<CourseDTO> teachingCourses = courseService.getTeachingCourses(loginUser.getId());
        List<CourseDTO> enrolledCourses = courseService.getEnrolledCourses(loginUser.getId());

        Set<Integer> addedAssignmentIds = new HashSet<>();
        DateTimeFormatter timeFmt = DateTimeFormatter.ofPattern("h:mm a", Locale.ENGLISH);

        for (CourseDTO course : teachingCourses) {
            if (courseId != null && !course.getId().equals(courseId)) {
                continue;
            }
            addCourseAssignmentsToWeek(course, true, startOfWeek, endOfWeek, dayMap, addedAssignmentIds, timeFmt);
        }

        for (CourseDTO course : enrolledCourses) {
            if (courseId != null && !course.getId().equals(courseId)) {
                continue;
            }
            addCourseAssignmentsToWeek(course, false, startOfWeek, endOfWeek, dayMap, addedAssignmentIds, timeFmt);
        }

        DateTimeFormatter monthDayFmt = DateTimeFormatter.ofPattern("MMM d", Locale.ENGLISH);
        DateTimeFormatter fullFmt = DateTimeFormatter.ofPattern("MMM d, yyyy", Locale.ENGLISH);
        String weekRangeLabel = startOfWeek.format(monthDayFmt) + " – " + endOfWeek.format(fullFmt);

        model.addAttribute("teachingCourses", teachingCourses);
        model.addAttribute("enrolledCourses", enrolledCourses);
        model.addAttribute("selectedCourseId", courseId);
        model.addAttribute("weekDays", weekDays);
        model.addAttribute("weekRangeLabel", weekRangeLabel);
        model.addAttribute("currentWeekStart", startOfWeek.toString());
        model.addAttribute("prevWeekStart", startOfWeek.minusWeeks(1).toString());
        model.addAttribute("nextWeekStart", startOfWeek.plusWeeks(1).toString());

        return "calendar";
    }

    private void addCourseAssignmentsToWeek(
            CourseDTO course,
            boolean isTeacher,
            LocalDate startOfWeek,
            LocalDate endOfWeek,
            Map<LocalDate, CalendarDayDTO> dayMap,
            Set<Integer> addedAssignmentIds,
            DateTimeFormatter timeFmt) {

        List<AssignmentDTO> assignments = assignmentService.getAssignmentsByCourseId(course.getId());
        if (assignments == null) {
            return;
        }

        for (AssignmentDTO asg : assignments) {
            String dueDateStr = asg.getDueDateInput();
            if (dueDateStr == null || dueDateStr.trim().isEmpty() || addedAssignmentIds.contains(asg.getId())) {
                continue;
            }

            LocalDateTime dueDateTime;
            try {
                dueDateTime = LocalDateTime.parse(dueDateStr.trim());
            } catch (Exception e) {
                continue;
            }

            LocalDate dueLocalDate = dueDateTime.toLocalDate();
            if (!dueLocalDate.isBefore(startOfWeek) && !dueLocalDate.isAfter(endOfWeek)) {
                CalendarDayDTO targetDay = dayMap.get(dueLocalDate);
                if (targetDay != null) {
                    CalendarItemDTO item = new CalendarItemDTO();
                    item.setAssignmentId(asg.getId());
                    item.setTitle(asg.getTitle());
                    item.setCourseName(course.getName());
                    item.setDueTime(dueDateTime.format(timeFmt));
                    item.setTeacher(isTeacher);
                    targetDay.getItems().add(item);
                    addedAssignmentIds.add(asg.getId());
                }
            }
        }
    }
}