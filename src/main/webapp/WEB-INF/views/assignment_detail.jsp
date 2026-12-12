<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${assignment.title} - ${course.name}</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        :root {
            --gc-bg: #f8fafd;
            --gc-surface: #ffffff;
            --gc-primary: #0b57d0;
            --gc-primary-hover: #0842a0;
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
            box-shadow: 0 1px 2px rgba(0, 0, 0, 0.04); padding: 32px 36px;
        }
        .gc-asg-avatar {
            width: 44px; height: 44px; border-radius: 50%;
            background-color: #1967d2; color: #ffffff;
            display: inline-flex; align-items: center; justify-content: center;
            font-size: 1.25rem; flex-shrink: 0;
        }
        .gc-work-card {
            background: #ffffff; border: 1px solid var(--gc-border);
            border-radius: 12px; padding: 20px;
            box-shadow: 0 2px 8px rgba(60, 64, 67, 0.08);
        }
        .gc-attach-card {
            display: flex; align-items: center; justify-content: space-between;
            border: 1px solid var(--gc-border); border-radius: 10px;
            padding: 10px 14px; background: #ffffff; margin-bottom: 10px;
        }
        .gc-btn-pill {
            background-color: var(--gc-primary); color: #fff; border: none;
            padding: 9px 22px; border-radius: 24px; font-size: 0.9rem; font-weight: 500;
        }
        .gc-btn-pill:hover { background-color: var(--gc-primary-hover); color: #fff; }
    
    	.gc-comment-avatar {
            width: 32px; height: 32px; border-radius: 50%;
            background-color: #5f6368; color: #ffffff;
            font-weight: 500; font-size: 0.85rem;
            display: inline-flex; align-items: center; justify-content: center;
            flex-shrink: 0; text-transform: uppercase; overflow: hidden;
        }
        .gc-comment-input {
            border-radius: 24px; border: 1px solid var(--gc-border);
            padding: 9px 16px; font-size: 0.875rem;
        }
        .gc-comment-input:focus { border-color: var(--gc-primary); box-shadow: none; }
        .gc-asg-tabs {
            border-bottom: 1px solid var(--gc-border);
            margin-bottom: 24px;
            gap: 8px;
        }
        .gc-asg-tabs .nav-link {
            border: none;
            border-bottom: 3px solid transparent;
            border-radius: 0;
            color: var(--gc-muted);
            font-weight: 500;
            font-size: 0.92rem;
            padding: 10px 20px;
            background: transparent;
        }
        .gc-asg-tabs .nav-link:hover {
            background-color: #f1f3f4;
            color: var(--gc-text);
        }
        .gc-asg-tabs .nav-link.active {
            color: var(--gc-primary);
            border-bottom-color: var(--gc-primary);
            background: transparent;
        }
        @media (min-width: 992px) {
            .gc-scroll-pane {
                max-height: calc(100vh - 145px);
                overflow-y: auto;
                padding-right: 12px;
                scrollbar-width: thin;
            }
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
            <div class="row g-4" style="max-width: 1180px; margin: 0 auto;">

                <!-- Left: Assignment Instructions, Attachments & Class Comments -->
                <div class="${isTeacher ? 'col-lg-6 gc-scroll-pane' : 'col-lg-8'}">
                    <div class="d-flex align-items-start justify-content-between border-bottom border-primary pb-3 mb-3">
                        <div class="d-flex align-items-start gap-3">
                            <span class="gc-asg-avatar">
                                <i class="bi bi-clipboard-check"></i>
                            </span>
                            <div>
                                <h3 class="fw-normal mb-1" style="color: #1967d2;">${assignment.title}</h3>
                                <div class="text-muted small">
                                    ${course.teacherName} &bull; Posted ${assignment.formattedDate}
                                </div>
                                <div class="d-flex gap-3 mt-2 small fw-medium text-dark">
                                    <span>${not empty assignment.maxPoints ? assignment.maxPoints : 100} points</span>
                                    <c:if test="${not empty assignment.formattedDueDate}">
                                        <span class="text-muted">Due ${assignment.formattedDueDate}</span>
                                    </c:if>
                                </div>
                            </div>
                        </div>

                        <c:if test="${isTeacher}">
                            <div class="dropdown">
                                <button class="gc-icon-btn" type="button" data-bs-toggle="dropdown">
                                    <i class="bi bi-three-dots-vertical"></i>
                                </button>
                                <ul class="dropdown-menu dropdown-menu-end">
                                    <li>
                                        <form action="${pageContext.request.contextPath}/classwork/assignment/edit" method="post" class="m-0">
                                            <input type="hidden" name="assignmentId" value="${assignment.id}">
                                            <button type="submit" class="dropdown-item small">
                                                <i class="bi bi-pencil me-2"></i>Edit
                                            </button>
                                        </form>
                                    </li>
                                    <li>
                                        <form action="${pageContext.request.contextPath}/classwork/assignment/delete" method="post"
                                              class="m-0" onsubmit="return confirm('Delete this assignment?');">
                                            <input type="hidden" name="assignmentId" value="${assignment.id}">
                                            <input type="hidden" name="courseId" value="${course.id}">
                                            <button type="submit" class="dropdown-item text-danger small">
                                                <i class="bi bi-trash me-2"></i>Delete
                                            </button>
                                        </form>
                                    </li>
                                </ul>
                            </div>
                        </c:if>
                    </div>

                    <!-- Description -->
                    <c:if test="${not empty assignment.description}">
                        <p class="mb-4" style="white-space: pre-line; font-size: 0.95rem;">${assignment.description}</p>
                    </c:if>

                    <!-- Teacher Attachments -->
                    <c:if test="${not empty assignment.files}">
                        <div class="mb-4" style="max-width: 480px;">
                            <c:forEach var="f" items="${assignment.files}">
                                <c:choose>
                                    <c:when test="${f.link}">
                                        <a href="${f.filePath}" target="_blank" class="gc-attach-card text-decoration-none text-dark">
                                            <div class="d-flex align-items-center gap-3 overflow-hidden">
                                                <i class="bi ${f.fileType == 'YouTube video' ? 'bi-youtube text-danger' : 'bi-link-45deg text-primary'} fs-4"></i>
                                                <div class="overflow-hidden">
                                                    <div class="fw-medium small text-truncate">${f.fileName}</div>
                                                    <div class="text-muted" style="font-size: 0.75rem;">${f.fileType}</div>
                                                </div>
                                            </div>
                                            <i class="bi bi-box-arrow-up-right text-muted"></i>
                                        </a>
                                    </c:when>
                                    <c:otherwise>
                                        <form action="${pageContext.request.contextPath}/classwork/assignment/download" method="post" class="m-0">
                                            <input type="hidden" name="assignmentId" value="${assignment.id}">
                                            <input type="hidden" name="fileId" value="${f.id}">
                                            <button type="submit" class="gc-attach-card w-100 text-start text-dark">
                                                <div class="d-flex align-items-center gap-3 overflow-hidden">
                                                    <i class="bi bi-file-earmark-text-fill text-primary fs-4"></i>
                                                    <div class="overflow-hidden">
                                                        <div class="fw-medium small text-truncate">${f.fileName}</div>
                                                        <div class="text-muted" style="font-size: 0.75rem;">Click to download</div>
                                                    </div>
                                                </div>
                                                <i class="bi bi-download text-muted"></i>
                                            </button>
                                        </form>
                                    </c:otherwise>
                                </c:choose>
                            </c:forEach>
                        </div>
                    </c:if>

                    <!-- Class Comments Section -->
                    <div class="mt-4 pt-3 border-top">
                        <div class="d-flex align-items-center gap-2 text-muted small fw-medium mb-3">
                            <i class="bi bi-people"></i>
                            <span>
                                ${fn:length(comments)}
                                ${fn:length(comments) == 1 ? 'class comment' : 'class comments'}
                            </span>
                        </div>

                        <c:forEach var="cmt" items="${comments}">
                            <div class="d-flex align-items-start gap-3 mb-3">
                                <span class="gc-comment-avatar">
                                    <c:choose>
                                        <c:when test="${not empty cmt.userProfileImage}">
                                            <img src="${pageContext.request.contextPath}/settings/profile-image?name=${cmt.userProfileImage}"
                                                 alt="${cmt.userName}"
                                                 style="width: 100%; height: 100%; object-fit: cover; display: block;">
                                        </c:when>
                                        <c:otherwise>${fn:substring(cmt.userName, 0, 1)}</c:otherwise>
                                    </c:choose>
                                </span>
                                <div class="flex-grow-1">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <div>
                                            <span class="fw-medium small text-dark">${cmt.userName}</span>
                                            <span class="text-muted mx-1">&bull;</span>
                                            <span class="text-muted" style="font-size: 0.78rem;">${cmt.formattedDate}</span>
                                        </div>
                                        <c:if test="${cmt.userId == sessionScope.loginUser.id or isTeacher}">
                                            <div class="dropdown">
                                                <button class="gc-icon-btn" style="width:28px; height:28px; font-size:0.9rem;"
                                                        type="button" data-bs-toggle="dropdown">
                                                    <i class="bi bi-three-dots-vertical"></i>
                                                </button>
                                                <ul class="dropdown-menu dropdown-menu-end">
                                                    <li>
                                                        <form action="${pageContext.request.contextPath}/classwork/assignment/comment/delete"
                                                              method="post" class="m-0">
                                                            <input type="hidden" name="commentId" value="${cmt.id}">
                                                            <input type="hidden" name="assignmentId" value="${assignment.id}">
                                                            <button type="submit" class="dropdown-item text-danger small">
                                                                <i class="bi bi-trash me-2"></i>Delete
                                                            </button>
                                                        </form>
                                                    </li>
                                                </ul>
                                            </div>
                                        </c:if>
                                    </div>
                                    <div class="small text-dark mt-1" style="white-space: pre-wrap;">${cmt.content}</div>
                                </div>
                            </div>
                        </c:forEach>

                        <!-- Add Class Comment Form -->
                        <form action="${pageContext.request.contextPath}/classwork/assignment/comment/create"
                              method="post" class="d-flex align-items-center gap-2 mt-3">
                            <input type="hidden" name="assignmentId" value="${assignment.id}">
                            <input type="hidden" name="courseId" value="${course.id}">
                            <span class="gc-comment-avatar" style="background-color: #1a73e8;">
                                <c:choose>
                                    <c:when test="${not empty sessionScope.loginUser.profileImage}">
                                        <img src="${pageContext.request.contextPath}/settings/profile-image?name=${sessionScope.loginUser.profileImage}"
                                             alt="${sessionScope.loginUser.name}"
                                             style="width: 100%; height: 100%; object-fit: cover; display: block;">
                                    </c:when>
                                    <c:otherwise>${fn:substring(sessionScope.loginUser.name, 0, 1)}</c:otherwise>
                                </c:choose>
                            </span>
                            <input type="text" name="content" class="form-control gc-comment-input"
                                   placeholder="Add class comment..." required>
                            <button type="submit" class="gc-icon-btn text-primary" style="width:36px; height:36px;">
                                <i class="bi bi-send" style="font-size: 1rem;"></i>
                            </button>
                        </form>
                    </div>
                </div>

                <!-- Right (TEACHER VIEW): Student Submissions, Grading & Private Comments -->
                <c:if test="${isTeacher}">
                    <div class="col-lg-6 border-lg-start ps-lg-4 gc-scroll-pane">
                        <div class="d-flex align-items-center justify-content-between mb-3 pb-2 border-bottom">
                            <h5 class="fw-normal m-0">Student work</h5>
                            <span class="badge rounded-pill bg-primary-subtle text-primary">
                                ${fn:length(submissions)} submitted
                            </span>
                        </div>

                        <!-- Empty State: Shows cleanly when no one has submitted -->
                        <c:if test="${empty submissions}">
                            <div class="gc-work-card text-center text-muted py-4">
                                <i class="bi bi-inbox fs-2 d-block mb-2"></i>
                                <div class="small">No students have submitted work yet.</div>
                            </div>
                        </c:if>

                        <!-- Submitted / Draft Students -->
                        <c:forEach var="sub" items="${submissions}">
                            <c:set var="pComments" value="${privateCommentsMap[sub.studentId]}" />
                            <div class="gc-work-card mb-3">
                                <div class="d-flex justify-content-between align-items-start gap-2 mb-2">
                                    <div class="d-flex align-items-center gap-2 min-w-0">
                                        <span class="gc-comment-avatar" style="background-color: #137333;">
                                            <c:choose>
                                                <c:when test="${not empty sub.studentProfileImage}">
                                                    <img src="${pageContext.request.contextPath}/settings/profile-image?name=${sub.studentProfileImage}"
                                                         alt="${sub.studentName}"
                                                         style="width: 100%; height: 100%; object-fit: cover; display: block;">
                                                </c:when>
                                                <c:otherwise>${fn:substring(sub.studentName, 0, 1)}</c:otherwise>
                                            </c:choose>
                                        </span>
                                        <div class="min-w-0">
                                            <div class="fw-medium text-truncate">${sub.studentName}</div>
                                            <div class="text-muted text-truncate" style="font-size: 0.78rem;">${sub.studentEmail}</div>
                                        </div>
                                    </div>
                                    <div class="text-end flex-shrink-0">
                                        <c:choose>
                                            <c:when test="${sub.status == 'RETURNED'}">
                                                <span class="badge bg-success-subtle text-success">Graded (${sub.scoreDisplay}/${assignment.maxPoints})</span>
                                                <c:if test="${sub.late}">
                                                    <span class="badge bg-warning-subtle text-warning-emphasis ms-1">Done late</span>
                                                </c:if>
                                            </c:when>
                                            <c:when test="${sub.status == 'SUBMITTED'}">
                                                <c:choose>
                                                    <c:when test="${sub.late}">
                                                        <span class="badge bg-warning-subtle text-warning-emphasis">Turned in late &bull; ${sub.formattedSubmittedAt}</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-primary-subtle text-primary">Turned in &bull; ${sub.formattedSubmittedAt}</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </c:when>
                                            <c:otherwise>
                                                <c:choose>
                                                    <c:when test="${assignment.overdue}">
                                                        <span class="badge bg-danger-subtle text-danger">Missing (Draft)</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-secondary-subtle text-secondary">Draft</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>

                                <c:if test="${not empty sub.content}">
                                    <p class="small text-dark bg-light p-2 rounded mb-2">${sub.content}</p>
                                </c:if>

                                <!-- Student Submitted Files -->
                                <c:if test="${not empty sub.files}">
                                    <div class="d-flex flex-wrap gap-2 mb-3">
                                        <c:forEach var="f" items="${sub.files}">
                                            <c:choose>
                                                <c:when test="${f.link}">
                                                    <a href="${f.filePath}" target="_blank" class="btn btn-sm btn-outline-secondary rounded-pill text-truncate" style="max-width: 100%;">
                                                        <i class="bi bi-link-45deg me-1"></i>${f.fileName}
                                                    </a>
                                                </c:when>
                                                <c:otherwise>
                                                    <form action="${pageContext.request.contextPath}/classwork/submission/download" method="post" class="m-0">
                                                        <input type="hidden" name="fileId" value="${f.id}">
                                                        <button type="submit" class="btn btn-sm btn-outline-primary rounded-pill">
                                                            <i class="bi bi-download me-1"></i>${f.fileName}
                                                        </button>
                                                    </form>
                                                </c:otherwise>
                                            </c:choose>
                                        </c:forEach>
                                    </div>
                                </c:if>

                                <!-- Grading Form -->
                                <form action="${pageContext.request.contextPath}/classwork/submission/grade" method="post"
                                      class="row g-2 align-items-center pt-2 border-top">
                                    <input type="hidden" name="submissionId" value="${sub.id}">
                                    <input type="hidden" name="assignmentId" value="${assignment.id}">
                                    <div class="col-auto">
                                        <div class="input-group input-group-sm" style="width: 125px;">
                                            <input type="number" step="0.01" min="0" max="${assignment.maxPoints}"
                                                   name="score" value="${sub.scoreDisplay}"
                                                   class="form-control" placeholder="Score">
                                            <span class="input-group-text">/${assignment.maxPoints}</span>
                                        </div>
                                    </div>
                                    <div class="col">
                                        <input type="text" name="feedback" value="${fn:escapeXml(sub.feedback)}"
                                               class="form-control form-control-sm" placeholder="Feedback...">
                                    </div>
                                    <div class="col-auto">
                                        <button type="submit" class="btn btn-sm btn-primary rounded-pill px-3">Return</button>
                                    </div>
                                </form>

                                <!-- Private Comments for this Student -->
                                <div class="mt-3 pt-2 border-top">
                                    <button type="button" class="btn btn-link btn-sm text-decoration-none text-muted p-0 d-flex align-items-center gap-1"
                                            data-bs-toggle="collapse" data-bs-target="#privateCmtSub_${sub.studentId}">
                                        <i class="bi bi-chat-left-text"></i>
                                        <span>Private comments (${not empty pComments ? fn:length(pComments) : 0})</span>
                                    </button>

                                    <div class="collapse ${not empty pComments ? 'show' : ''} mt-2" id="privateCmtSub_${sub.studentId}">
                                        <c:forEach var="pc" items="${pComments}">
                                            <div class="d-flex align-items-start gap-2 mb-2 bg-light rounded-3 p-2">
                                                <span class="gc-comment-avatar" style="width: 26px; height: 26px; font-size: 0.72rem;">
                                                    <c:choose>
                                                        <c:when test="${not empty pc.userProfileImage}">
                                                            <img src="${pageContext.request.contextPath}/settings/profile-image?name=${pc.userProfileImage}"
                                                                 alt="${pc.userName}"
                                                                 style="width: 100%; height: 100%; object-fit: cover; display: block;">
                                                        </c:when>
                                                        <c:otherwise>${fn:substring(pc.userName, 0, 1)}</c:otherwise>
                                                    </c:choose>
                                                </span>
                                                <div class="flex-grow-1 min-w-0">
                                                    <div class="d-flex justify-content-between align-items-center">
                                                        <div>
                                                            <span class="fw-medium" style="font-size: 0.78rem;">${pc.userName}</span>
                                                            <span class="text-muted ms-1" style="font-size: 0.7rem;">${pc.formattedDate}</span>
                                                        </div>
                                                        <form action="${pageContext.request.contextPath}/classwork/assignment/comment/delete" method="post" class="m-0">
                                                            <input type="hidden" name="commentId" value="${pc.id}">
                                                            <input type="hidden" name="assignmentId" value="${assignment.id}">
                                                            <button type="submit" class="btn btn-link btn-sm text-danger p-0" title="Delete" style="font-size: 0.75rem;">
                                                                <i class="bi bi-trash"></i>
                                                            </button>
                                                        </form>
                                                    </div>
                                                    <div style="font-size: 0.82rem; white-space: pre-wrap;">${pc.content}</div>
                                                </div>
                                            </div>
                                        </c:forEach>

                                        <form action="${pageContext.request.contextPath}/classwork/assignment/private-comment/create"
                                              method="post" class="d-flex align-items-center gap-2 mt-2">
                                            <input type="hidden" name="assignmentId" value="${assignment.id}">
                                            <input type="hidden" name="courseId" value="${course.id}">
                                            <input type="hidden" name="studentId" value="${sub.studentId}">
                                            <input type="text" name="content" class="form-control form-control-sm gc-comment-input"
                                                   placeholder="Add private comment to ${sub.studentName}..." required>
                                            <button type="submit" class="gc-icon-btn text-primary" style="width:32px; height:32px;">
                                                <i class="bi bi-send" style="font-size: 0.9rem;"></i>
                                            </button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>

                        <!-- Pre-submission Private Comments: Shows ONLY when an unsubmitted student has sent a message -->
                        <c:set var="hasUnsubmittedComments" value="false" />
                        <c:forEach var="uStud" items="${unsubmittedStudents}">
                            <c:if test="${not empty privateCommentsMap[uStud.id]}">
                                <c:set var="hasUnsubmittedComments" value="true" />
                            </c:if>
                        </c:forEach>

                        <c:if test="${hasUnsubmittedComments}">
                            <div class="mt-4">
                                <div class="small fw-medium text-muted mb-2">
                                    Private comments (Not submitted yet)
                                </div>
                                <c:forEach var="uStud" items="${unsubmittedStudents}">
                                    <c:set var="uComments" value="${privateCommentsMap[uStud.id]}" />
                                    <c:if test="${not empty uComments}">
                                        <div class="gc-work-card mb-2 py-3">
                                            <div class="d-flex justify-content-between align-items-center gap-2">
                                                <div class="d-flex align-items-center gap-2 min-w-0">
                                                    <span class="gc-comment-avatar" style="background-color: #5f6368;">
                                                        <c:choose>
                                                            <c:when test="${not empty uStud.profileImage}">
                                                                <img src="${pageContext.request.contextPath}/settings/profile-image?name=${uStud.profileImage}"
                                                                     alt="${uStud.name}"
                                                                     style="width: 100%; height: 100%; object-fit: cover; display: block;">
                                                            </c:when>
                                                            <c:otherwise>${fn:substring(uStud.name, 0, 1)}</c:otherwise>
                                                        </c:choose>
                                                    </span>
                                                    <div class="min-w-0">
                                                        <div class="fw-medium small text-truncate">${uStud.name}</div>
                                                        <div class="text-muted text-truncate" style="font-size: 0.75rem;">${uStud.email}</div>
                                                    </div>
                                                </div>
                                                <c:choose>
                                                    <c:when test="${assignment.overdue}">
                                                        <span class="badge bg-danger-subtle text-danger">Missing</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-secondary-subtle text-secondary">Assigned</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>

                                            <div class="mt-2 pt-2 border-top">
                                                <c:forEach var="pc" items="${uComments}">
                                                    <div class="d-flex align-items-start gap-2 mb-2 bg-light rounded-3 p-2">
                                                        <span class="gc-comment-avatar" style="width: 26px; height: 26px; font-size: 0.72rem;">
                                                            <c:choose>
                                                                <c:when test="${not empty pc.userProfileImage}">
                                                                    <img src="${pageContext.request.contextPath}/settings/profile-image?name=${pc.userProfileImage}"
                                                                         alt="${pc.userName}"
                                                                         style="width: 100%; height: 100%; object-fit: cover; display: block;">
                                                                </c:when>
                                                                <c:otherwise>${fn:substring(pc.userName, 0, 1)}</c:otherwise>
                                                            </c:choose>
                                                        </span>
                                                        <div class="flex-grow-1 min-w-0">
                                                            <div class="d-flex justify-content-between align-items-center">
                                                                <div>
                                                                    <span class="fw-medium" style="font-size: 0.78rem;">${pc.userName}</span>
                                                                    <span class="text-muted ms-1" style="font-size: 0.7rem;">${pc.formattedDate}</span>
                                                                </div>
                                                                <form action="${pageContext.request.contextPath}/classwork/assignment/comment/delete" method="post" class="m-0">
                                                                    <input type="hidden" name="commentId" value="${pc.id}">
                                                                    <input type="hidden" name="assignmentId" value="${assignment.id}">
                                                                    <button type="submit" class="btn btn-link btn-sm text-danger p-0" title="Delete" style="font-size: 0.75rem;">
                                                                        <i class="bi bi-trash"></i>
                                                                    </button>
                                                                </form>
                                                            </div>
                                                            <div style="font-size: 0.82rem; white-space: pre-wrap;">${pc.content}</div>
                                                        </div>
                                                    </div>
                                                </c:forEach>

                                                <form action="${pageContext.request.contextPath}/classwork/assignment/private-comment/create"
                                                      method="post" class="d-flex align-items-center gap-2 mt-2">
                                                    <input type="hidden" name="assignmentId" value="${assignment.id}">
                                                    <input type="hidden" name="courseId" value="${course.id}">
                                                    <input type="hidden" name="studentId" value="${uStud.id}">
                                                    <input type="text" name="content" class="form-control form-control-sm gc-comment-input"
                                                           placeholder="Add private comment to ${uStud.name}..." required>
                                                    <button type="submit" class="gc-icon-btn text-primary" style="width:32px; height:32px;">
                                                        <i class="bi bi-send" style="font-size: 0.9rem;"></i>
                                                    </button>
                                                </form>
                                            </div>
                                        </div>
                                    </c:if>
                                </c:forEach>
                            </div>
                        </c:if>
                    </div>
                </c:if>

                <!-- Right (STUDENT VIEW): "Your work" Card + "Private comments" Card -->
                <c:if test="${not isTeacher}">
                    <div class="col-lg-4">
                        <div class="gc-work-card">
                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <h5 class="fw-normal m-0">Your work</h5>
                                <div>
                                    <c:choose>
                                        <c:when test="${mySubmission != null and mySubmission.status == 'RETURNED'}">
                                            <span class="small fw-medium text-success">Graded</span>
                                            <c:if test="${mySubmission.late}">
                                                <span class="badge bg-warning-subtle text-warning-emphasis ms-1">Done late</span>
                                            </c:if>
                                        </c:when>
                                        <c:when test="${mySubmission != null and mySubmission.status == 'SUBMITTED'}">
                                            <c:choose>
                                                <c:when test="${mySubmission.late}">
                                                    <span class="small fw-medium text-warning-emphasis">Turned in late</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="small fw-medium text-muted">Turned in</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </c:when>
                                        <c:when test="${assignment.overdue}">
                                            <span class="small fw-medium text-danger">Missing</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="small fw-medium text-success">Assigned</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>

                            <!-- Score & Feedback if Graded -->
                            <c:if test="${mySubmission != null and mySubmission.status == 'RETURNED'}">
                                <div class="alert alert-success py-2 px-3 small mb-3">
                                    <div class="fw-bold">Grade: ${mySubmission.scoreDisplay} / ${assignment.maxPoints}</div>
                                    <c:if test="${not empty mySubmission.feedback}">
                                        <div class="mt-1">Feedback: ${mySubmission.feedback}</div>
                                    </c:if>
                                </div>
                            </c:if>

                            <!-- Attached Files List -->
                            <c:if test="${mySubmission != null and not empty mySubmission.files}">
                                <div class="mb-3">
                                    <c:forEach var="f" items="${mySubmission.files}">
                                        <div class="gc-attach-card py-2 px-2">
                                            <div class="overflow-hidden me-2">
                                                <c:choose>
                                                    <c:when test="${f.link}">
                                                        <a href="${f.filePath}" target="_blank" class="small text-decoration-none text-truncate d-block">
                                                            <i class="bi bi-link-45deg me-1"></i>${f.fileName}
                                                        </a>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <form action="${pageContext.request.contextPath}/classwork/submission/download" method="post" class="m-0">
                                                            <input type="hidden" name="fileId" value="${f.id}">
                                                            <button type="submit" class="btn btn-link btn-sm p-0 text-decoration-none text-truncate" style="max-width: 190px;">
                                                                <i class="bi bi-file-earmark-text me-1"></i>${f.fileName}
                                                            </button>
                                                        </form>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                            <c:if test="${mySubmission.status != 'SUBMITTED'}">
                                                <form action="${pageContext.request.contextPath}/classwork/submission/remove-file" method="post" class="m-0">
                                                    <input type="hidden" name="assignmentId" value="${assignment.id}">
                                                    <input type="hidden" name="fileId" value="${f.id}">
                                                    <button type="submit" class="btn btn-sm btn-link text-danger p-0" title="Remove">
                                                        <i class="bi bi-x-lg"></i>
                                                    </button>
                                                </form>
                                            </c:if>
                                        </div>
                                    </c:forEach>
                                </div>
                            </c:if>

                            <!-- Add File / Link (Only when not turned in) -->
                            <c:if test="${mySubmission == null or mySubmission.status != 'SUBMITTED'}">
                                <form action="${pageContext.request.contextPath}/classwork/submission/attach"
                                      method="post" enctype="multipart/form-data" id="studentAttachForm" class="mb-3">
                                    <input type="hidden" name="assignmentId" value="${assignment.id}">
                                    <input type="file" name="file" id="studentFileInput" class="d-none">

                                    <div class="dropdown mb-2">
                                        <button class="btn btn-outline-primary btn-sm w-100 rounded-pill py-2"
                                                type="button" data-bs-toggle="dropdown">
                                            <i class="bi bi-plus-lg me-1"></i>Add or create
                                        </button>
                                        <ul class="dropdown-menu w-100">
                                            <li>
                                                <button type="button" class="dropdown-item small" id="btnStudentUpload">
                                                    <i class="bi bi-upload me-2"></i>Upload file
                                                </button>
                                            </li>
                                            <li>
                                                <button type="button" class="dropdown-item small" id="btnStudentLink">
                                                    <i class="bi bi-link-45deg me-2"></i>Add link
                                                </button>
                                            </li>
                                        </ul>
                                    </div>

                                    <div id="studentLinkBox" class="d-none input-group input-group-sm mt-2">
                                        <input type="text" name="linkUrl" id="studentLinkInput" class="form-control" placeholder="https://...">
                                        <button type="submit" class="btn btn-primary">Add</button>
                                    </div>
                                </form>

                                <!-- Turn In Form -->
                                <form action="${pageContext.request.contextPath}/classwork/submission/turn-in" method="post">
                                    <input type="hidden" name="assignmentId" value="${assignment.id}">
                                    <textarea name="content" class="form-control form-control-sm mb-2" rows="2"
                                              placeholder="Add note (optional)">${mySubmission != null ? fn:escapeXml(mySubmission.content) : ''}</textarea>
                                    <button type="submit" class="gc-btn-pill w-100">
                                        ${mySubmission != null and mySubmission.status == 'RETURNED' ? 'Resubmit' : 'Turn in'}
                                    </button>
                                </form>
                            </c:if>

                            <!-- Unsubmit Button (When turned in) -->
                            <c:if test="${mySubmission != null and mySubmission.status == 'SUBMITTED'}">
                                <form action="${pageContext.request.contextPath}/classwork/submission/unsubmit" method="post">
                                    <input type="hidden" name="assignmentId" value="${assignment.id}">
                                    <button type="submit" class="btn btn-outline-secondary w-100 rounded-pill">Unsubmit</button>
                                </form>
                            </c:if>
                        </div>

                        <!-- Student Private Comments Card -->
                        <div class="gc-work-card mt-3">
                            <div class="d-flex align-items-center gap-2 text-muted small fw-medium mb-3">
                                <i class="bi bi-person"></i>
                                <span>
                                    Private comments
                                    <c:if test="${not empty privateComments}">(${fn:length(privateComments)})</c:if>
                                </span>
                            </div>

                            <c:forEach var="pc" items="${privateComments}">
                                <div class="d-flex align-items-start gap-2 mb-3">
                                    <span class="gc-comment-avatar" style="width: 28px; height: 28px; font-size: 0.78rem;">
                                        <c:choose>
                                            <c:when test="${not empty pc.userProfileImage}">
                                                <img src="${pageContext.request.contextPath}/settings/profile-image?name=${pc.userProfileImage}"
                                                     alt="${pc.userName}"
                                                     style="width: 100%; height: 100%; object-fit: cover; display: block;">
                                            </c:when>
                                            <c:otherwise>${fn:substring(pc.userName, 0, 1)}</c:otherwise>
                                        </c:choose>
                                    </span>
                                    <div class="flex-grow-1 min-w-0">
                                        <div class="d-flex justify-content-between align-items-center">
                                            <div>
                                                <span class="fw-medium" style="font-size: 0.8rem;">${pc.userName}</span>
                                                <span class="text-muted ms-1" style="font-size: 0.72rem;">${pc.formattedDate}</span>
                                            </div>
                                            <c:if test="${pc.userId == sessionScope.loginUser.id}">
                                                <form action="${pageContext.request.contextPath}/classwork/assignment/comment/delete" method="post" class="m-0">
                                                    <input type="hidden" name="commentId" value="${pc.id}">
                                                    <input type="hidden" name="assignmentId" value="${assignment.id}">
                                                    <button type="submit" class="btn btn-link btn-sm text-danger p-0" title="Delete" style="font-size: 0.78rem;">
                                                        <i class="bi bi-trash"></i>
                                                    </button>
                                                </form>
                                            </c:if>
                                        </div>
                                        <div class="small text-dark mt-1" style="white-space: pre-wrap;">${pc.content}</div>
                                    </div>
                                </div>
                            </c:forEach>

                            <!-- Add Private Comment Form -->
                            <form action="${pageContext.request.contextPath}/classwork/assignment/private-comment/create"
                                  method="post" class="d-flex align-items-center gap-2 mt-2">
                                <input type="hidden" name="assignmentId" value="${assignment.id}">
                                <input type="hidden" name="courseId" value="${course.id}">
                                <input type="text" name="content" class="form-control form-control-sm gc-comment-input"
                                       placeholder="Add private comment to teacher..." required>
                                <button type="submit" class="gc-icon-btn text-primary" style="width:34px; height:34px;">
                                    <i class="bi bi-send" style="font-size: 0.95rem;"></i>
                                </button>
                            </form>
                        </div>
                    </div>
                </c:if>

            </div>
        </div>
    </main>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    var btnUpload = document.getElementById('btnStudentUpload');
    var fileInput = document.getElementById('studentFileInput');
    var attachForm = document.getElementById('studentAttachForm');
    if (btnUpload && fileInput) {
        btnUpload.addEventListener('click', function () {
            fileInput.click();
        });
        fileInput.addEventListener('change', function () {
            if (this.files.length > 0) {
                attachForm.submit();
            }
        });
    }

    var btnLink = document.getElementById('btnStudentLink');
    var linkBox = document.getElementById('studentLinkBox');
    var linkInput = document.getElementById('studentLinkInput');
    if (btnLink && linkBox) {
        btnLink.addEventListener('click', function () {
            linkBox.classList.remove('d-none');
            linkInput.focus();
        });
    }
</script>
</body>
</html>