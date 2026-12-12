package com.spring.dto;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class CalendarDayDTO {

    private LocalDate date;
    private String dayOfWeek;
    private int dayNumber;
    private boolean today;
    private List<CalendarItemDTO> items = new ArrayList<>();
}