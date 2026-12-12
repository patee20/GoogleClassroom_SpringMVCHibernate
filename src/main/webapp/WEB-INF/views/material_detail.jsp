<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${material.title} - Classroom</title>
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
            box-shadow: 0 1px 2px rgba(0, 0, 0, 0.04); padding: 36px 40px;
        }

        /* Material Detail */
        .gc-mat-detail-wrap { max-width: 780px; margin: 0 auto; }
        .gc-mat-icon-circle {
            width: 42px; height: 42px; border-radius: 50%;
            background-color: #f3e8fd; color: #6b4c9a;
            display: inline-flex; align-items: center; justify-content: center;
            font-size: 1.25rem; flex-shrink: 0;
        }
        .gc-mat-attach-card {
            display: flex; align-items: center; justify-content: space-between;
            border: 1px solid var(--gc-border); border-radius: 10px;
            overflow: hidden; background: #ffffff;
            text-decoration: none; color: inherit;
            transition: background-color 0.15s; max-width: 360px; width: 100%;
        }
        .gc-mat-attach-card:hover { background-color: #f8fafd; color: inherit; }
        .gc-mat-attach-info { padding: 12px 16px; min-width: 0; flex: 1; text-align: left; }
        .gc-mat-attach-title {
            font-size: 0.9rem; font-weight: 500; color: var(--gc-primary);
            white-space: nowrap; overflow: hidden; text-overflow: ellipsis; display: block;
        }
        .gc-mat-attach-sub { font-size: 0.78rem; color: var(--gc-muted); margin-top: 2px; }
        .gc-mat-attach-thumb {
            width: 84px; height: 68px; border-left: 1px solid #e8eaed;
            display: flex; align-items: center; justify-content: center;
            background-color: #f8fafd; flex-shrink: 0; font-size: 1.6rem;
        }

        /* Class Comments */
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
            <div class="gc-mat-detail-wrap">

                <!-- Header: Icon + Title + More Options -->
                <div class="d-flex justify-content-between align-items-start pb-3 border-bottom">
                    <div>
                        <div class="d-flex align-items-center gap-3 mb-2">
                            <span class="gc-mat-icon-circle">
                                <i class="bi bi-journal-bookmark-fill"></i>
                            </span>
                            <h1 class="fw-normal m-0" style="font-size: 1.85rem;">${material.title}</h1>
                        </div>
                        <div class="text-muted small ps-1">
                            <span>${material.userName}</span>
                            <span class="mx-1">&bull;</span>
                            <span>${material.formattedDate}</span>
                            <c:if test="${not empty material.topicName}">
                                <span class="mx-1">&bull;</span>
                                <span class="badge bg-light text-dark border fw-normal">${material.topicName}</span>
                            </c:if>
                        </div>
                    </div>

                    <c:if test="${isTeacher}">
                        <div class="dropdown">
                            <button class="gc-icon-btn" type="button" data-bs-toggle="dropdown">
                                <i class="bi bi-three-dots-vertical"></i>
                            </button>
                            <ul class="dropdown-menu dropdown-menu-end">
                                <li>
                                    <form action="${pageContext.request.contextPath}/classwork/material/edit"
                                          method="post" class="m-0">
                                        <input type="hidden" name="materialId" value="${material.id}">
                                        <button type="submit" class="dropdown-item small">
                                            <i class="bi bi-pencil me-2"></i>Edit
                                        </button>
                                    </form>
                                </li>
                                <li>
                                    <form action="${pageContext.request.contextPath}/classwork/material/delete"
                                          method="post" class="m-0"
                                          onsubmit="return confirm('Delete this material?');">
                                        <input type="hidden" name="materialId" value="${material.id}">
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

                <!-- Body: Description + Attachment -->
                <div class="py-4 border-bottom">
                    <c:if test="${not empty material.description}">
                        <div class="small text-dark mb-4" style="white-space: pre-wrap;">${material.description}</div>
                    </c:if>

                    <c:if test="${not empty material.files}">
                        <div class="d-flex flex-wrap gap-3">
                            <c:forEach var="f" items="${material.files}">
                                <c:choose>
                                    <c:when test="${f.link}">
                                        <a href="${f.filePath}" target="_blank" class="gc-mat-attach-card">
                                            <span class="gc-mat-attach-info">
                                                <span class="gc-mat-attach-title" title="${f.fileName}">${f.fileName}</span>
                                                <span class="gc-mat-attach-sub">${f.fileType}</span>
                                            </span>
                                            <span class="gc-mat-attach-thumb ${f.fileType == 'YouTube video' ? 'text-danger' : 'text-secondary'}">
                                                <i class="bi ${f.fileType == 'YouTube video' ? 'bi-youtube' : 'bi-link-45deg'}"></i>
                                            </span>
                                        </a>
                                    </c:when>
                                    <c:otherwise>
                                        <form action="${pageContext.request.contextPath}/classwork/material/download" method="post" class="m-0">
                                            <input type="hidden" name="materialId" value="${material.id}">
                                            <c:if test="${not empty f.id}">
                                                <input type="hidden" name="fileId" value="${f.id}">
                                            </c:if>
                                            <button type="submit" class="gc-mat-attach-card p-0">
                                                <span class="gc-mat-attach-info">
                                                    <span class="gc-mat-attach-title" title="${f.fileName}">${f.fileName}</span>
                                                    <span class="gc-mat-attach-sub">${f.fileType}</span>
                                                </span>
                                                <span class="gc-mat-attach-thumb text-primary">
                                                    <i class="bi bi-file-earmark-arrow-down-fill"></i>
                                                </span>
                                            </button>
                                        </form>
                                    </c:otherwise>
                                </c:choose>
                            </c:forEach>
                        </div>
                    </c:if>
                </div>

                <!-- Class Comments Section (Direct in Detail Page) -->
                <div class="pt-4">
                    <div class="d-flex align-items-center gap-2 text-muted small fw-medium mb-3">
                        <i class="bi bi-people fs-6"></i>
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
                                                    <form action="${pageContext.request.contextPath}/classwork/material/comment/delete"
                                                          method="post" class="m-0">
                                                        <input type="hidden" name="commentId" value="${cmt.id}">
                                                        <input type="hidden" name="materialId" value="${material.id}">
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

                    <form action="${pageContext.request.contextPath}/classwork/material/comment/create"
                          method="post" class="d-flex align-items-center gap-2 mt-3 py-1">
                        <input type="hidden" name="courseId" value="${course.id}">
                        <input type="hidden" name="materialId" value="${material.id}">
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
        </div>
    </main>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>