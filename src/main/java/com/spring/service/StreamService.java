package com.spring.service;

import java.util.List;
import com.spring.dto.StreamItemDTO;

public interface StreamService {

    List<StreamItemDTO> getStreamItemsByCourseId(Integer courseId);
}