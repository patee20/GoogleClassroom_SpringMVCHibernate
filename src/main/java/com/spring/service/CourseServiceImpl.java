package com.spring.service;

import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.spring.dto.CourseDTO;
import com.spring.dto.UserDTO;
import com.spring.entity.CourseEntity;
import com.spring.entity.CourseMemberEntity;
import com.spring.entity.UserEntity;
import com.spring.enums.MemberStatus;
import com.spring.enums.Role;
import com.spring.mapper.CourseMapper;
import com.spring.mapper.UserMapper;
import com.spring.repository.CourseMemberRepository;
import com.spring.repository.CourseRepository;
import com.spring.repository.UserRepository;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Service
public class CourseServiceImpl implements CourseService {
	
	public static final int MAX_TOTAL_TEACHERS = 6;

    private final CourseRepository courseRepo;
    private final CourseMemberRepository memberRepo;
    private final UserRepository userRepo;

    private static final String CODE_CHARS = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
    private static final SecureRandom RANDOM = new SecureRandom();

    @Transactional
    @Override
    public Integer createCourse(CourseDTO dto, Integer teacherId) {
        UserEntity teacher = userRepo.getById(teacherId);
        if (teacher == null) {
            throw new RuntimeException("User not found!");
        }

        if (teacher.getRole() != Role.TEACHER) {
            teacher.setRole(Role.TEACHER);
            userRepo.updateUser(teacher);
        }

        CourseEntity entity = new CourseEntity();
        entity.setTeacher(teacher);
        entity.setName(dto.getName());
        entity.setSection(dto.getSection());
        entity.setDescription(dto.getDescription());
        entity.setClassCode(generateUniqueClassCode());

        return courseRepo.saveCourse(entity);
    }

    @Transactional(readOnly = true)
    @Override
    public List<CourseDTO> getTeachingCourses(Integer teacherId) {
        List<CourseEntity> owned = courseRepo.getCoursesByTeacherId(teacherId);
        List<CourseEntity> coTeaching = memberRepo.getCoTeachingCoursesByUserId(teacherId);

        List<CourseEntity> combined = new ArrayList<>(owned);
        for (CourseEntity c : coTeaching) {
        	if (c.isArchived()) {
                continue;
            }
        	boolean exists = false;
            for (CourseEntity o : owned) {
                if (o.getId().equals(c.getId())) {
                    exists = true;
                    break;
                }
            }
            if (!exists) {
                combined.add(c);
            }
        }
        return CourseMapper.toCourseDTOList(combined);
    }

    @Transactional(readOnly = true)
    @Override
    public List<CourseDTO> getEnrolledCourses(Integer studentId) {
        List<CourseEntity> enrolled = memberRepo.getEnrolledCoursesByStudentId(studentId);
        List<CourseEntity> activeList = new ArrayList<>();
        for (CourseEntity c : enrolled) {
            if (!c.isArchived()) {
                activeList.add(c);
            }
        }
        return CourseMapper.toCourseDTOList(activeList);
    }

    @Transactional(readOnly = true)
    @Override
    public CourseDTO getCourseById(Integer courseId) {
        return CourseMapper.toCourseDTO(courseRepo.getById(courseId));
    }

    @Transactional(readOnly = true)
    @Override
    public boolean isTeacher(Integer courseId, Integer userId) {
        CourseEntity course = courseRepo.getById(courseId);
        if (course == null || userId == null) {
            return false;
        }
        if (course.getTeacher().getId().equals(userId)) {
            return true;
        }
        CourseMemberEntity member = memberRepo.getByCourseAndStudent(courseId, userId);
        return member != null
            && member.getMemberRole() == Role.TEACHER
            && member.getStatus() == MemberStatus.ACTIVE;
    }

    @Transactional
    @Override
    public void joinCourseByCode(String classCode, Integer studentId) {
        if (classCode == null || classCode.trim().isEmpty()) {
            throw new RuntimeException("Please enter a class code!");
        }

        CourseEntity course = courseRepo.getByClassCode(classCode.trim().toUpperCase());
        if (course == null) {
            throw new RuntimeException("Class code not found!");
        }
        if (course.isArchived()) {
            throw new RuntimeException("This class has been archived and cannot be joined!");
        }

        if (course.getTeacher().getId().equals(studentId)) {
            throw new RuntimeException("You are already the teacher of this class!");
        }

        CourseMemberEntity existing = memberRepo.getByCourseAndStudent(course.getId(), studentId);
        if (existing != null) {
            if (existing.getStatus() == MemberStatus.ACTIVE) {
                if (existing.getMemberRole() == Role.TEACHER) {
                    throw new RuntimeException("You are already a co-teacher of this class!");
                }
                throw new RuntimeException("You have already joined this class!");
            } else {
                existing.setMemberRole(Role.STUDENT);
                existing.setStatus(MemberStatus.ACTIVE);
                memberRepo.updateMember(existing);
                return;
            }
        }

        UserEntity student = userRepo.getById(studentId);
        CourseMemberEntity member = new CourseMemberEntity();
        member.setCourse(course);
        member.setStudent(student);
        member.setMemberRole(Role.STUDENT);
        member.setStatus(MemberStatus.ACTIVE);
        memberRepo.saveMember(member);
    }
    
    @Transactional
    @Override
    public void updateCourse(Integer courseId, String name, String section, String description) {
        CourseEntity entity = courseRepo.getById(courseId);
        if (entity == null) {
            throw new RuntimeException("Class not found!");
        }
        if (name == null || name.trim().isEmpty()) {
            throw new RuntimeException("Class name is required!");
        }

        entity.setName(name.trim());
        entity.setSection(section != null ? section.trim() : "");
        entity.setDescription(description != null ? description.trim() : "");
    }

    @Transactional
    @Override
    public void deleteCourse(Integer courseId, Integer teacherId) {
        CourseEntity course = courseRepo.getById(courseId);
        if (course != null && course.getTeacher().getId().equals(teacherId)) {
            courseRepo.deleteCourse(courseId);
        }
    }

    @Transactional
    @Override
    public void leaveCourse(Integer courseId, Integer studentId) {
        CourseMemberEntity member = memberRepo.getByCourseAndStudent(courseId, studentId);
        if (member != null) {
            member.setStatus(MemberStatus.REMOVED);
            memberRepo.updateMember(member);
        }
    }

    @Transactional(readOnly = true)
    @Override
    public List<UserDTO> getActiveStudents(Integer courseId) {
        return UserMapper.toUserDTOList(memberRepo.getActiveStudentsByCourseId(courseId));
    }

    @Transactional(readOnly = true)
    @Override
    public List<UserDTO> getActiveCoTeachers(Integer courseId) {
        return UserMapper.toUserDTOList(memberRepo.getActiveCoTeachersByCourseId(courseId));
    }

    @Transactional(readOnly = true)
    @Override
    public List<UserDTO> getInvitedCoTeachers(Integer courseId) {
        return UserMapper.toUserDTOList(memberRepo.getInvitedCoTeachersByCourseId(courseId));
    }
    
    @Transactional(readOnly = true)
    @Override
    public List<UserDTO> getInvitedStudents(Integer courseId) {
        return UserMapper.toUserDTOList(memberRepo.getInvitedStudentsByCourseId(courseId));
    }

    @Transactional(readOnly = true)
    @Override
    public List<CourseDTO> getPendingTeacherInvites(Integer userId) {
        return CourseMapper.toCourseDTOList(memberRepo.getPendingTeacherInvitesByUserId(userId));
    }
    
    @Transactional(readOnly = true)
    @Override
    public List<CourseDTO> getPendingStudentInvites(Integer userId) {
        return CourseMapper.toCourseDTOList(memberRepo.getPendingStudentInvitesByUserId(userId));
    }

    @Transactional
    @Override
    public void inviteCoTeacher(Integer courseId, String email, Integer inviterId) {
        if (!isTeacher(courseId, inviterId)) {
            throw new RuntimeException("Only teachers can invite co-teachers!");
        }
        if (email == null || email.trim().isEmpty()) {
            throw new RuntimeException("Please enter an email address!");
        }

        CourseEntity course = courseRepo.getById(courseId);
        if (course == null) {
            throw new RuntimeException("Class not found!");
        }

        int currentTeacherCount = 1 + memberRepo.getActiveCoTeachersByCourseId(courseId).size()
                                    + memberRepo.getInvitedCoTeachersByCourseId(courseId).size();
        if (currentTeacherCount >= MAX_TOTAL_TEACHERS) {
            throw new RuntimeException("Teacher limit reached! Maximum " + MAX_TOTAL_TEACHERS + " teachers (including primary teacher) allowed per class.");
        }

        UserEntity target = userRepo.getByEmail(email.trim());
        if (target == null) {
            throw new RuntimeException("No user found with email: " + email.trim());
        }
        if (course.getTeacher().getId().equals(target.getId())) {
            throw new RuntimeException("This user is already the primary teacher!");
        }

        CourseMemberEntity existing = memberRepo.getByCourseAndStudent(courseId, target.getId());
        if (existing != null) {
            if (existing.getMemberRole() == Role.TEACHER && existing.getStatus() == MemberStatus.ACTIVE) {
                throw new RuntimeException("This user is already a co-teacher!");
            }
            if (existing.getMemberRole() == Role.TEACHER && existing.getStatus() == MemberStatus.INVITED) {
                throw new RuntimeException("An invitation has already been sent to this user!");
            }
            if (existing.getMemberRole() == Role.STUDENT && existing.getStatus() == MemberStatus.ACTIVE) {
                throw new RuntimeException("This user is currently enrolled as a student in this class!");
            }
            existing.setMemberRole(Role.TEACHER);
            existing.setStatus(MemberStatus.INVITED);
            memberRepo.updateMember(existing);
            return;
        }

        CourseMemberEntity invite = new CourseMemberEntity();
        invite.setCourse(course);
        invite.setStudent(target);
        invite.setMemberRole(Role.TEACHER);
        invite.setStatus(MemberStatus.INVITED);
        memberRepo.saveMember(invite);
    }
    
    @Transactional
    @Override
    public void inviteStudent(Integer courseId, String email, Integer inviterId) {
        if (!isTeacher(courseId, inviterId)) {
            throw new RuntimeException("Only teachers can invite students!");
        }
        if (email == null || email.trim().isEmpty()) {
            throw new RuntimeException("Please enter an email address!");
        }

        CourseEntity course = courseRepo.getById(courseId);
        if (course == null) {
            throw new RuntimeException("Class not found!");
        }
        if (course.isArchived()) {
            throw new RuntimeException("Cannot invite students to an archived class!");
        }

        UserEntity target = userRepo.getByEmail(email.trim());
        if (target == null) {
            throw new RuntimeException("No user found with email: " + email.trim());
        }
        if (course.getTeacher().getId().equals(target.getId())) {
            throw new RuntimeException("The primary teacher cannot be invited as a student!");
        }

        CourseMemberEntity existing = memberRepo.getByCourseAndStudent(courseId, target.getId());
        if (existing != null) {
            if (existing.getMemberRole() == Role.TEACHER && existing.getStatus() == MemberStatus.ACTIVE) {
                throw new RuntimeException("This user is already a co-teacher in this class!");
            }
            if (existing.getMemberRole() == Role.TEACHER && existing.getStatus() == MemberStatus.INVITED) {
                throw new RuntimeException("This user already has a pending co-teacher invitation!");
            }
            if (existing.getMemberRole() == Role.STUDENT && existing.getStatus() == MemberStatus.ACTIVE) {
                throw new RuntimeException("This student is already enrolled in this class!");
            }
            if (existing.getMemberRole() == Role.STUDENT && existing.getStatus() == MemberStatus.INVITED) {
                throw new RuntimeException("An invitation has already been sent to this student!");
            }
            existing.setMemberRole(Role.STUDENT);
            existing.setStatus(MemberStatus.INVITED);
            memberRepo.updateMember(existing);
            return;
        }

        CourseMemberEntity invite = new CourseMemberEntity();
        invite.setCourse(course);
        invite.setStudent(target);
        invite.setMemberRole(Role.STUDENT);
        invite.setStatus(MemberStatus.INVITED);
        memberRepo.saveMember(invite);
    }

    @Transactional
    @Override
    public void acceptTeacherInvite(Integer courseId, Integer userId) {
        CourseMemberEntity member = memberRepo.getByCourseAndStudent(courseId, userId);
        if (member != null
                && member.getMemberRole() == Role.TEACHER
                && member.getStatus() == MemberStatus.INVITED) {
            member.setStatus(MemberStatus.ACTIVE);
            memberRepo.updateMember(member);

            UserEntity user = userRepo.getById(userId);
            if (user != null && user.getRole() != Role.TEACHER) {
                user.setRole(Role.TEACHER);
                userRepo.updateUser(user);
            }
        }
    }

    @Transactional
    @Override
    public void acceptStudentInvite(Integer courseId, Integer userId) {
        CourseMemberEntity member = memberRepo.getByCourseAndStudent(courseId, userId);
        if (member != null
                && member.getMemberRole() == Role.STUDENT
                && member.getStatus() == MemberStatus.INVITED) {
            member.setStatus(MemberStatus.ACTIVE);
            memberRepo.updateMember(member);
        }
    }

    @Transactional
    @Override
    public void declineTeacherInvite(Integer courseId, Integer userId) {
        CourseMemberEntity member = memberRepo.getByCourseAndStudent(courseId, userId);
        if (member != null
                && member.getMemberRole() == Role.TEACHER
                && member.getStatus() == MemberStatus.INVITED) {
            member.setStatus(MemberStatus.REMOVED);
            memberRepo.updateMember(member);
        }
    }

    @Transactional
    @Override
    public void declineStudentInvite(Integer courseId, Integer userId) {
        CourseMemberEntity member = memberRepo.getByCourseAndStudent(courseId, userId);
        if (member != null
                && member.getMemberRole() == Role.STUDENT
                && member.getStatus() == MemberStatus.INVITED) {
            member.setStatus(MemberStatus.REMOVED);
            memberRepo.updateMember(member);
        }
    }

    @Transactional
    @Override
    public void removeCoTeacher(Integer courseId, Integer targetUserId, Integer requesterId) {
        CourseEntity course = courseRepo.getById(courseId);
        if (course == null) {
            return;
        }
        boolean isPrimary = course.getTeacher().getId().equals(requesterId);
        boolean isSelf = targetUserId.equals(requesterId);
        boolean canCancelInvite = isTeacher(courseId, requesterId);

        CourseMemberEntity member = memberRepo.getByCourseAndStudent(courseId, targetUserId);
        if (member != null && member.getMemberRole() == Role.TEACHER) {
            if (isPrimary || isSelf || (member.getStatus() == MemberStatus.INVITED && canCancelInvite)) {
                member.setStatus(MemberStatus.REMOVED);
                memberRepo.updateMember(member);
            }
        }
    }
    
    @Transactional
    @Override
    public void removeStudent(Integer courseId, Integer studentId, Integer requesterId) {
        if (!isTeacher(courseId, requesterId)) {
            throw new RuntimeException("Only teachers can remove students!");
        }

        CourseMemberEntity member = memberRepo.getByCourseAndStudent(courseId, studentId);
        if (member != null
                && member.getMemberRole() == Role.STUDENT
                && (member.getStatus() == MemberStatus.ACTIVE || member.getStatus() == MemberStatus.INVITED)) {
            member.setStatus(MemberStatus.REMOVED);
            memberRepo.updateMember(member);
        }
    }

    private String generateUniqueClassCode() {
        String code;
        do {
            StringBuilder sb = new StringBuilder(6);
            for (int i = 0; i < 6; i++) {
                int index = RANDOM.nextInt(CODE_CHARS.length());
                sb.append(CODE_CHARS.charAt(index));
            }
            code = sb.toString();
        } while (courseRepo.getByClassCode(code) != null);
        return code;
    }
    
    @Transactional
    @Override
    public void archiveCourse(Integer courseId, Integer userId) {
        if (!isTeacher(courseId, userId)) {
            return;
        }
        CourseEntity course = courseRepo.getById(courseId);
        if (course != null) {
            course.setArchived(true);
            courseRepo.updateCourse(course);
        }
    }

    @Transactional
    @Override
    public void restoreCourse(Integer courseId, Integer userId) {
        if (!isTeacher(courseId, userId)) {
            return;
        }
        CourseEntity course = courseRepo.getById(courseId);
        if (course != null) {
            course.setArchived(false);
            courseRepo.updateCourse(course);
        }
    }

    @Transactional(readOnly = true)
    @Override
    public List<CourseDTO> getArchivedCourses(Integer userId) {
        List<CourseEntity> result = new ArrayList<>(courseRepo.getArchivedCoursesByTeacherId(userId));

        List<CourseEntity> coTeaching = memberRepo.getCoTeachingCoursesByUserId(userId);
        for (CourseEntity c : coTeaching) {
            if (c.isArchived() && !containsCourse(result, c.getId())) {
                result.add(c);
            }
        }

        List<CourseEntity> enrolled = memberRepo.getEnrolledCoursesByStudentId(userId);
        for (CourseEntity c : enrolled) {
            if (c.isArchived() && !containsCourse(result, c.getId())) {
                result.add(c);
            }
        }
        return CourseMapper.toCourseDTOList(result);
    }

    private boolean containsCourse(List<CourseEntity> list, Integer courseId) {
        for (CourseEntity c : list) {
            if (c.getId().equals(courseId)) {
                return true;
            }
        }
        return false;
    }
}