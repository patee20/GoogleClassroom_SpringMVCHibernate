<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${course.name} - People</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        :root {
            --gc-bg: #f8fafd;
            --gc-surface: #ffffff;
            --gc-primary: #0b57d0;
            --gc-pill-active: #c2e7ff;
            --gc-text: #1f1f1f;
            --gc-muted: #5f6368;
            --gc-border: #dadce0;
            --sidebar-width: 260px;
        }

        body {
            font-family: 'Roboto', -apple-system, BlinkMacSystemFont, sans-serif;
            background-color: var(--gc-bg); color: var(--gc-text); margin: 0; overflow-x: hidden;
        }

        .gc-navbar {
            height: 64px; background-color: var(--gc-bg);
            padding: 0 16px; position: fixed; top: 0; left: 0; right: 0;
            z-index: 1030; display: flex; align-items: center; justify-content: space-between;
        }
        .gc-icon-btn {
            width: 40px; height: 40px; border-radius: 50%; border: none;
            background: transparent; color: var(--gc-muted);
            display: inline-flex; align-items: center; justify-content: center;
            font-size: 1.25rem; cursor: pointer; transition: background-color 0.15s;
        }
        .gc-icon-btn:hover { background-color: rgba(60, 64, 67, 0.08); color: var(--gc-text); }
        .gc-brand {
            display: flex; align-items: center; gap: 10px;
            text-decoration: none; color: var(--gc-muted);
            font-size: 1.35rem; font-weight: 400; margin-left: 4px;
        }
        .gc-brand:hover { color: var(--gc-text); }
        .gc-logo-box {
            width: 28px; height: 24px; background-color: #1e8e3e;
            border-radius: 4px; border: 2px solid #fbbc04;
            display: inline-flex; align-items: center; justify-content: center;
            color: #fff; font-size: 0.75rem;
        }
        .gc-avatar {
            width: 34px; height: 34px; border-radius: 50%;
            background-color: #1a73e8; color: #fff; font-weight: 500; font-size: 0.95rem;
            display: inline-flex; align-items: center; justify-content: center;
            cursor: pointer; border: none; text-transform: uppercase;
        }
        .gc-layout { display: flex; padding-top: 64px; min-height: 100vh; }
        .gc-sidebar {
            width: var(--sidebar-width); padding: 12px 12px 24px 0;
            position: fixed; top: 64px; bottom: 0; left: 0;
            overflow-y: auto; transition: width 0.2s ease; background-color: var(--gc-bg);
        }
        .gc-sidebar.collapsed { width: 0; padding: 0; overflow: hidden; }
        .gc-nav-item {
            display: flex; align-items: center; gap: 16px;
            padding: 10px 24px; border-radius: 0 24px 24px 0;
            color: #3c4043; text-decoration: none; font-size: 0.875rem; font-weight: 500;
            transition: background-color 0.15s; cursor: pointer;
            border: none; background: transparent; width: 100%; text-align: left;
        }
        .gc-nav-item:hover { background-color: #e8edf5; color: var(--gc-text); }
        .gc-nav-item.active { background-color: var(--gc-pill-active); color: #001d35; }
        .gc-nav-item i { font-size: 1.1rem; width: 22px; text-align: center; }
        .gc-nav-item[aria-expanded="false"] .gc-chevron { transform: rotate(180deg); }
        .gc-chevron { transition: transform 0.2s ease; }
        .gc-sidebar-divider { border-top: 1px solid #e0e3e7; margin: 10px 16px; }
        .gc-nav-course { padding-top: 7px; padding-bottom: 7px; }
        .gc-nav-course-text { display: flex; flex-direction: column; min-width: 0; line-height: 1.25; }
        .gc-nav-course-name { font-size: 0.875rem; font-weight: 500; color: #1f1f1f; }
        .gc-nav-course-section { font-size: 0.75rem; font-weight: 400; color: var(--gc-muted); }
        .gc-mini-avatar {
            width: 28px; height: 28px; border-radius: 50%; font-size: 0.8rem; font-weight: 500;
            display: inline-flex; align-items: center; justify-content: center;
            flex-shrink: 0; text-transform: uppercase;
        }
        .gc-avatar-teaching { background-color: #f3e8fd; color: #7627bb; }
        .gc-avatar-enrolled { background-color: #e6f4ea; color: #137333; }

        .gc-main {
            flex: 1; margin-left: var(--sidebar-width);
            padding: 0 28px 40px 24px; transition: margin-left 0.2s ease;
        }
        .gc-main.expanded { margin-left: 28px; }
        .gc-detail-shell {
            background-color: var(--gc-surface);
            border-radius: 20px; min-height: calc(100vh - 88px);
            box-shadow: 0 1px 2px rgba(0, 0, 0, 0.04); overflow: hidden;
        }
        .gc-tabs-bar {
            border-bottom: 1px solid var(--gc-border);
            padding: 0 28px; background: #ffffff;
        }
        .gc-tabs-bar .nav-link {
            border: none; border-bottom: 3px solid transparent;
            color: var(--gc-muted); font-weight: 500; font-size: 0.9rem;
            padding: 14px 20px; border-radius: 0; text-decoration: none;
        }
        .gc-tabs-bar .nav-link:hover { background-color: #f8f9fa; color: var(--gc-text); }
        .gc-tabs-bar .nav-link.active {
            color: var(--gc-primary); border-bottom-color: var(--gc-primary); background: transparent;
        }

        /* People Content */
        .gc-people-container { max-width: 760px; margin: 28px auto; padding: 0 20px; }
        .gc-people-header {
            display: flex; align-items: center; justify-content: space-between;
            border-bottom: 1px solid var(--gc-primary);
            padding-bottom: 10px; margin-bottom: 12px; color: var(--gc-primary);
        }
        .gc-person-row {
            display: flex; align-items: center; justify-content: space-between; gap: 14px;
            padding: 12px 8px; border-bottom: 1px solid #f1f3f4;
        }
        .gc-post-avatar {
            width: 38px; height: 38px; border-radius: 50%;
            background-color: #1967d2; color: #ffffff;
            font-weight: 500; font-size: 1rem;
            display: inline-flex; align-items: center; justify-content: center;
            flex-shrink: 0; text-transform: uppercase; overflow: hidden;
        }
        .gc-btn-pill {
            background-color: var(--gc-primary); color: #fff; border: none;
            padding: 8px 22px; border-radius: 20px; font-size: 0.875rem; font-weight: 500;
        }
        .gc-btn-pill:hover { background-color: #0842a0; color: #fff; }
        .dropdown-menu {
            border-radius: 12px; border: 1px solid var(--gc-border);
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.12);
        }
    </style>
</head>
<body>

<jsp:include page="common/header.jsp">
    <jsp:param name="courseName" value="${course.name}" />
</jsp:include>

<div class="gc-layout">
    <jsp:include page="common/sidebar.jsp">
        <jsp:param name="activeCourseId" value="${course.id}" />
    </jsp:include>

    <main class="gc-main" id="gcMain">
        <div class="gc-detail-shell">

            <jsp:include page="common/course_tabs.jsp">
                <jsp:param name="activeTab" value="people" />
            </jsp:include>

            <div class="gc-people-container">

                <!-- Flash Alerts -->
                <c:if test="${not empty success}">
                    <div class="alert alert-success alert-dismissible fade show rounded-3 py-2 px-3 small" role="alert">
                        <i class="bi bi-check-circle me-2"></i>${success}
                        <button type="button" class="btn-close py-2" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>
                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show rounded-3 py-2 px-3 small" role="alert">
                        <i class="bi bi-exclamation-circle me-2"></i>${error}
                        <button type="button" class="btn-close py-2" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <!-- Teachers (Limit: 6 Total) -->
                <c:set var="totalTeachers" value="${1 + fn:length(coTeachers) + fn:length(invitedTeachers)}" />

                <div class="mb-5">
                    <div class="gc-people-header">
                        <div class="d-flex align-items-center gap-2">
                            <h4 class="fw-normal m-0">Teachers</h4>
                            <span class="badge bg-light text-secondary border rounded-pill" style="font-size: 0.75rem;">
                                ${totalTeachers} / 6
                            </span>
                        </div>
                        <c:if test="${isTeacher}">
                            <c:choose>
                                <c:when test="${totalTeachers >= 6}">
                                    <button type="button" class="gc-icon-btn text-muted" disabled title="Teacher limit reached (Max 6)">
                                        <i class="bi bi-person-plus"></i>
                                    </button>
                                </c:when>
                                <c:otherwise>
                                    <button type="button" class="gc-icon-btn text-primary"
                                            data-bs-toggle="modal" data-bs-target="#inviteTeacherModal"
                                            title="Invite co-teacher">
                                        <i class="bi bi-person-plus"></i>
                                    </button>
                                </c:otherwise>
                            </c:choose>
                        </c:if>
                    </div>

                    <!-- Primary Teacher -->
                    <div class="gc-person-row">
                        <div class="d-flex align-items-center gap-3">
                            <span class="gc-post-avatar">
                                <c:choose>
                                    <c:when test="${not empty course.teacherProfileImage}">
                                        <img src="${pageContext.request.contextPath}/settings/profile-image?name=${course.teacherProfileImage}"
                                             alt="${course.teacherName}"
                                             style="width: 100%; height: 100%; object-fit: cover; display: block;">
                                    </c:when>
                                    <c:otherwise>${fn:substring(course.teacherName, 0, 1)}</c:otherwise>
                                </c:choose>
                            </span>
                            <div>
                                <span class="fw-medium small">${course.teacherName}</span>
                                <span class="badge bg-primary-subtle text-primary ms-2" style="font-size: 0.7rem;">Owner</span>
                            </div>
                        </div>
                    </div>

                    <!-- Active Co-Teachers -->
                    <c:forEach var="ct" items="${coTeachers}">
                        <div class="gc-person-row">
                            <div class="d-flex align-items-center gap-3">
                                <span class="gc-post-avatar" style="background-color: #7627bb;">
                                    <c:choose>
                                        <c:when test="${not empty ct.profileImage}">
                                            <img src="${pageContext.request.contextPath}/settings/profile-image?name=${ct.profileImage}"
                                                 alt="${ct.name}"
                                                 style="width: 100%; height: 100%; object-fit: cover; display: block;">
                                        </c:when>
                                        <c:otherwise>${fn:substring(ct.name, 0, 1)}</c:otherwise>
                                    </c:choose>
                                </span>
                                <div>
                                    <div class="fw-medium small">${ct.name}</div>
                                    <div class="text-muted" style="font-size: 0.78rem;">${ct.email}</div>
                                </div>
                            </div>

                            <c:if test="${isPrimaryTeacher or ct.id == sessionScope.loginUser.id}">
                                <div class="dropdown">
                                    <button class="gc-icon-btn" style="width: 32px; height: 32px; font-size: 0.95rem;"
                                            type="button" data-bs-toggle="dropdown">
                                        <i class="bi bi-three-dots-vertical"></i>
                                    </button>
                                    <ul class="dropdown-menu dropdown-menu-end">
                                        <li>
                                            <form action="${pageContext.request.contextPath}/course/remove-teacher" method="post" class="m-0"
                                                  onsubmit="return confirm('${ct.id == sessionScope.loginUser.id ? 'Leave this class as co-teacher?' : 'Remove this co-teacher?'}');">
                                                <input type="hidden" name="courseId" value="${course.id}">
                                                <input type="hidden" name="userId" value="${ct.id}">
                                                <button type="submit" class="dropdown-item text-danger small">
                                                    <i class="bi bi-person-dash me-2"></i>
                                                    ${ct.id == sessionScope.loginUser.id ? 'Leave class' : 'Remove'}
                                                </button>
                                            </form>
                                        </li>
                                    </ul>
                                </div>
                            </c:if>
                        </div>
                    </c:forEach>

                    <!-- Invited (Pending) Co-Teachers -->
                    <c:if test="${isTeacher}">
                        <c:forEach var="inv" items="${invitedTeachers}">
                            <div class="gc-person-row opacity-75">
                                <div class="d-flex align-items-center gap-3">
                                    <span class="gc-post-avatar" style="background-color: #9aa0a6;">
                                        <c:choose>
                                            <c:when test="${not empty inv.profileImage}">
                                                <img src="${pageContext.request.contextPath}/settings/profile-image?name=${inv.profileImage}"
                                                     alt="${inv.name}"
                                                     style="width: 100%; height: 100%; object-fit: cover; display: block;">
                                            </c:when>
                                            <c:otherwise>${fn:substring(inv.name, 0, 1)}</c:otherwise>
                                        </c:choose>
                                    </span>
                                    <div>
                                        <div class="fw-medium small text-muted">
                                            ${inv.name} <span class="fst-italic">(invited)</span>
                                        </div>
                                        <div class="text-muted" style="font-size: 0.78rem;">${inv.email}</div>
                                    </div>
                                </div>

                                <div class="dropdown">
                                    <button class="gc-icon-btn" style="width: 32px; height: 32px; font-size: 0.95rem;"
                                            type="button" data-bs-toggle="dropdown">
                                        <i class="bi bi-three-dots-vertical"></i>
                                    </button>
                                    <ul class="dropdown-menu dropdown-menu-end">
                                        <li>
                                            <form action="${pageContext.request.contextPath}/course/remove-teacher" method="post" class="m-0"
                                                  onsubmit="return confirm('Cancel this invitation?');">
                                                <input type="hidden" name="courseId" value="${course.id}">
                                                <input type="hidden" name="userId" value="${inv.id}">
                                                <button type="submit" class="dropdown-item text-danger small">
                                                    <i class="bi bi-x-circle me-2"></i>Cancel invite
                                                </button>
                                            </form>
                                        </li>
                                    </ul>
                                </div>
                            </div>
                        </c:forEach>
                    </c:if>
                </div>

                <!-- Students -->
                <div>
                    <div class="gc-people-header">
                        <div class="d-flex align-items-center gap-2">
                            <h4 class="fw-normal m-0">Students</h4>
                            <span class="small fw-medium">${fn:length(students)} student(s)</span>
                        </div>
                        <c:if test="${isTeacher}">
                            <button type="button" class="gc-icon-btn text-primary"
                                    data-bs-toggle="modal" data-bs-target="#inviteStudentModal"
                                    title="Invite student">
                                <i class="bi bi-person-plus"></i>
                            </button>
                        </c:if>
                    </div>

                    <c:choose>
                        <c:when test="${empty students and empty invitedStudents}">
                            <p class="text-muted small py-3">
                                No students enrolled yet. Share class code <strong>${course.classCode}</strong> or invite by email.
                            </p>
                        </c:when>
                        <c:otherwise>
                            <!-- Active Students -->
                            <c:forEach var="stud" items="${students}">
                                <div class="gc-person-row">
                                    <div class="d-flex align-items-center gap-3">
                                        <span class="gc-post-avatar" style="background-color: #137333;">
                                            <c:choose>
                                                <c:when test="${not empty stud.profileImage}">
                                                    <img src="${pageContext.request.contextPath}/settings/profile-image?name=${stud.profileImage}"
                                                         alt="${stud.name}"
                                                         style="width: 100%; height: 100%; object-fit: cover; display: block;">
                                                </c:when>
                                                <c:otherwise>${fn:substring(stud.name, 0, 1)}</c:otherwise>
                                            </c:choose>
                                        </span>
                                        <div>
                                            <div class="fw-medium small">${stud.name}</div>
                                            <div class="text-muted" style="font-size: 0.78rem;">${stud.email}</div>
                                        </div>
                                    </div>

                                    <c:if test="${isTeacher}">
                                        <div class="dropdown">
                                            <button class="gc-icon-btn" style="width: 32px; height: 32px; font-size: 0.95rem;"
                                                    type="button" data-bs-toggle="dropdown">
                                                <i class="bi bi-three-dots-vertical"></i>
                                            </button>
                                            <ul class="dropdown-menu dropdown-menu-end">
                                                <li>
                                                    <form action="${pageContext.request.contextPath}/course/remove-student" method="post" class="m-0"
                                                          onsubmit="return confirm('Remove this student from the class?');">
                                                        <input type="hidden" name="courseId" value="${course.id}">
                                                        <input type="hidden" name="userId" value="${stud.id}">
                                                        <button type="submit" class="dropdown-item text-danger small">
                                                            <i class="bi bi-person-dash me-2"></i>Remove
                                                        </button>
                                                    </form>
                                                </li>
                                            </ul>
                                        </div>
                                    </c:if>
                                </div>
                            </c:forEach>

                            <!-- Invited (Pending) Students -->
                            <c:if test="${isTeacher and not empty invitedStudents}">
                                <div class="mt-4 pt-2">
                                    <div class="text-muted small fw-medium mb-2 px-2">Invited (${fn:length(invitedStudents)})</div>
                                    <c:forEach var="invStud" items="${invitedStudents}">
                                        <div class="gc-person-row opacity-75">
                                            <div class="d-flex align-items-center gap-3">
                                                <span class="gc-post-avatar" style="background-color: #9aa0a6;">
                                                    <c:choose>
                                                        <c:when test="${not empty invStud.profileImage}">
                                                            <img src="${pageContext.request.contextPath}/settings/profile-image?name=${invStud.profileImage}"
                                                                 alt="${invStud.name}"
                                                                 style="width: 100%; height: 100%; object-fit: cover; display: block;">
                                                        </c:when>
                                                        <c:otherwise>${fn:substring(invStud.name, 0, 1)}</c:otherwise>
                                                    </c:choose>
                                                </span>
                                                <div>
                                                    <div class="fw-medium small text-muted">
                                                        ${invStud.name} <span class="fst-italic">(invited)</span>
                                                    </div>
                                                    <div class="text-muted" style="font-size: 0.78rem;">${invStud.email}</div>
                                                </div>
                                            </div>

                                            <div class="dropdown">
                                                <button class="gc-icon-btn" style="width: 32px; height: 32px; font-size: 0.95rem;"
                                                        type="button" data-bs-toggle="dropdown">
                                                    <i class="bi bi-three-dots-vertical"></i>
                                                </button>
                                                <ul class="dropdown-menu dropdown-menu-end">
                                                    <li>
                                                        <form action="${pageContext.request.contextPath}/course/remove-student" method="post" class="m-0"
                                                              onsubmit="return confirm('Cancel this student invitation?');">
                                                            <input type="hidden" name="courseId" value="${course.id}">
                                                            <input type="hidden" name="userId" value="${invStud.id}">
                                                            <button type="submit" class="dropdown-item text-danger small">
                                                                <i class="bi bi-x-circle me-2"></i>Cancel invite
                                                            </button>
                                                        </form>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </c:if>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

        </div>
    </main>
</div>

<!-- Invite Co-Teacher Modal -->
<c:if test="${isTeacher}">
    <div class="modal fade" id="inviteTeacherModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow p-3">
                <form action="${pageContext.request.contextPath}/course/invite-teacher" method="post">
                    <input type="hidden" name="courseId" value="${course.id}">
                    <div class="modal-header border-0 pb-1">
                        <h5 class="modal-title fw-normal">Invite teachers</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <label class="form-label small text-muted">Enter the registered email address of the teacher (Max 6 teachers total)</label>
                        <input type="email" name="email" class="form-control" placeholder="teacher@example.com" required>
                        <div class="form-text mt-2">
                            Teachers you add can do everything you can, except delete the class.
                        </div>
                    </div>
                    <div class="modal-footer border-0 pt-1">
                        <button type="button" class="btn btn-link text-decoration-none text-secondary" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="gc-btn-pill">Invite</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</c:if>

<!-- Invite Student Modal -->
<c:if test="${isTeacher}">
    <div class="modal fade" id="inviteStudentModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow p-3">
                <form action="${pageContext.request.contextPath}/course/invite-student" method="post">
                    <input type="hidden" name="courseId" value="${course.id}">
                    <div class="modal-header border-0 pb-1">
                        <h5 class="modal-title fw-normal">Invite students</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <label class="form-label small text-muted">Enter the registered email address of the student</label>
                        <input type="email" name="email" class="form-control" placeholder="student@example.com" required>
                        <div class="form-text mt-2">
                            The student will receive an invitation on their Dashboard to join this class.
                        </div>
                    </div>
                    <div class="modal-footer border-0 pt-1">
                        <button type="button" class="btn btn-link text-decoration-none text-secondary" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="gc-btn-pill">Invite</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</c:if>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>