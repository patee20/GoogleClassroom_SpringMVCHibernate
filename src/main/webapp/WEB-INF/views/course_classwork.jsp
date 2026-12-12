<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${course.name} - Classwork</title>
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

        /* Classwork Content */
        .gc-cw-container { max-width: 780px; margin: 28px auto; padding: 0 20px; }
        .gc-cw-card {
            background: #ffffff; border: 1px solid var(--gc-border);
            border-radius: 12px; padding: 14px 18px; margin-bottom: 12px;
            transition: box-shadow 0.15s;
        }
        .gc-cw-card:hover { box-shadow: 0 2px 6px rgba(60, 64, 67, 0.12); }
        .gc-post-avatar {
            width: 38px; height: 38px; border-radius: 50%;
            color: #ffffff; font-size: 1rem;
            display: inline-flex; align-items: center; justify-content: center; flex-shrink: 0;
        }
        .gc-btn-pill {
            background-color: var(--gc-primary); color: #fff; border: none;
            padding: 9px 22px; border-radius: 24px; font-size: 0.9rem; font-weight: 500;
        }
        .gc-btn-pill:hover { background-color: var(--gc-primary-hover); color: #fff; }
        .gc-btn-text {
            background: transparent; color: var(--gc-primary);
            border: none; padding: 8px 16px; border-radius: 20px;
            font-size: 0.875rem; font-weight: 500;
        }
        .gc-btn-text:hover { background-color: #edf2fa; }
        .gc-post-modal .modal-content {
            border-radius: 16px; border: none;
            padding: 20px 24px 18px; box-shadow: 0 12px 36px rgba(0, 0, 0, 0.22);
        }
        .dropdown-menu {
            border-radius: 12px; border: 1px solid var(--gc-border);
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.12);
        }
        .gc-topic-filter-wrap {
            position: relative;
            width: 220px;
            max-width: 100%;
        }
        .gc-topic-filter-select {
            height: 40px;
            border: 1px solid var(--gc-border);
            border-radius: 20px;
            padding-left: 16px;
            font-size: 0.9rem;
            color: var(--gc-text);
            cursor: pointer;
        }
        .gc-topic-filter-select:focus {
            border: 2px solid var(--gc-primary);
            box-shadow: none;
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
                <jsp:param name="activeTab" value="classwork" />
            </jsp:include>

            <div class="gc-cw-container">

                <!-- Classwork Top Toolbar (+ Create & All Topics တစ်တန်းတည်း) -->
                <c:if test="${isTeacher or not empty topics}">
                    <div class="d-flex flex-wrap justify-content-start gap-3 align-items-center gap-3 mb-4">
                        <c:if test="${isTeacher}">
                            <div class="dropdown">
                                <button class="gc-btn-pill d-inline-flex align-items-center gap-2 shadow-sm"
                                        type="button" data-bs-toggle="dropdown">
                                    <i class="bi bi-plus-lg"></i><span>Create</span>
                                </button>
                                <ul class="dropdown-menu mt-1" style="min-width: 200px;">
                                    <li>
                                        <a class="dropdown-item py-2" href="${pageContext.request.contextPath}/classwork/assignment/new">
                                            <i class="bi bi-clipboard-check me-3 text-primary"></i>Assignment
                                        </a>
                                    </li>
                                    <li>
                                        <a class="dropdown-item py-2" href="${pageContext.request.contextPath}/classwork/material/new">
                                            <i class="bi bi-book me-3 text-success"></i>Material
                                        </a>
                                    </li>
										<li><a class="dropdown-item py-2"
											href="${pageContext.request.contextPath}/classwork/assignment/new?type=QUESTION">
												<i class="bi bi-question-circle me-3"
												style="color: #007b83;"></i>Question
										</a></li>
										<li><hr class="dropdown-divider my-1"></li>
                                    <li>
                                        <button class="dropdown-item py-2" type="button" data-bs-toggle="modal" data-bs-target="#createTopicModal">
                                            <i class="bi bi-folder-plus me-3 text-secondary"></i>Topic
                                        </button>
                                    </li>
                                </ul>
                            </div>
                        </c:if>

                        <!-- Topic Filter Form (Teacher ရော Student ပါ သုံးလို့ရသည်) -->
                        <c:if test="${not empty topics}">
                            <form action="${pageContext.request.contextPath}/course/classwork" method="get" class="m-0">
                                <div class="gc-topic-filter-wrap">
                                    <select name="topicId" id="topicFilterSelect"
                                            class="form-select gc-topic-filter-select"
                                            onchange="this.form.submit()">
                                        <option value="" ${empty selectedTopicId ? 'selected' : ''}>All topics</option>
                                        <c:forEach var="t" items="${topics}">
                                            <option value="${t.id}" ${selectedTopicId == t.id ? 'selected' : ''}>${t.name}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                            </form>
                        </c:if>
                    </div>
                </c:if>

                <!-- Empty State -->
                <c:if test="${empty topics and empty materials and empty assignments}">
                    <div class="text-center py-5">
                        <i class="bi bi-journal-text text-muted" style="font-size: 2.8rem;"></i>
                        <h5 class="fw-normal mt-3">This is where you'll assign work</h5>
                        <p class="text-muted small">Create assignments, materials, and organize them into topics.</p>
                    </div>
                </c:if>

                <!-- Check if any uncategorized items exist -->
                <c:set var="hasNoTopic" value="false" />
                <c:forEach var="m" items="${materials}">
                    <c:if test="${empty m.topicId}"><c:set var="hasNoTopic" value="true" /></c:if>
                </c:forEach>
                <c:forEach var="a" items="${assignments}">
                    <c:if test="${empty a.topicId}"><c:set var="hasNoTopic" value="true" /></c:if>
                </c:forEach>

                <!-- No Topic Collapsible Section -->
                <c:if test="${hasNoTopic and empty selectedTopicId}">
                    <div class="mb-4">
                        <div class="d-flex align-items-center justify-content-between border-bottom pb-2 mb-2"
                             style="cursor: pointer;" data-bs-toggle="collapse" data-bs-target="#noTopicSection">
                            <h5 class="fw-normal m-0 text-dark" style="font-size: 1.25rem;">No topic</h5>
                            <i class="bi bi-chevron-up text-muted"></i>
                        </div>

                        <div class="collapse show" id="noTopicSection">
                            <c:forEach var="asg" items="${assignments}">
                                <c:if test="${empty asg.topicId}">
                                    <div class="gc-cw-card d-flex align-items-center justify-content-between py-2 px-3">
                                        <form action="${pageContext.request.contextPath}/classwork/assignment/detail" method="post" class="flex-grow-1 m-0">
                                            <input type="hidden" name="assignmentId" value="${asg.id}">
                                            <button type="submit" class="btn btn-link text-decoration-none p-0 w-100 text-start d-flex align-items-center gap-3">
                                                <span class="gc-post-avatar" style="background-color: #1967d2;">
                                                    <i class="bi bi-clipboard-check"></i>
                                                </span>
                                                <span class="fw-medium small text-dark">${asg.title}</span>
                                            </button>
                                        </form>
                                        <div class="d-flex align-items-center gap-2">
                                            <span class="text-muted" style="font-size: 0.78rem;">
                                                ${not empty asg.formattedDueDate ? 'Due ' : 'Posted '}${not empty asg.formattedDueDate ? asg.formattedDueDate : asg.formattedDate}
                                            </span>
                                            <c:if test="${isTeacher}">
                                                <div class="dropdown">
                                                    <button class="gc-icon-btn" style="width:32px; height:32px; font-size:0.95rem;" type="button" data-bs-toggle="dropdown">
                                                        <i class="bi bi-three-dots-vertical"></i>
                                                    </button>
                                                    <ul class="dropdown-menu dropdown-menu-end">
                                                        <li>
                                                            <form action="${pageContext.request.contextPath}/classwork/assignment/edit" method="post" class="m-0">
                                                                <input type="hidden" name="assignmentId" value="${asg.id}">
                                                                <button type="submit" class="dropdown-item small">
                                                                    <i class="bi bi-pencil me-2"></i>Edit
                                                                </button>
                                                            </form>
                                                        </li>
                                                        <li>
                                                            <form action="${pageContext.request.contextPath}/classwork/assignment/delete" method="post"
                                                                  class="m-0" onsubmit="return confirm('Delete this assignment?');">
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
                                    </div>
                                </c:if>
                            </c:forEach>

                            <c:forEach var="mat" items="${materials}">
                                <c:if test="${empty mat.topicId}">
                                    <div class="gc-cw-card d-flex align-items-center justify-content-between py-2 px-3">
                                        <form action="${pageContext.request.contextPath}/classwork/material/detail" method="post" class="flex-grow-1 m-0">
                                            <input type="hidden" name="materialId" value="${mat.id}">
                                            <button type="submit" class="btn btn-link text-decoration-none p-0 w-100 text-start d-flex align-items-center gap-3">
                                                <span class="gc-post-avatar" style="background-color: #f3e8fd; color: #6b4c9a;">
                                                    <i class="bi bi-journal-bookmark"></i>
                                                </span>
                                                <span class="fw-medium small text-dark">${mat.title}</span>
                                            </button>
                                        </form>
                                        <div class="d-flex align-items-center gap-2">
                                            <span class="text-muted" style="font-size: 0.78rem;">Posted ${mat.formattedDate}</span>
                                            <c:if test="${isTeacher}">
                                                <div class="dropdown">
                                                    <button class="gc-icon-btn" style="width:32px; height:32px; font-size:0.95rem;" type="button" data-bs-toggle="dropdown">
                                                        <i class="bi bi-three-dots-vertical"></i>
                                                    </button>
                                                    <ul class="dropdown-menu dropdown-menu-end">
                                                        <li>
                                                            <form action="${pageContext.request.contextPath}/classwork/material/edit" method="post" class="m-0">
                                                                <input type="hidden" name="materialId" value="${mat.id}">
                                                                <button type="submit" class="dropdown-item small">
                                                                    <i class="bi bi-pencil me-2"></i>Edit
                                                                </button>
                                                            </form>
                                                        </li>
                                                        <li>
                                                            <form action="${pageContext.request.contextPath}/classwork/material/delete" method="post"
                                                                  class="m-0" onsubmit="return confirm('Delete this material?');">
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
                                    </div>
                                </c:if>
                            </c:forEach>
                        </div>
                    </div>
                </c:if>

                <!-- Grouped by Topics -->
                <c:forEach var="topic" items="${topics}">
                    <c:if test="${empty selectedTopicId or selectedTopicId == topic.id}">
                        <div class="mt-4 mb-4">
                        <!-- Topic Header (Collapsible + 3-dots Rename/Delete) -->
                        <div class="d-flex align-items-center justify-content-between border-bottom pb-2 mb-2">
                            <div class="flex-grow-1 d-flex align-items-center justify-content-between pe-2"
                                 style="cursor: pointer;" data-bs-toggle="collapse"
                                 data-bs-target="#topicSection-${topic.id}" aria-expanded="true">
                                <h5 class="fw-normal m-0 text-dark" style="font-size: 1.25rem;">${topic.name}</h5>
                                <i class="bi bi-chevron-up text-muted gc-topic-chevron"></i>
                            </div>

                            <c:if test="${isTeacher}">
                                <div class="dropdown">
                                    <button class="gc-icon-btn" style="width:34px; height:34px; font-size:1rem;"
                                            type="button" data-bs-toggle="dropdown" title="Topic options">
                                        <i class="bi bi-three-dots-vertical"></i>
                                    </button>
                                    <ul class="dropdown-menu dropdown-menu-end">
                                        <li>
                                            <button type="button"
														class="dropdown-item small" data-bs-toggle="modal"
														data-bs-target="#renameTopicModal_${topic.id}">
														<i class="bi bi-pencil me-2"></i>Rename
													</button>
										</li>
                                        <li>
                                            <form action="${pageContext.request.contextPath}/classwork/topic/delete" method="post"
                                                  class="m-0" onsubmit="return confirm('Delete this topic?');">
                                                <input type="hidden" name="topicId" value="${topic.id}">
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

                        <!-- Collapsible Topic Body -->
                        <div class="collapse show" id="topicSection-${topic.id}">
                            <c:forEach var="asg" items="${assignments}">
                                <c:if test="${asg.topicId == topic.id}">
                                    <div class="gc-cw-card d-flex align-items-center justify-content-between py-2 px-3">
											<form action="${pageContext.request.contextPath}/classwork/assignment/detail" method="post" class="flex-grow-1 m-0">
												<input type="hidden" name="assignmentId" value="${asg.id}">
												<button type="submit"
													class="btn btn-link text-decoration-none p-0 w-100 text-start d-flex align-items-center gap-3">
													<span class="gc-post-avatar"
														style="background-color: #1967d2;"> <i
														class="bi bi-clipboard-check"></i>
													</span> <span class="fw-medium small text-dark">${asg.title}</span>
												</button>
											</form>
											<div class="d-flex align-items-center gap-2">
                                            <span class="text-muted" style="font-size: 0.78rem;">
                                                ${not empty asg.formattedDueDate ? 'Due ' : 'Posted '}${not empty asg.formattedDueDate ? asg.formattedDueDate : asg.formattedDate}
                                            </span>
                                            <c:if test="${isTeacher}">
                                                <div class="dropdown">
                                                    <button class="gc-icon-btn" style="width:32px; height:32px; font-size:0.95rem;" type="button" data-bs-toggle="dropdown">
                                                        <i class="bi bi-three-dots-vertical"></i>
                                                    </button>
                                                    <ul class="dropdown-menu dropdown-menu-end">
                                                        <li>
                                                            <form action="${pageContext.request.contextPath}/classwork/assignment/edit" method="post" class="m-0">
                                                                <input type="hidden" name="assignmentId" value="${asg.id}">
                                                                <button type="submit" class="dropdown-item small">
                                                                    <i class="bi bi-pencil me-2"></i>Edit
                                                                </button>
                                                            </form>
                                                        </li>
                                                        <li>
                                                            <form action="${pageContext.request.contextPath}/classwork/assignment/delete" method="post"
                                                                  class="m-0" onsubmit="return confirm('Delete this assignment?');">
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
                                    </div>
                                </c:if>
                            </c:forEach>

                            <c:forEach var="mat" items="${materials}">
                                <c:if test="${mat.topicId == topic.id}">
                                    <div class="gc-cw-card d-flex align-items-center justify-content-between py-2 px-3">
                                        <form action="${pageContext.request.contextPath}/classwork/material/detail" method="post" class="flex-grow-1 m-0">
                                            <input type="hidden" name="materialId" value="${mat.id}">
                                            <button type="submit" class="btn btn-link text-decoration-none p-0 w-100 text-start d-flex align-items-center gap-3">
                                                <span class="gc-post-avatar" style="background-color: #f3e8fd; color: #6b4c9a;">
                                                    <i class="bi bi-journal-bookmark"></i>
                                                </span>
                                                <span class="fw-medium small text-dark">${mat.title}</span>
                                            </button>
                                        </form>
                                        <div class="d-flex align-items-center gap-2">
                                            <span class="text-muted" style="font-size: 0.78rem;">Posted ${mat.formattedDate}</span>
                                            <c:if test="${isTeacher}">
                                                <div class="dropdown">
                                                    <button class="gc-icon-btn" style="width:32px; height:32px; font-size:0.95rem;" type="button" data-bs-toggle="dropdown">
                                                        <i class="bi bi-three-dots-vertical"></i>
                                                    </button>
                                                    <ul class="dropdown-menu dropdown-menu-end">
                                                        <li>
                                                            <form action="${pageContext.request.contextPath}/classwork/material/edit" method="post" class="m-0">
                                                                <input type="hidden" name="materialId" value="${mat.id}">
                                                                <button type="submit" class="dropdown-item small">
                                                                    <i class="bi bi-pencil me-2"></i>Edit
                                                                </button>
                                                            </form>
                                                        </li>
                                                        <li>
                                                            <form action="${pageContext.request.contextPath}/classwork/material/delete" method="post"
                                                                  class="m-0" onsubmit="return confirm('Delete this material?');">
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
                                    </div>
                                </c:if>
                            </c:forEach>
                        </div>
                    </div>
                    </c:if>
                </c:forEach>

            </div>
        </div>
    </main>
</div>

<!-- Create Topic Modal -->
<div class="modal fade gc-post-modal" id="createTopicModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered" style="max-width: 440px;">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/classwork/topic/create" method="post">
                <input type="hidden" name="courseId" value="${course.id}">
                <h5 class="fw-normal mb-3">Add topic</h5>
                <input type="text" name="name" class="form-control mb-3" placeholder="Topic name" required>
                <div class="d-flex justify-content-end gap-2">
                    <button type="button" class="gc-btn-text" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="gc-btn-pill">Add</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Rename Topic Modals (Pure JSP/JSTL, no custom JS) -->
<c:if test="${isTeacher}">
    <c:forEach var="topic" items="${topics}">
        <div class="modal fade gc-post-modal" id="renameTopicModal_${topic.id}" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered" style="max-width: 380px;">
                <div class="modal-content" style="border-radius: 24px; padding: 24px;">
                    <form action="${pageContext.request.contextPath}/classwork/topic/rename" method="post">
                        <input type="hidden" name="topicId" value="${topic.id}">
                        <input type="hidden" name="courseId" value="${course.id}">

                        <h5 class="fw-normal mb-3" style="font-size: 1.35rem;">Rename topic</h5>

                        <div class="bg-light rounded-top border-bottom border-primary border-2 px-3 pt-2 pb-1">
                            <label for="renameTopicInput_${topic.id}" class="d-block text-primary" style="font-size: 0.72rem;">Topic*</label>
                            <input type="text" name="name" id="renameTopicInput_${topic.id}"
                                   value="${fn:escapeXml(topic.name)}" maxlength="100"
                                   class="form-control border-0 bg-transparent p-0 shadow-none" required>
                        </div>
                        <div class="text-muted px-2 mt-1 mb-4" style="font-size: 0.72rem;">
                            *Required (max 100 characters)
                        </div>

                        <div class="d-flex justify-content-end gap-2">
                            <button type="button" class="gc-btn-text" data-bs-dismiss="modal">Cancel</button>
                            <button type="submit" class="gc-btn-text">Rename</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </c:forEach>
</c:if>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>