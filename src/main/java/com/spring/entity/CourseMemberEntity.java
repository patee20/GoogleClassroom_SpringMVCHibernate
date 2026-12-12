package com.spring.entity;

import java.time.LocalDateTime;
import javax.persistence.*;
import com.spring.enums.MemberStatus;
import com.spring.enums.Role;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Entity
@Table(
    name = "course_members",
    uniqueConstraints = @UniqueConstraint(columnNames = {"course_id", "student_id"})
)
@Getter @Setter
@ToString(exclude = {"course", "student"})
public class CourseMemberEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "course_id", nullable = false)
    private CourseEntity course;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "student_id", nullable = false)
    private UserEntity student;
    
    @Enumerated(EnumType.STRING)
    @Column(name = "member_role", nullable = false)
    private Role memberRole = Role.STUDENT;

    @Enumerated(EnumType.STRING)
    @Column(name = "status", nullable = false)
    private MemberStatus status = MemberStatus.ACTIVE;

    @Column(name = "joined_at", nullable = false, updatable = false)
    private LocalDateTime joinedAt;

 // Database ထဲ အသစ်မသိမ်းခင် join လုပ်တဲ့အချိန်နဲ့ default role/status တွေကို အလိုအလျောက် ဖြည့်ပေးခြင်း
    @PrePersist
    protected void onJoin() {
        this.joinedAt = LocalDateTime.now();
        if (this.memberRole == null) {
            this.memberRole = Role.STUDENT;
        }
        if (this.status == null) {
            this.status = MemberStatus.ACTIVE;
        }
    }
}