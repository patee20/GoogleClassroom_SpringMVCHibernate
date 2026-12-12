package com.spring.service;

import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;
import com.spring.dto.SubmissionDTO;
import com.spring.dto.SubmissionFileDTO;
import com.spring.entity.AssignmentEntity;
import com.spring.entity.SubmissionEntity;
import com.spring.entity.SubmissionFileEntity;
import com.spring.entity.UserEntity;
import com.spring.enums.SubmissionStatus;
import com.spring.mapper.SubmissionMapper;
import com.spring.repository.AssignmentRepository;
import com.spring.repository.SubmissionRepository;
import com.spring.repository.UserRepository;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
public class SubmissionServiceImpl implements SubmissionService {

    private final SubmissionRepository submissionRepo;
    private final AssignmentRepository assignmentRepo;
    private final UserRepository userRepo;

    private static final String SUBMISSION_UPLOAD_DIR =
            System.getProperty("user.home") + File.separator + "classroom_uploads" + File.separator + "submissions";

    @Transactional(readOnly = true)
    @Override
    public SubmissionDTO getStudentSubmission(Integer assignmentId, Integer studentId) {
        return SubmissionMapper.toDTO(submissionRepo.getByAssignmentAndStudent(assignmentId, studentId));
    }

    @Transactional(readOnly = true)
    @Override
    public List<SubmissionDTO> getSubmissionsByAssignmentId(Integer assignmentId) {
        return SubmissionMapper.toDTOList(submissionRepo.getByAssignmentId(assignmentId));
    }

    @Transactional
    @Override
    public void addAttachment(Integer assignmentId, Integer studentId, MultipartFile file, String linkUrl) {
        SubmissionEntity entity = getOrCreateDraft(assignmentId, studentId);

        if (file != null && !file.isEmpty()) {
            File dir = new File(SUBMISSION_UPLOAD_DIR);
            if (!dir.exists()) {
                dir.mkdirs();
            }
            String originalName = file.getOriginalFilename();
            String storedName = UUID.randomUUID().toString() + "_" + originalName;
            File dest = new File(dir, storedName);
            try {
                file.transferTo(dest);
            } catch (IOException e) {
                throw new RuntimeException("Failed to upload submission file!", e);
            }

            SubmissionFileEntity fileEntity = new SubmissionFileEntity();
            fileEntity.setSubmission(entity);
            fileEntity.setFileName(originalName);
            fileEntity.setFilePath(dest.getAbsolutePath());
            entity.getFiles().add(fileEntity);
        } else if (linkUrl != null && !linkUrl.trim().isEmpty()) {
            String url = linkUrl.trim();
            if (!url.startsWith("http://") && !url.startsWith("https://")) {
                url = "https://" + url;
            }
            SubmissionFileEntity fileEntity = new SubmissionFileEntity();
            fileEntity.setSubmission(entity);
            fileEntity.setFileName(url.length() > 200 ? url.substring(0, 200) : url);
            fileEntity.setFilePath(url);
            entity.getFiles().add(fileEntity);
        }

        submissionRepo.update(entity);
    }

    @Transactional
    @Override
    public void removeAttachment(Integer assignmentId, Integer studentId, Integer fileId) {
        SubmissionEntity entity = submissionRepo.getByAssignmentAndStudent(assignmentId, studentId);
        if (entity == null || entity.getStatus() == SubmissionStatus.SUBMITTED) {
            return;
        }
        List<SubmissionFileEntity> files = entity.getFiles();
        for (int i = 0; i < files.size(); i++) {
            if (files.get(i).getId().equals(fileId)) {
                files.remove(i);
                break;
            }
        }
        submissionRepo.update(entity);
    }

    @Transactional
    @Override
    public void turnIn(Integer assignmentId, Integer studentId, String content) {
        SubmissionEntity entity = getOrCreateDraft(assignmentId, studentId);
        if (content != null) {
            entity.setContent(content.trim());
        }
        entity.setStatus(SubmissionStatus.SUBMITTED);
        entity.setSubmittedAt(LocalDateTime.now());
        submissionRepo.update(entity);
    }

    @Transactional
    @Override
    public void unsubmit(Integer assignmentId, Integer studentId) {
        SubmissionEntity entity = submissionRepo.getByAssignmentAndStudent(assignmentId, studentId);
        if (entity != null) {
            entity.setStatus(SubmissionStatus.DRAFT);
            submissionRepo.update(entity);
        }
    }

    @Transactional
    @Override
    public void gradeSubmission(Integer submissionId, String scoreStr, String feedback) {
        SubmissionEntity entity = submissionRepo.getById(submissionId);
        if (entity == null) {
            return;
        }
        if (scoreStr != null && !scoreStr.trim().isEmpty()) {
            entity.setScore(new BigDecimal(scoreStr.trim()));
        } else {
            entity.setScore(null);
        }
        entity.setFeedback(feedback != null ? feedback.trim() : "");
        entity.setStatus(SubmissionStatus.RETURNED);
        submissionRepo.update(entity);
    }

    @Transactional(readOnly = true)
    @Override
    public SubmissionFileDTO getSubmissionFileById(Integer fileId) {
        SubmissionFileEntity f = submissionRepo.getFileById(fileId);
        if (f == null) {
            return null;
        }
        SubmissionFileDTO dto = new SubmissionFileDTO();
        dto.setId(f.getId());
        dto.setFileName(f.getFileName());
        dto.setFilePath(f.getFilePath());
        return dto;
    }

    private SubmissionEntity getOrCreateDraft(Integer assignmentId, Integer studentId) {
        SubmissionEntity entity = submissionRepo.getByAssignmentAndStudent(assignmentId, studentId);
        if (entity != null) {
            return entity;
        }
        AssignmentEntity assignment = assignmentRepo.getById(assignmentId);
        UserEntity student = userRepo.getById(studentId);
        if (assignment == null || student == null) {
            throw new RuntimeException("Assignment or Student not found!");
        }
        entity = new SubmissionEntity();
        entity.setAssignment(assignment);
        entity.setStudent(student);
        entity.setStatus(SubmissionStatus.DRAFT);
        submissionRepo.save(entity);
        return entity;
    }
    @Transactional(readOnly = true)
    @Override
    public Map<Integer, Map<Integer, SubmissionDTO>> getSubmissionMapByCourseId(Integer courseId) {
        List<SubmissionEntity> entities = submissionRepo.getByCourseId(courseId);
        Map<Integer, Map<Integer, SubmissionDTO>> resultMap = new HashMap<>();

        for (SubmissionEntity entity : entities) {
            SubmissionDTO dto = SubmissionMapper.toDTO(entity);
            Integer studentId = dto.getStudentId();
            Integer assignmentId = dto.getAssignmentId();

            if (!resultMap.containsKey(studentId)) {
                resultMap.put(studentId, new HashMap<>());
            }
            resultMap.get(studentId).put(assignmentId, dto);
        }
        return resultMap;
    }
}