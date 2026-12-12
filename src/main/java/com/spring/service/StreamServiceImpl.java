package com.spring.service;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.spring.dto.AnnouncementDTO;
import com.spring.dto.AssignmentDTO;
import com.spring.dto.MaterialDTO;
import com.spring.dto.StreamItemDTO;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
public class StreamServiceImpl implements StreamService {

    private final AnnouncementService announcementService;
    private final MaterialService materialService;
    private final AssignmentService assignmentService;

    @Transactional(readOnly = true)
    @Override
    public List<StreamItemDTO> getStreamItemsByCourseId(Integer courseId) {
        List<AnnouncementDTO> announcements = announcementService.getAnnouncementsByCourseId(courseId);
        List<MaterialDTO> materials = materialService.getMaterialsByCourseId(courseId);
        List<AssignmentDTO> assignments = assignmentService.getAssignmentsByCourseId(courseId);

        List<StreamItemDTO> streamItems = new ArrayList<>();

        for (int i = 0; i < announcements.size(); i++) {
            StreamItemDTO item = new StreamItemDTO();
            item.setType("ANNOUNCEMENT");
            item.setCreatedAt(announcements.get(i).getCreatedAt());
            item.setAnnouncement(announcements.get(i));
            streamItems.add(item);
        }
        for (int i = 0; i < materials.size(); i++) {
            StreamItemDTO item = new StreamItemDTO();
            item.setType("MATERIAL");
            item.setCreatedAt(materials.get(i).getCreatedAt());
            item.setMaterial(materials.get(i));
            streamItems.add(item);
        }
        for (int i = 0; i < assignments.size(); i++) {
            StreamItemDTO item = new StreamItemDTO();
            item.setType("ASSIGNMENT");
            item.setCreatedAt(assignments.get(i).getCreatedAt());
            item.setAssignment(assignments.get(i));
            streamItems.add(item);
        }

        Collections.sort(streamItems, new Comparator<StreamItemDTO>() {
            @Override
            public int compare(StreamItemDTO a, StreamItemDTO b) {
                if (a.getCreatedAt() == null && b.getCreatedAt() == null) return 0;
                if (a.getCreatedAt() == null) return 1;
                if (b.getCreatedAt() == null) return -1;
                return b.getCreatedAt().compareTo(a.getCreatedAt());
            }
        });

        return streamItems;
    }
}