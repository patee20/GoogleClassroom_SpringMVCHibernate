<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${course.name} - Stream</title>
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
	background-color: var(--gc-bg);
	color: var(--gc-text);
	margin: 0;
	overflow-x: hidden;
}

/* Navbar & Sidebar */
.gc-navbar {
	height: 64px;
	background-color: var(--gc-bg);
	padding: 0 16px;
	position: fixed;
	top: 0;
	left: 0;
	right: 0;
	z-index: 1030;
	display: flex;
	align-items: center;
	justify-content: space-between;
}

.gc-icon-btn {
	width: 40px;
	height: 40px;
	border-radius: 50%;
	border: none;
	background: transparent;
	color: var(--gc-muted);
	display: inline-flex;
	align-items: center;
	justify-content: center;
	font-size: 1.25rem;
	cursor: pointer;
	transition: background-color 0.15s;
}

.gc-icon-btn:hover {
	background-color: rgba(60, 64, 67, 0.08);
	color: var(--gc-text);
}

.gc-brand {
	display: flex;
	align-items: center;
	gap: 10px;
	text-decoration: none;
	color: var(--gc-muted);
	font-size: 1.35rem;
	font-weight: 400;
	margin-left: 4px;
}

.gc-brand:hover {
	color: var(--gc-text);
}

.gc-logo-box {
	width: 28px;
	height: 24px;
	background-color: #1e8e3e;
	border-radius: 4px;
	border: 2px solid #fbbc04;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	color: #fff;
	font-size: 0.75rem;
}

.gc-avatar {
	width: 34px;
	height: 34px;
	border-radius: 50%;
	background-color: #1a73e8;
	color: #fff;
	font-weight: 500;
	font-size: 0.95rem;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	cursor: pointer;
	border: none;
	text-transform: uppercase;
}

.gc-layout {
	display: flex;
	padding-top: 64px;
	min-height: 100vh;
}

.gc-sidebar {
	width: var(--sidebar-width);
	padding: 12px 12px 24px 0;
	position: fixed;
	top: 64px;
	bottom: 0;
	left: 0;
	overflow-y: auto;
	transition: width 0.2s ease;
	background-color: var(--gc-bg);
}

.gc-sidebar.collapsed {
	width: 0;
	padding: 0;
	overflow: hidden;
}

.gc-nav-item {
	display: flex;
	align-items: center;
	gap: 16px;
	padding: 10px 24px;
	border-radius: 0 24px 24px 0;
	color: #3c4043;
	text-decoration: none;
	font-size: 0.875rem;
	font-weight: 500;
	transition: background-color 0.15s;
	cursor: pointer;
	border: none;
	background: transparent;
	width: 100%;
	text-align: left;
}

.gc-nav-item:hover {
	background-color: #e8edf5;
	color: var(--gc-text);
}

.gc-nav-item.active {
	background-color: var(--gc-pill-active);
	color: #001d35;
}

.gc-nav-item i {
	font-size: 1.1rem;
	width: 22px;
	text-align: center;
}

.gc-nav-item[aria-expanded="false"] .gc-chevron {
	transform: rotate(180deg);
}

.gc-chevron {
	transition: transform 0.2s ease;
}

.gc-sidebar-divider {
	border-top: 1px solid #e0e3e7;
	margin: 10px 16px;
}

.gc-nav-course {
	padding-top: 7px;
	padding-bottom: 7px;
}

.gc-nav-course-text {
	display: flex;
	flex-direction: column;
	min-width: 0;
	line-height: 1.25;
}

.gc-nav-course-name {
	font-size: 0.875rem;
	font-weight: 500;
	color: #1f1f1f;
}

.gc-nav-course-section {
	font-size: 0.75rem;
	font-weight: 400;
	color: var(--gc-muted);
}

.gc-mini-avatar {
	width: 28px;
	height: 28px;
	border-radius: 50%;
	font-size: 0.8rem;
	font-weight: 500;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	flex-shrink: 0;
	text-transform: uppercase;
}

.gc-avatar-teaching {
	background-color: #f3e8fd;
	color: #7627bb;
}

.gc-avatar-enrolled {
	background-color: #e6f4ea;
	color: #137333;
}

/* Main Shell & Tabs */
.gc-main {
	flex: 1;
	margin-left: var(--sidebar-width);
	padding: 0 28px 40px 24px;
	transition: margin-left 0.2s ease;
}

.gc-main.expanded {
	margin-left: 28px;
}

.gc-detail-shell {
	background-color: var(--gc-surface);
	border-radius: 20px;
	min-height: calc(100vh - 88px);
	box-shadow: 0 1px 2px rgba(0, 0, 0, 0.04);
	overflow: hidden;
}

.gc-tabs-bar {
	border-bottom: 1px solid var(--gc-border);
	padding: 0 28px;
	background: #ffffff;
}

.gc-tabs-bar .nav-link {
	border: none;
	border-bottom: 3px solid transparent;
	color: var(--gc-muted);
	font-weight: 500;
	font-size: 0.9rem;
	padding: 14px 20px;
	border-radius: 0;
	text-decoration: none;
}

.gc-tabs-bar .nav-link:hover {
	background-color: #f8f9fa;
	color: var(--gc-text);
}

.gc-tabs-bar .nav-link.active {
	color: var(--gc-primary);
	border-bottom-color: var(--gc-primary);
	background: transparent;
}

/* Single-Column Stream Content */
.gc-stream-container {
	max-width: 820px;
	margin: 24px auto;
	padding: 0 20px;
}

.gc-stream-banner {
	min-height: 185px;
	border-radius: 14px;
	padding: 24px 28px;
	color: #ffffff;
	display: flex;
	align-items: flex-end;
	justify-content: space-between;
	gap: 16px;
	flex-wrap: wrap;
	margin-bottom: 22px;
}

.gc-stream-banner-teaching {
	background-color: #1967d2;
}

.gc-stream-banner-enrolled {
	background-color: #137333;
}

.gc-code-pill {
	display: inline-flex;
	align-items: center;
	gap: 8px;
	background-color: rgba(255, 255, 255, 0.18);
	backdrop-filter: blur(4px);
	border: 1px solid rgba(255, 255, 255, 0.35);
	border-radius: 20px;
	padding: 6px 14px;
	color: #ffffff;
	font-size: 0.85rem;
	flex-shrink: 0;
}

.gc-code-copy-btn {
	background: transparent;
	border: none;
	color: #ffffff;
	padding: 0 2px;
	cursor: pointer;
	font-size: 0.95rem;
	line-height: 1;
}

.gc-stream-card {
	background: #ffffff;
	border: 1px solid var(--gc-border);
	border-radius: 12px;
	padding: 16px 20px;
	margin-bottom: 16px;
}

/* Action Buttons */
.gc-stream-actions {
	display: flex;
	align-items: center;
	gap: 12px;
	margin-bottom: 18px;
}

.gc-btn-new-ann {
	display: inline-flex;
	align-items: center;
	gap: 10px;
	background-color: #c2e7ff;
	color: #001d35;
	border: none;
	border-radius: 24px;
	padding: 11px 22px;
	font-size: 0.9rem;
	font-weight: 500;
	cursor: pointer;
	transition: background-color 0.15s, box-shadow 0.15s;
}

.gc-btn-new-ann:hover {
	background-color: #b3dcf7;
	box-shadow: 0 1px 3px rgba(0, 0, 0, 0.14);
}

.gc-btn-repost {
	display: inline-flex;
	align-items: center;
	gap: 8px;
	background-color: #ffffff;
	color: #1f1f1f;
	border: 1px solid var(--gc-border);
	border-radius: 24px;
	padding: 10px 20px;
	font-size: 0.9rem;
	font-weight: 500;
	cursor: pointer;
}

.gc-btn-repost:hover {
	background-color: #f1f3f4;
}

.gc-post-avatar {
	width: 38px;
	height: 38px;
	border-radius: 50%;
	background-color: #1967d2;
	color: #ffffff;
	font-weight: 500;
	font-size: 1rem;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	flex-shrink: 0;
	text-transform: uppercase;
	overflow: hidden;
}

.gc-comment-avatar {
	width: 32px;
	height: 32px;
	border-radius: 50%;
	background-color: #5f6368;
	color: #ffffff;
	font-weight: 500;
	font-size: 0.85rem;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	flex-shrink: 0;
	text-transform: uppercase;
	overflow: hidden;
}

/* Attachments */
.gc-attach-card {
	display: flex;
	align-items: center;
	justify-content: space-between;
	border: 1px solid var(--gc-border);
	border-radius: 10px;
	overflow: hidden;
	background: #ffffff;
	text-decoration: none;
	color: inherit;
	transition: background-color 0.15s;
	max-width: 380px;
	width: 100%;
}

.gc-attach-card:hover {
	background-color: #f8fafd;
	color: inherit;
}

.gc-attach-info {
	padding: 12px 16px;
	min-width: 0;
	flex: 1;
	text-align: left;
}

.gc-attach-title {
	font-size: 0.9rem;
	font-weight: 500;
	color: #1f1f1f;
	text-decoration: underline;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
	display: block;
}

.gc-attach-sub {
	font-size: 0.78rem;
	color: var(--gc-muted);
	margin-top: 2px;
}

.gc-attach-thumb {
	width: 84px;
	height: 68px;
	border-left: 1px solid #e8eaed;
	display: flex;
	align-items: center;
	justify-content: center;
	background-color: #f8fafd;
	flex-shrink: 0;
	font-size: 1.6rem;
}

/* Comments */
.gc-comment-count-btn {
	background: transparent;
	border: none;
	color: var(--gc-primary);
	font-size: 0.85rem;
	font-weight: 500;
	display: inline-flex;
	align-items: center;
	gap: 8px;
	padding: 6px 10px;
	border-radius: 8px;
	cursor: pointer;
}

.gc-comment-count-btn:hover {
	background-color: #edf2fa;
}

.gc-comment-input {
	border-radius: 24px;
	border: 1px solid var(--gc-border);
	padding: 9px 16px;
	font-size: 0.875rem;
}

.gc-comment-input:focus {
	border-color: var(--gc-primary);
	box-shadow: none;
}

/* Modals */
.gc-post-modal .modal-content {
	border-radius: 16px;
	border: none;
	padding: 20px 24px 18px;
	box-shadow: 0 12px 36px rgba(0, 0, 0, 0.22);
}

.gc-comments-modal .modal-content {
	border-radius: 20px;
	border: none;
	padding: 20px 24px;
	box-shadow: 0 12px 36px rgba(0, 0, 0, 0.22);
}

.gc-post-editor-box {
	background-color: #f0f4f9;
	border-bottom: 1px solid #444746;
	border-radius: 6px 6px 0 0;
	padding: 12px 16px 8px;
}

.gc-post-editor-box:focus-within {
	border-bottom: 2px solid var(--gc-primary);
}

.gc-post-editor-box textarea {
	background: transparent;
	border: none;
	outline: none;
	width: 100%;
	resize: vertical;
	font-size: 0.92rem;
	color: #1f1f1f;
}

.gc-attach-circle-btn {
	width: 40px;
	height: 40px;
	border-radius: 50%;
	border: 1px solid var(--gc-border);
	background: #ffffff;
	color: #444746;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	font-size: 1.05rem;
	cursor: pointer;
}

.gc-attach-circle-btn:hover {
	background-color: #f1f3f4;
	color: #1f1f1f;
}

.gc-repost-item {
	display: flex;
	align-items: flex-start;
	gap: 12px;
	padding: 12px 14px;
	border: 1px solid #e8eaed;
	border-radius: 10px;
	cursor: pointer;
	transition: background-color 0.15s, border-color 0.15s;
}

.gc-repost-item:hover {
	background-color: #f8fafd;
}

.gc-repost-item.selected {
	background-color: #e8f0fe;
	border-color: var(--gc-primary);
}

.gc-btn-pill {
	background-color: var(--gc-primary);
	color: #fff;
	border: none;
	padding: 8px 22px;
	border-radius: 20px;
	font-size: 0.875rem;
	font-weight: 500;
}

.gc-btn-pill:hover {
	background-color: var(--gc-primary-hover);
	color: #fff;
}

.gc-btn-pill:disabled {
	background-color: #e3e3e3;
	color: #9aa0a6;
	cursor: not-allowed;
}

.gc-btn-text {
	background: transparent;
	color: var(--gc-primary);
	border: none;
	padding: 8px 16px;
	border-radius: 20px;
	font-size: 0.875rem;
	font-weight: 500;
}

.gc-btn-text:hover {
	background-color: #edf2fa;
}

.dropdown-menu {
	border-radius: 12px;
	border: 1px solid var(--gc-border);
	box-shadow: 0 4px 16px rgba(0, 0, 0, 0.12);
}

/* Stream card dropdown မပြတ်အောင်နဲ့ အောက်က card အပေါ်မှာ ပေါ်နေအောင် */
.gc-stream-card, .gc-post-card {
	overflow: visible !important;
	position: relative;
}

.gc-stream-card:has(.dropdown-menu.show),
.gc-post-card:has(.dropdown-menu.show) {
	z-index: 100;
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
                <jsp:param name="activeTab" value="stream" />
            </jsp:include>

            <div class="gc-stream-container">

                <!-- Class Banner -->
                <div class="gc-stream-banner ${isTeacher ? 'gc-stream-banner-teaching' : 'gc-stream-banner-enrolled'}">
                    <div>
                        <h1 class="fw-normal mb-1" style="font-size: 2rem;">${course.name}</h1>
                        <c:if test="${not empty course.section}">
                            <div class="fs-6 opacity-90">${course.section}</div>
                        </c:if>
                        <c:if test="${not empty course.description}">
                            <div class="small opacity-75 mt-1">${course.description}</div>
                        </c:if>
                    </div>

                    <c:if test="${isTeacher}">
                        <div class="gc-code-pill">
                            <span>Class code: <strong>${course.classCode}</strong></span>
                            <button type="button" class="gc-code-copy-btn copy-stream-code"
                                    data-code="${course.classCode}" title="Copy class code">
                                <i class="bi bi-clipboard"></i>
                            </button>
                        </div>
                    </c:if>
                </div>

                <!-- New announcement & Repost Buttons -->
                <div class="gc-stream-actions">
                    <button type="button" class="gc-btn-new-ann" id="btnNewAnnouncement">
                        <i class="bi bi-pencil"></i>
                        <span>New announcement</span>
                    </button>
                    <button type="button" class="gc-btn-repost"
                            data-bs-toggle="modal" data-bs-target="#repostModal">
                        <i class="bi bi-arrow-repeat"></i>
                        <span>Repost</span>
                    </button>
                </div>

                <!-- Unified Stream Feed (Announcements + Materials + Assignments) -->
                <c:choose>
                    <c:when test="${empty streamItems}">
                        <div class="gc-stream-card text-center py-5">
                            <i class="bi bi-chat-square-text text-muted" style="font-size: 2.2rem;"></i>
                            <p class="text-muted mt-2 mb-0 small">
                                This is where you can talk to your class. Post an announcement to get started.
                            </p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="item" items="${streamItems}">

                            <!-- 1. MATERIAL STREAM CARD -->
                            <c:if test="${item.type == 'MATERIAL'}">
                                <c:set var="mat" value="${item.material}" />
                                <div class="gc-stream-card p-0 overflow-hidden">
                                    <div class="py-3 px-4 d-flex align-items-center justify-content-between"
                                         style="transition: background-color 0.15s;">
                                        <form action="${pageContext.request.contextPath}/classwork/material/detail"
                                              method="post" class="flex-grow-1 m-0">
                                            <input type="hidden" name="materialId" value="${mat.id}">
                                            <button type="submit" class="btn btn-link text-decoration-none p-0 w-100 text-start d-flex align-items-center gap-3">
                                                <span class="gc-post-avatar" style="background-color: #f3e8fd; color: #6b4c9a;">
                                                    <i class="bi bi-journal-bookmark"></i>
                                                </span>
                                                <div>
                                                    <div class="small fw-medium text-dark">
                                                        ${mat.userName} posted a new material: ${mat.title}
                                                    </div>
                                                    <div class="text-muted" style="font-size: 0.75rem;">
                                                        ${mat.formattedDate}
                                                    </div>
                                                </div>
                                            </button>
                                        </form>

                                        <c:if test="${isTeacher}">
                                            <div class="dropdown">
                                                <button class="gc-icon-btn" style="width:32px; height:32px; font-size:1rem;"
                                                        type="button" data-bs-toggle="dropdown">
                                                    <i class="bi bi-three-dots-vertical"></i>
                                                </button>
                                                <ul class="dropdown-menu dropdown-menu-end">
                                                    <li>
                                                        <form action="${pageContext.request.contextPath}/classwork/material/edit"
                                                              method="post" class="m-0">
                                                            <input type="hidden" name="materialId" value="${mat.id}">
                                                            <button type="submit" class="dropdown-item small">
                                                                <i class="bi bi-pencil me-2"></i>Edit
                                                            </button>
                                                        </form>
                                                    </li>
                                                    <li>
                                                        <form action="${pageContext.request.contextPath}/classwork/material/delete"
                                                              method="post" class="m-0"
                                                              onsubmit="return confirm('Delete this material?');">
                                                            <input type="hidden" name="materialId" value="${mat.id}">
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

                                    <!-- Material Comment Count Footer -->
                                    <c:if test="${fn:length(mat.comments) > 0}">
                                        <div class="border-top px-4 py-2 bg-white">
                                            <form action="${pageContext.request.contextPath}/classwork/material/detail"
                                                  method="post" class="m-0">
                                                <input type="hidden" name="materialId" value="${mat.id}">
                                                <button type="submit" class="gc-comment-count-btn">
                                                    <i class="bi bi-chat-left-text"></i>
                                                    <span>
                                                        ${fn:length(mat.comments)}
                                                        ${fn:length(mat.comments) == 1 ? 'class comment' : 'class comments'}
                                                    </span>
                                                </button>
                                            </form>
                                        </div>
                                    </c:if>
                                </div>
                            </c:if>

                            <!-- 2. ASSIGNMENT STREAM CARD -->
                            <c:if test="${item.type == 'ASSIGNMENT'}">
                                <c:set var="asg" value="${item.assignment}" />
                                <div class="gc-stream-card p-0 overflow-hidden">
                                    <div class="py-3 px-4 d-flex align-items-center justify-content-between">
                                        <form action="${pageContext.request.contextPath}/classwork/assignment/detail"
                                              method="post" class="flex-grow-1 m-0">
                                            <input type="hidden" name="assignmentId" value="${asg.id}">
                                            <button type="submit"
                                                    class="btn btn-link text-decoration-none p-0 w-100 text-start d-flex align-items-center gap-3">
                                                <span class="gc-post-avatar"
                                                      style="background-color: #1967d2; color: #ffffff;">
                                                    <i class="bi bi-clipboard-check"></i>
                                                </span>
                                                <div>
                                                    <div class="fw-medium small text-dark">
                                                        ${course.teacherName} posted a new assignment: ${asg.title}
                                                    </div>
                                                    <div class="text-muted" style="font-size: 0.78rem;">
                                                        ${asg.formattedDate}
                                                        <c:if test="${not empty asg.formattedDueDate}">
                                                            &bull; Due ${asg.formattedDueDate}
                                                        </c:if>
                                                    </div>
                                                </div>
                                            </button>
                                        </form>

                                        <c:if test="${isTeacher}">
                                            <div class="dropdown">
                                                <button class="gc-icon-btn"
                                                        style="width: 32px; height: 32px; font-size: 0.95rem;"
                                                        type="button" data-bs-toggle="dropdown">
                                                    <i class="bi bi-three-dots-vertical"></i>
                                                </button>
                                                <ul class="dropdown-menu dropdown-menu-end">
                                                    <li>
                                                        <form action="${pageContext.request.contextPath}/classwork/assignment/edit"
                                                              method="post" class="m-0">
                                                            <input type="hidden" name="assignmentId" value="${asg.id}">
                                                            <button type="submit" class="dropdown-item small">
                                                                <i class="bi bi-pencil me-2"></i>Edit
                                                            </button>
                                                        </form>
                                                    </li>
                                                    <li>
                                                        <form action="${pageContext.request.contextPath}/classwork/assignment/delete"
                                                              method="post" class="m-0"
                                                              onsubmit="return confirm('Delete this assignment?');">
                                                            <input type="hidden" name="assignmentId" value="${asg.id}">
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

                                    <!-- Assignment Comment Count Footer -->
                                    <c:if test="${fn:length(asg.comments) > 0}">
                                        <div class="border-top px-4 py-2 bg-white">
                                            <form action="${pageContext.request.contextPath}/classwork/assignment/detail"
                                                  method="post" class="m-0">
                                                <input type="hidden" name="assignmentId" value="${asg.id}">
                                                <button type="submit" class="gc-comment-count-btn">
                                                    <i class="bi bi-chat-left-text"></i>
                                                    <span>
                                                        ${fn:length(asg.comments)}
                                                        ${fn:length(asg.comments) == 1 ? 'class comment' : 'class comments'}
                                                    </span>
                                                </button>
                                            </form>
                                        </div>
                                    </c:if>
                                </div>
                            </c:if>

                            <!-- 3. ANNOUNCEMENT STREAM CARD -->
                            <c:if test="${item.type == 'ANNOUNCEMENT'}">
                                <c:set var="ann" value="${item.announcement}" />
                                <div class="gc-stream-card p-0 overflow-hidden">
                                    <div class="p-3 px-4">
                                        <div class="d-flex justify-content-between align-items-start mb-2">
                                            <div class="d-flex align-items-center gap-3">
                                                <span class="gc-post-avatar">
                                                    <c:choose>
                                                        <c:when test="${not empty ann.userProfileImage}">
                                                            <img src="${pageContext.request.contextPath}/settings/profile-image?name=${ann.userProfileImage}"
                                                                 alt="${ann.userName}"
                                                                 style="width: 100%; height: 100%; object-fit: cover; display: block;">
                                                        </c:when>
                                                        <c:otherwise>${fn:substring(ann.userName, 0, 1)}</c:otherwise>
                                                    </c:choose>
                                                </span>
                                                <div>
                                                    <div class="fw-medium small text-dark">${ann.userName}</div>
                                                    <div class="text-muted" style="font-size: 0.75rem;">${ann.formattedDate}</div>
                                                </div>
                                            </div>

                                            <c:if test="${ann.userId == sessionScope.loginUser.id or isTeacher}">
                                                <div class="dropdown">
                                                    <button class="gc-icon-btn" style="width:32px; height:32px; font-size:1rem;"
                                                            type="button" data-bs-toggle="dropdown">
                                                        <i class="bi bi-three-dots-vertical"></i>
                                                    </button>
                                                    <ul class="dropdown-menu dropdown-menu-end">
                                                        <c:if test="${ann.userId == sessionScope.loginUser.id}">
                                                            <li>
                                                                <button type="button" class="dropdown-item edit-ann-btn"
                                                                        data-id="${ann.id}"
                                                                        data-content="${fn:escapeXml(ann.content)}">
                                                                    <i class="bi bi-pencil me-2"></i>Edit
                                                                </button>
                                                            </li>
                                                        </c:if>
                                                        <li>
                                                            <form action="${pageContext.request.contextPath}/announcement/delete"
                                                                  method="post"
                                                                  onsubmit="return confirm('Delete this announcement?');">
                                                                <input type="hidden" name="announcementId" value="${ann.id}">
                                                                <input type="hidden" name="courseId" value="${course.id}">
                                                                <button type="submit" class="dropdown-item text-danger">
                                                                    <i class="bi bi-trash me-2"></i>Delete
                                                                </button>
                                                            </form>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </c:if>
                                        </div>

                                        <c:if test="${not empty ann.content}">
                                            <div class="small text-dark mb-3" style="white-space: pre-wrap;">${ann.content}</div>
                                        </c:if>

                                        <c:if test="${not empty ann.attachments}">
                                            <div class="d-flex flex-wrap gap-3 mb-2">
                                                <c:forEach var="att" items="${ann.attachments}">
                                                    <c:choose>
                                                        <c:when test="${att.attachmentType == 'FILE'}">
                                                            <form action="${pageContext.request.contextPath}/announcement/attachment/download"
                                                                  method="post" class="m-0" style="max-width: 340px; width: 100%;">
                                                                <input type="hidden" name="attachmentId" value="${att.id}">
                                                                <button type="submit" class="gc-attach-card p-0">
                                                                    <span class="gc-attach-info">
                                                                        <span class="gc-attach-title" title="${att.title}">${att.title}</span>
                                                                        <span class="gc-attach-sub">${att.fileType}</span>
                                                                    </span>
                                                                    <span class="gc-attach-thumb text-primary">
                                                                        <i class="bi bi-file-earmark-arrow-down-fill"></i>
                                                                    </span>
                                                                </button>
                                                            </form>
                                                        </c:when>
                                                        <c:when test="${att.attachmentType == 'YOUTUBE'}">
                                                            <a href="${att.filePath}" target="_blank" class="gc-attach-card" style="max-width: 340px;">
                                                                <span class="gc-attach-info">
                                                                    <span class="gc-attach-title" title="${att.title}">${att.title}</span>
                                                                    <span class="gc-attach-sub">YouTube video</span>
                                                                </span>
                                                                <span class="gc-attach-thumb text-danger">
                                                                    <i class="bi bi-youtube"></i>
                                                                </span>
                                                            </a>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <a href="${att.filePath}" target="_blank" class="gc-attach-card" style="max-width: 340px;">
                                                                <span class="gc-attach-info">
                                                                    <span class="gc-attach-title" title="${att.title}">${att.title}</span>
                                                                    <span class="gc-attach-sub">Link</span>
                                                                </span>
                                                                <span class="gc-attach-thumb text-secondary">
                                                                    <i class="bi bi-link-45deg"></i>
                                                                </span>
                                                            </a>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </c:forEach>
                                            </div>
                                        </c:if>

                                        <div class="d-none" id="attData-${ann.id}">
                                            <c:forEach var="att" items="${ann.attachments}">
                                                <span data-id="${att.id}"
                                                      data-type="${att.attachmentType}"
                                                      data-title="${fn:escapeXml(att.title)}"
                                                      data-filetype="${fn:escapeXml(att.fileType)}"></span>
                                            </c:forEach>
                                        </div>
                                    </div>

                                    <div class="border-top px-4 py-2 bg-white">
                                        <c:choose>
                                            <c:when test="${fn:length(ann.comments) > 0}">
                                                <button type="button" class="gc-comment-count-btn"
                                                        data-bs-toggle="modal"
                                                        data-bs-target="#commentsModal-${ann.id}">
                                                    <i class="bi bi-chat-left-text"></i>
                                                    <span>
                                                        ${fn:length(ann.comments)}
                                                        ${fn:length(ann.comments) == 1 ? 'class comment' : 'class comments'}
                                                    </span>
                                                </button>
                                            </c:when>
                                            <c:otherwise>
                                                <form action="${pageContext.request.contextPath}/announcement/comment/create"
                                                      method="post" class="d-flex align-items-center gap-2 py-1">
                                                    <input type="hidden" name="courseId" value="${course.id}">
                                                    <input type="hidden" name="announcementId" value="${ann.id}">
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
                                                    <button type="submit" class="gc-icon-btn text-muted" style="width:36px; height:36px;">
                                                        <i class="bi bi-send" style="font-size: 1rem;"></i>
                                                    </button>
                                                </form>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>

                                <!-- Class Comments Modal -->
                                <div class="modal fade gc-comments-modal" id="commentsModal-${ann.id}" tabindex="-1" aria-hidden="true">
                                    <div class="modal-dialog modal-dialog-centered modal-lg" style="max-width: 680px;">
                                        <div class="modal-content">
                                            <div class="d-flex justify-content-between align-items-center mb-3">
                                                <h5 class="fw-normal m-0">Class comments</h5>
                                                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                            </div>

                                            <div class="mb-3" style="max-height: 360px; overflow-y: auto;">
                                                <c:forEach var="cmt" items="${ann.comments}">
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
                                                                                <form action="${pageContext.request.contextPath}/announcement/comment/delete"
                                                                                      method="post" class="m-0">
                                                                                    <input type="hidden" name="commentId" value="${cmt.id}">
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
                                                            <div class="small text-dark mt-1" style="white-space: pre-wrap;">${cmt.content}</div>
                                                        </div>
                                                    </div>
                                                </c:forEach>
                                            </div>

                                            <form action="${pageContext.request.contextPath}/announcement/comment/create"
                                                  method="post" class="d-flex align-items-center gap-2 pt-2 border-top">
                                                <input type="hidden" name="courseId" value="${course.id}">
                                                <input type="hidden" name="announcementId" value="${ann.id}">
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
                            </c:if>

                        </c:forEach>
                    </c:otherwise>
                </c:choose>

            </div>
        </div>
    </main>
</div>

<!-- Single Post Modal (Create & Edit) -->
<div class="modal fade gc-post-modal" id="postModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg" style="max-width: 680px;">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/announcement/create"
                  method="post" enctype="multipart/form-data" id="postForm">
                <input type="hidden" name="courseId" value="${course.id}">
                <input type="hidden" name="announcementId" id="postAnnId">

                <h5 class="fw-normal mb-3" id="postModalTitle" style="font-size: 1.3rem;">Post</h5>

                <div class="gc-post-editor-box mb-3">
                    <textarea name="content" id="postContentInput" rows="4"
                              placeholder="Announce something to your class"></textarea>
                </div>

                <div id="linkInputBox" class="d-none mb-3 p-3 bg-light rounded-3 border">
                    <label class="form-label small fw-medium mb-1" id="linkBoxLabel">Add link</label>
                    <div class="input-group input-group-sm">
                        <input type="text" id="tempLinkUrl" class="form-control" placeholder="https://...">
                        <button type="button" class="btn btn-primary" id="confirmAddLinkBtn">Add</button>
                        <button type="button" class="btn btn-outline-secondary" id="cancelAddLinkBtn">Cancel</button>
                    </div>
                </div>

                <div id="attachmentPreviewList" class="d-flex flex-column gap-2 mb-3"></div>
                <input type="file" name="files" id="postFileInput" multiple class="d-none">
                <div id="hiddenInputsContainer"></div>

                <div class="d-flex justify-content-between align-items-center pt-2">
                    <div class="d-flex align-items-center gap-2">
                        <button type="button" class="gc-attach-circle-btn" id="btnAddYoutube" title="Add YouTube link">
                            <i class="bi bi-youtube text-danger"></i>
                        </button>
                        <button type="button" class="gc-attach-circle-btn" id="btnUploadFile" title="Upload file">
                            <i class="bi bi-upload"></i>
                        </button>
                        <button type="button" class="gc-attach-circle-btn" id="btnAddLink" title="Add link">
                            <i class="bi bi-link-45deg"></i>
                        </button>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <button type="button" class="gc-btn-text" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="gc-btn-pill" id="postSubmitBtn" disabled>Post</button>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Repost Modal -->
<div class="modal fade gc-post-modal" id="repostModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg" style="max-width: 620px;">
        <div class="modal-content">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h5 class="fw-normal m-0" style="font-size: 1.3rem;">Select post to repost</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="d-flex flex-column gap-2 mb-3" style="max-height: 360px; overflow-y: auto;">
                <c:choose>
                    <c:when test="${empty announcements}">
                        <div class="text-center text-muted py-4 small">
                            No posts available to repost in this class yet.
                        </div>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="ann" items="${announcements}">
                            <div class="gc-repost-item" data-content="${fn:escapeXml(ann.content)}">
                                <span class="gc-comment-avatar" style="background-color: #1967d2;">
                                    <c:choose>
                                        <c:when test="${not empty ann.userProfileImage}">
                                            <img src="${pageContext.request.contextPath}/settings/profile-image?name=${ann.userProfileImage}"
                                                 alt="${ann.userName}"
                                                 style="width: 100%; height: 100%; object-fit: cover; display: block;">
                                        </c:when>
                                        <c:otherwise>${fn:substring(ann.userName, 0, 1)}</c:otherwise>
                                    </c:choose>
                                </span>
                                <div class="flex-grow-1 min-width-0">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <span class="fw-medium small text-dark">${ann.userName}</span>
                                        <span class="text-muted" style="font-size: 0.75rem;">${ann.formattedDate}</span>
                                    </div>
                                    <div class="small text-muted text-truncate mt-1">
                                        ${not empty ann.content ? ann.content : '(Attachment only)'}
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </div>
            <div class="d-flex justify-content-end gap-2 pt-2 border-top">
                <button type="button" class="gc-btn-text" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="gc-btn-pill" id="confirmRepostBtn" disabled>Repost</button>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    const ctxPath = '${pageContext.request.contextPath}';

    document.querySelectorAll('.copy-stream-code').forEach(function (btn) {
        btn.addEventListener('click', function () {
            navigator.clipboard.writeText(this.getAttribute('data-code'));
            this.innerHTML = '<i class="bi bi-check2 text-success"></i>';
        });
    });

    var postModalEl = document.getElementById('postModal');
    var postModal = new bootstrap.Modal(postModalEl);
    var postForm = document.getElementById('postForm');
    var postModalTitle = document.getElementById('postModalTitle');
    var postAnnId = document.getElementById('postAnnId');
    var postContentInput = document.getElementById('postContentInput');
    var postSubmitBtn = document.getElementById('postSubmitBtn');
    var postFileInput = document.getElementById('postFileInput');
    var previewList = document.getElementById('attachmentPreviewList');
    var hiddenContainer = document.getElementById('hiddenInputsContainer');
    var linkInputBox = document.getElementById('linkInputBox');
    var linkBoxLabel = document.getElementById('linkBoxLabel');
    var tempLinkUrl = document.getElementById('tempLinkUrl');
    var linkMode = 'LINK';

    var existingAtts = [];
    var removedAttIds = [];
    var selectedFiles = new DataTransfer();
    var addedLinks = [];

    function resetPostState() {
        postForm.reset();
        existingAtts = [];
        removedAttIds = [];
        selectedFiles = new DataTransfer();
        postFileInput.files = selectedFiles.files;
        addedLinks = [];
        linkInputBox.classList.add('d-none');
    }

    function openCreateMode(prefillText) {
        resetPostState();
        postForm.action = ctxPath + '/announcement/create';
        postModalTitle.textContent = 'Post';
        postSubmitBtn.textContent = 'Post';
        postAnnId.value = '';
        postContentInput.value = prefillText || '';
        renderAttachments();
        postModal.show();
    }

    function openEditMode(annId, content) {
        resetPostState();
        postForm.action = ctxPath + '/announcement/update';
        postModalTitle.textContent = 'Edit post';
        postSubmitBtn.textContent = 'Save';
        postAnnId.value = annId;
        postContentInput.value = content || '';

        var dataBox = document.getElementById('attData-' + annId);
        if (dataBox) {
            dataBox.querySelectorAll('span').forEach(function (sp) {
                existingAtts.push({
                    id: sp.getAttribute('data-id'),
                    type: sp.getAttribute('data-type'),
                    title: sp.getAttribute('data-title'),
                    fileType: sp.getAttribute('data-filetype')
                });
            });
        }
        renderAttachments();
        postModal.show();
    }

    document.getElementById('btnNewAnnouncement').addEventListener('click', function () {
        openCreateMode('');
    });

    document.querySelectorAll('.edit-ann-btn').forEach(function (btn) {
        btn.addEventListener('click', function () {
            openEditMode(this.getAttribute('data-id'), this.getAttribute('data-content'));
        });
    });

    function updateSubmitState() {
        var hasText = postContentInput.value.trim().length > 0;
        var hasAtts = existingAtts.length > 0 || selectedFiles.files.length > 0 || addedLinks.length > 0;
        postSubmitBtn.disabled = !(hasText || hasAtts);
    }

    postContentInput.addEventListener('input', updateSubmitState);

    document.getElementById('btnUploadFile').addEventListener('click', function () {
        postFileInput.click();
    });

    postFileInput.addEventListener('change', function () {
        for (var i = 0; i < this.files.length; i++) {
            selectedFiles.items.add(this.files[i]);
        }
        postFileInput.files = selectedFiles.files;
        renderAttachments();
    });

    function showLinkBox(mode, label, placeholder) {
        linkMode = mode;
        linkBoxLabel.textContent = label;
        tempLinkUrl.placeholder = placeholder;
        tempLinkUrl.value = '';
        linkInputBox.classList.remove('d-none');
        tempLinkUrl.focus();
    }

    document.getElementById('btnAddLink').addEventListener('click', function () {
        showLinkBox('LINK', 'Add link', 'https://example.com');
    });

    document.getElementById('btnAddYoutube').addEventListener('click', function () {
        showLinkBox('YOUTUBE', 'Add YouTube video URL', 'https://www.youtube.com/watch?v=...');
    });

    document.getElementById('cancelAddLinkBtn').addEventListener('click', function () {
        linkInputBox.classList.add('d-none');
    });

    document.getElementById('confirmAddLinkBtn').addEventListener('click', function () {
        var url = tempLinkUrl.value.trim();
        if (url.length > 0) {
            addedLinks.push({ type: linkMode, url: url });
            linkInputBox.classList.add('d-none');
            renderAttachments();
        }
    });

    function createAttachRow(title, subtitle, iconHtml, onRemove) {
        var row = document.createElement('div');
        row.className = 'd-flex align-items-center gap-2';
        row.innerHTML =
            '<div class="gc-attach-card flex-grow-1" style="max-width: 100%;">' +
                '<div class="gc-attach-info">' +
                    '<span class="gc-attach-title">' + escapeHtml(title) + '</span>' +
                    '<span class="gc-attach-sub">' + escapeHtml(subtitle) + '</span>' +
                '</div>' +
                '<div class="gc-attach-thumb">' + iconHtml + '</div>' +
            '</div>' +
            '<div class="dropdown">' +
                '<button type="button" class="gc-icon-btn" data-bs-toggle="dropdown" style="width:34px; height:34px; font-size:1rem;">' +
                    '<i class="bi bi-three-dots-vertical"></i>' +
                '</button>' +
                '<ul class="dropdown-menu dropdown-menu-end">' +
                    '<li><button type="button" class="dropdown-item small text-danger remove-att-btn">' +
                        '<i class="bi bi-trash me-2"></i>Remove attachment</button></li>' +
                '</ul>' +
            '</div>';
        row.querySelector('.remove-att-btn').addEventListener('click', onRemove);
        return row;
    }

    function addHiddenInput(name, value) {
        var input = document.createElement('input');
        input.type = 'hidden';
        input.name = name;
        input.value = value;
        hiddenContainer.appendChild(input);
    }

    function renderAttachments() {
        previewList.innerHTML = '';
        hiddenContainer.innerHTML = '';

        removedAttIds.forEach(function (id) {
            addHiddenInput('removeAttachmentIds', id);
        });

        existingAtts.forEach(function (att, index) {
            var icon = att.type === 'YOUTUBE'
                ? '<i class="bi bi-youtube text-danger"></i>'
                : (att.type === 'LINK' ? '<i class="bi bi-link-45deg text-secondary"></i>' : '<i class="bi bi-file-earmark-text-fill text-primary"></i>');

            previewList.appendChild(createAttachRow(att.title, att.fileType || att.type, icon, function () {
                removedAttIds.push(att.id);
                existingAtts.splice(index, 1);
                renderAttachments();
            }));
        });

        for (var i = 0; i < selectedFiles.files.length; i++) {
            (function (index, file) {
                var icon = '<i class="bi bi-file-earmark-text-fill text-primary"></i>';
                previewList.appendChild(createAttachRow(file.name, formatFileSize(file.size), icon, function () {
                    var dt = new DataTransfer();
                    for (var j = 0; j < selectedFiles.files.length; j++) {
                        if (j !== index) dt.items.add(selectedFiles.files[j]);
                    }
                    selectedFiles = dt;
                    postFileInput.files = selectedFiles.files;
                    renderAttachments();
                }));
            })(i, selectedFiles.files[i]);
        }

        addedLinks.forEach(function (item, index) {
            var isYt = item.type === 'YOUTUBE';
            addHiddenInput(isYt ? 'youtubeLinks' : 'links', item.url);
            var icon = isYt ? '<i class="bi bi-youtube text-danger"></i>' : '<i class="bi bi-link-45deg text-secondary"></i>';

            previewList.appendChild(createAttachRow(item.url, isYt ? 'YouTube video' : 'Link', icon, function () {
                addedLinks.splice(index, 1);
                renderAttachments();
            }));
        });

        updateSubmitState();
    }

    var repostModalEl = document.getElementById('repostModal');
    var confirmRepostBtn = document.getElementById('confirmRepostBtn');
    var selectedRepostContent = '';

    document.querySelectorAll('.gc-repost-item').forEach(function (item) {
        item.addEventListener('click', function () {
            document.querySelectorAll('.gc-repost-item').forEach(function (el) { el.classList.remove('selected'); });
            this.classList.add('selected');
            selectedRepostContent = this.getAttribute('data-content') || '';
            confirmRepostBtn.disabled = false;
        });
    });

    confirmRepostBtn.addEventListener('click', function () {
        bootstrap.Modal.getInstance(repostModalEl).hide();
        openCreateMode(selectedRepostContent);
    });

    repostModalEl.addEventListener('hidden.bs.modal', function () {
        document.querySelectorAll('.gc-repost-item').forEach(function (el) { el.classList.remove('selected'); });
        selectedRepostContent = '';
        confirmRepostBtn.disabled = true;
    });

    function formatFileSize(bytes) {
        if (bytes < 1024) return bytes + ' B';
        if (bytes < 1048576) return (bytes / 1024).toFixed(1) + ' KB';
        return (bytes / 1048576).toFixed(1) + ' MB';
    }

    function escapeHtml(text) {
        var div = document.createElement('div');
        div.textContent = text;
        return div.innerHTML;
    }
</script>
</body>
</html>