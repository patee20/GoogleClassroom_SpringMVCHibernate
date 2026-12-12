<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home - Classroom</title>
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

        /* Navbar */
        .gc-navbar {
            height: 64px; background-color: var(--gc-bg); padding: 0 16px;
            position: fixed; top: 0; left: 0; right: 0; z-index: 1030;
            display: flex; align-items: center; justify-content: space-between;
        }
        .gc-icon-btn {
            width: 40px; height: 40px; border-radius: 50%; border: none;
            background: transparent; color: var(--gc-muted);
            display: inline-flex; align-items: center; justify-content: center;
            font-size: 1.25rem; cursor: pointer; transition: background-color 0.15s;
        }
        .gc-icon-btn:hover { background-color: rgba(60, 64, 67, 0.08); color: var(--gc-text); }
        .gc-brand {
            display: flex; align-items: center; gap: 10px; text-decoration: none;
            color: var(--gc-muted); font-size: 1.35rem; font-weight: 400; margin-left: 4px;
        }
        .gc-brand:hover { color: var(--gc-text); }
        .gc-logo-box {
            width: 28px; height: 24px; background-color: #1e8e3e; border-radius: 4px;
            border: 2px solid #fbbc04; display: inline-flex; align-items: center;
            justify-content: center; color: #fff; font-size: 0.75rem;
        }
        .gc-avatar {
            width: 34px; height: 34px; border-radius: 50%; background-color: #1a73e8;
            color: #fff; font-weight: 500; font-size: 0.95rem;
            display: inline-flex; align-items: center; justify-content: center;
            cursor: pointer; border: none; text-transform: uppercase;
        }

        /* Layout & Sidebar */
        .gc-layout { display: flex; padding-top: 64px; min-height: 100vh; }
        .gc-sidebar {
            width: var(--sidebar-width); padding: 12px 12px 24px 0;
            position: fixed; top: 64px; bottom: 0; left: 0;
            overflow-y: auto; transition: width 0.2s ease; background-color: var(--gc-bg);
        }
        .gc-sidebar.collapsed { width: 0; padding: 0; overflow: hidden; }
        .gc-nav-item {
            display: flex; align-items: center; gap: 16px; padding: 10px 24px;
            border-radius: 0 24px 24px 0; color: #3c4043; text-decoration: none;
            font-size: 0.875rem; font-weight: 500; transition: background-color 0.15s;
            cursor: pointer; border: none; background: transparent; width: 100%; text-align: left;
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
        .gc-nav-course-section { font-size: 0.75rem; color: var(--gc-muted); }
        .gc-mini-avatar {
            width: 28px; height: 28px; border-radius: 50%; font-size: 0.8rem; font-weight: 500;
            display: inline-flex; align-items: center; justify-content: center; flex-shrink: 0; text-transform: uppercase;
        }
        .gc-avatar-teaching { background-color: #f3e8fd; color: #7627bb; }
        .gc-avatar-enrolled { background-color: #e6f4ea; color: #137333; }

        /* Main Area */
        .gc-main {
            flex: 1; margin-left: var(--sidebar-width);
            padding: 8px 28px 32px 24px; transition: margin-left 0.2s ease;
        }
        .gc-main.expanded { margin-left: 28px; }

        /* Recently Due */
        .gc-recently-due {
            background-color: var(--gc-surface); border-radius: 16px; padding: 14px 20px;
            width: 380px; max-width: 100%; margin-bottom: 18px; box-shadow: 0 1px 2px rgba(0, 0, 0, 0.04);
        }
        .gc-recently-due-header { display: flex; align-items: center; justify-content: space-between; }
        .gc-recently-due-title { font-size: 1.1rem; font-weight: 400; color: var(--gc-text); margin: 0; }
        .gc-due-item-btn {
            width: 100%; text-align: left; background: transparent; border: none; border-radius: 8px;
            padding: 8px 6px; display: flex; align-items: center; justify-content: space-between;
            gap: 10px; cursor: pointer; transition: background-color 0.15s;
        }
        .gc-due-item-btn:hover { background-color: #f1f3f4; }

        /* Main White Card */
        .gc-main-card {
            background-color: var(--gc-surface); border-radius: 20px; padding: 24px 28px 36px;
            min-height: calc(100vh - 180px); box-shadow: 0 1px 2px rgba(0, 0, 0, 0.04);
        }
        .gc-card-topbar { display: flex; align-items: center; justify-content: space-between; margin-bottom: 14px; }
        .gc-card-title { font-size: 1.35rem; font-weight: 400; color: var(--gc-text); margin: 0; }
        .gc-add-link {
            color: var(--gc-primary); font-size: 0.9rem; font-weight: 500; padding: 8px 14px;
            border-radius: 20px; background: transparent; border: none; transition: background-color 0.15s;
        }
        .gc-add-link:hover { background-color: #edf2fa; color: var(--gc-primary); }

        /* Empty State */
        .gc-empty-state {
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            text-align: center; padding: 48px 16px 64px;
        }
        .gc-empty-text { font-size: 0.95rem; color: var(--gc-text); margin: 20px 0 22px; font-weight: 500; }
        .gc-btn-text {
            color: var(--gc-primary); background: transparent; border: none;
            padding: 10px 20px; border-radius: 24px; font-weight: 500; font-size: 0.9rem;
        }
        .gc-btn-text:hover { background-color: #edf2fa; }
        .gc-btn-pill {
            background-color: var(--gc-primary); color: #fff; border: none;
            padding: 10px 24px; border-radius: 24px; font-weight: 500; font-size: 0.9rem;
        }
        .gc-btn-pill:hover { background-color: var(--gc-primary-hover); color: #fff; }

        /* Teaching / Enrolled Tabs */
        .gc-home-tabs { border-bottom: 1px solid var(--gc-border); margin-bottom: 22px; gap: 8px; }
        .gc-home-tabs .nav-link {
            border: none; border-bottom: 3px solid transparent; border-radius: 0;
            color: var(--gc-muted); font-weight: 500; font-size: 0.92rem;
            padding: 10px 18px; background: transparent;
        }
        .gc-home-tabs .nav-link:hover { background-color: #f1f3f4; color: var(--gc-text); }
        .gc-home-tabs .nav-link.active { color: var(--gc-primary); border-bottom-color: var(--gc-primary); background: transparent; }

        /* Class Cards */
        .gc-cards-grid { display: flex; flex-wrap: wrap; gap: 24px; }
        .gc-class-card {
            width: 300px; height: 294px; border: 1px solid var(--gc-border); border-radius: 12px;
            background: #fff; display: flex; flex-direction: column; overflow: hidden;
            transition: box-shadow 0.18s ease;
        }
        .gc-class-card:hover { box-shadow: 0 2px 8px rgba(60, 64, 67, 0.18); }
        .gc-class-banner { height: 100px; padding: 16px 16px 12px; display: flex; flex-direction: column; justify-content: flex-start; }
        .gc-banner-teaching { background-color: #1967d2; }
        .gc-banner-enrolled { background-color: #137333; }
        .gc-banner-invite { background-color: #7627bb; }
        .gc-class-name-btn {
            background: none; border: none; color: #fff; font-size: 1.35rem; font-weight: 400;
            padding: 0; text-align: left; width: 100%; white-space: nowrap; overflow: hidden;
            text-overflow: ellipsis; display: block; line-height: 1.3; cursor: pointer;
        }
        .gc-class-name-btn:hover { text-decoration: underline; }
        .gc-class-section {
            font-size: 0.85rem; color: rgba(255, 255, 255, 0.88);
            white-space: nowrap; overflow: hidden; text-overflow: ellipsis; margin-top: 2px;
        }
        .gc-class-body { flex: 1; padding: 14px 16px; background: #fff; overflow: hidden; }
        .gc-class-footer {
            height: 54px; padding: 0 8px; border-top: 1px solid #e8eaed;
            display: flex; align-items: center; justify-content: flex-end; gap: 4px; background: #fff;
        }
        .gc-footer-icon-btn {
            width: 38px; height: 38px; border-radius: 50%; border: none; background: transparent;
            color: #444746; display: inline-flex; align-items: center; justify-content: center;
            font-size: 1.1rem; cursor: pointer; transition: background-color 0.15s;
        }
        .gc-footer-icon-btn:hover { background-color: rgba(60, 64, 67, 0.08); color: #1f1f1f; }
        .dropdown-menu { border-radius: 12px; border: 1px solid var(--gc-border); box-shadow: 0 4px 16px rgba(0, 0, 0, 0.12); padding: 6px 0; }
        .dropdown-item { padding: 9px 18px; font-size: 0.875rem; }
    </style>
</head>
<body>

<jsp:include page="common/header.jsp" />

<div class="gc-layout">
    <jsp:include page="common/sidebar.jsp">
        <jsp:param name="activePage" value="home" />
    </jsp:include>

    <main class="gc-main" id="gcMain">

        <!-- Recently Due Card -->
        <c:if test="${not empty teachingCourses or not empty enrolledCourses}">
            <div class="gc-recently-due">
                <div class="gc-recently-due-header">
                    <h2 class="gc-recently-due-title">Recently due</h2>
                    <button type="button" class="gc-icon-btn" style="width:32px; height:32px; font-size:0.95rem;"
                            data-bs-toggle="collapse" data-bs-target="#recentlyDueBody" title="Expand / Collapse">
                        <i class="bi bi-chevron-down"></i>
                    </button>
                </div>

                <div class="collapse show mt-2 pt-2 border-top" id="recentlyDueBody">
                    <c:choose>
                        <c:when test="${empty recentlyDueList}">
                            <div class="small text-muted py-1">Woohoo, no work due soon!</div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="item" items="${recentlyDueList}">
                                <form action="${pageContext.request.contextPath}/classwork/assignment/detail" method="post" class="m-0">
                                    <input type="hidden" name="assignmentId" value="${item.assignmentId}">
                                    <button type="submit" class="gc-due-item-btn">
                                        <div class="min-w-0">
                                            <div class="small fw-medium text-truncate">${item.title}</div>
                                            <div class="text-muted text-truncate" style="font-size: 0.75rem;">
                                                ${item.courseName} · Due ${item.formattedDueDate}
                                            </div>
                                        </div>
                                        <c:choose>
                                            <c:when test="${item.statusLabel == 'Missing'}">
                                                <span class="badge bg-danger-subtle text-danger rounded-pill">Missing</span>
                                            </c:when>
                                            <c:when test="${item.statusLabel == 'Teaching'}">
                                                <span class="badge bg-light text-secondary border rounded-pill">Teaching</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-primary-subtle text-primary rounded-pill">Due</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </button>
                                </form>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </c:if>

        <!-- Main Classes Card -->
        <div class="gc-main-card">
            <div class="gc-card-topbar">
                <h1 class="gc-card-title">Classes</h1>
                <div class="dropdown">
                    <button class="gc-add-link" type="button" data-bs-toggle="dropdown">
                        <i class="bi bi-plus-lg me-1"></i>Add class
                    </button>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li>
                            <button class="dropdown-item" type="button" data-bs-toggle="modal" data-bs-target="#joinClassModal">
                                Join class
                            </button>
                        </li>
                        <li>
                            <button class="dropdown-item" type="button" data-bs-toggle="modal" data-bs-target="#createClassModal">
                                Create class
                            </button>
                        </li>
                    </ul>
                </div>
            </div>

            <c:if test="${not empty error}">
                <div class="alert alert-danger alert-dismissible fade show rounded-3 py-2 px-3 small" role="alert">
                    <i class="bi bi-exclamation-circle me-2"></i>${error}
                    <button type="button" class="btn-close py-2" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <c:set var="hasTeaching" value="${not empty teachingCourses or not empty pendingInvites}" />
            <c:set var="hasEnrolled" value="${not empty enrolledCourses or not empty pendingStudentInvites}" />

            <c:choose>
                <c:when test="${not hasTeaching and not hasEnrolled}">
                    <div class="gc-empty-state">
                        <svg width="210" height="175" viewBox="0 0 220 180" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <rect x="78" y="14" width="76" height="92" rx="4" fill="#FFFFFF" stroke="#3C4043" stroke-width="1.5"/>
                            <line x1="116" y1="14" x2="116" y2="106" stroke="#3C4043" stroke-width="1.3"/>
                            <line x1="78" y1="62" x2="154" y2="62" stroke="#3C4043" stroke-width="1.3"/>
                            <line x1="88" y1="36" x2="92" y2="48" stroke="#3C4043" stroke-width="1.3" stroke-linecap="round"/>
                            <line x1="95" y1="42" x2="97" y2="48" stroke="#3C4043" stroke-width="1.3" stroke-linecap="round"/>
                            <rect x="72" y="106" width="88" height="6" rx="2" fill="#FFFFFF" stroke="#3C4043" stroke-width="1.3"/>
                            <path d="M84 98 C84 91, 93 90, 95 96 L99 97 L95 100 C93 103, 85 103, 84 98 Z" fill="#E8F0FE" stroke="#3C4043" stroke-width="1.2"/>
                            <rect x="136" y="88" width="28" height="32" rx="3" fill="#FBBC04"/>
                            <path d="M164 95 C172 95, 172 112, 164 112" stroke="#3C4043" stroke-width="1.5" fill="none"/>
                            <ellipse cx="150" cy="88" rx="14" ry="3.5" fill="#3C4043"/>
                            <circle cx="52" cy="114" r="14" fill="#F6D5D5"/>
                            <path d="M52 100 L52 84 M52 92 C46 92, 44 86, 52 86 M52 90 C58 90, 60 84, 52 84" stroke="#3C4043" stroke-width="1.4" stroke-linecap="round"/>
                            <circle cx="46" cy="112" r="1.5" fill="#3C4043"/>
                            <polygon points="108,122 152,134 134,162 90,150" fill="#E8EAED"/>
                            <polygon points="62,146 106,118 144,136 100,164" fill="#1A73E8"/>
                            <polygon points="62,146 100,164 100,169 62,151" fill="#D2E3FC" stroke="#1A73E8" stroke-width="1"/>
                            <line x1="100" y1="169" x2="144" y2="141" stroke="#1A73E8" stroke-width="1.5"/>
                        </svg>
                        <p class="gc-empty-text">Add a class to get started</p>
                        <div class="d-flex align-items-center gap-3">
                            <button type="button" class="gc-btn-text" data-bs-toggle="modal" data-bs-target="#createClassModal">Create class</button>
                            <button type="button" class="gc-btn-pill" data-bs-toggle="modal" data-bs-target="#joinClassModal">Join class</button>
                        </div>
                    </div>
                </c:when>

                <c:otherwise>
                    <!-- Teaching နဲ့ Enrolled ၂ ခုလုံး ရှိမှသာ Tab Bar ပြမယ် -->
                    <c:if test="${hasTeaching and hasEnrolled}">
                        <ul class="nav gc-home-tabs" id="homeClassTabs" role="tablist">
                            <li class="nav-item" role="presentation">
                                <button class="nav-link active" id="teaching-tab"
                                        data-bs-toggle="tab" data-bs-target="#tabTeaching" type="button" role="tab">
                                    Teaching
                                </button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="enrolled-tab"
                                        data-bs-toggle="tab" data-bs-target="#tabEnrolled" type="button" role="tab">
                                    Enrolled
                                </button>
                            </li>
                        </ul>
                    </c:if>

                    <div class="tab-content">
                        <!-- Teaching Section -->
                        <c:if test="${hasTeaching}">
                            <div class="tab-pane fade show active" id="tabTeaching" role="tabpanel">
                                <div class="gc-cards-grid">
                                    <!-- Pending Co-Teacher Invitations -->
                                    <c:forEach var="invCourse" items="${pendingInvites}">
                                        <div class="gc-class-card">
                                            <div class="gc-class-banner gc-banner-invite">
                                                <div class="text-white fs-5 fw-normal text-truncate" title="${invCourse.name}">${invCourse.name}</div>
                                                <div class="gc-class-section" title="${invCourse.section}">${invCourse.section}</div>
                                                <div class="gc-class-section small">Invited by ${invCourse.teacherName}</div>
                                            </div>
                                            <div class="gc-class-body d-flex flex-column justify-content-center">
                                                <span class="badge bg-light text-primary border mb-2 align-self-start">
                                                    <i class="bi bi-envelope-paper me-1"></i>Co-Teacher Invite
                                                </span>
                                                <p class="small text-muted mb-0">
                                                    You're invited to co-teach this class. Accept to start managing coursework and grading.
                                                </p>
                                            </div>
                                            <div class="gc-class-footer px-3 justify-content-end gap-2">
                                                <form action="${pageContext.request.contextPath}/course/decline-invite" method="post" class="m-0">
                                                    <input type="hidden" name="courseId" value="${invCourse.id}">
                                                    <button type="submit" class="btn btn-sm btn-outline-secondary rounded-pill px-3">Decline</button>
                                                </form>
                                                <form action="${pageContext.request.contextPath}/course/accept-invite" method="post" class="m-0">
                                                    <input type="hidden" name="courseId" value="${invCourse.id}">
                                                    <button type="submit" class="btn btn-sm btn-primary rounded-pill px-3">Accept</button>
                                                </form>
                                            </div>
                                        </div>
                                    </c:forEach>

                                    <!-- Teaching Courses -->
                                    <c:forEach var="course" items="${teachingCourses}">
                                        <div class="gc-class-card">
                                            <div class="gc-class-banner gc-banner-teaching">
                                                <form action="${pageContext.request.contextPath}/course/detail" method="post" class="m-0">
                                                    <input type="hidden" name="courseId" value="${course.id}">
                                                    <button type="submit" class="gc-class-name-btn" title="${course.name}">${course.name}</button>
                                                </form>
                                                <div class="gc-class-section" title="${course.section}">${course.section}</div>
                                                <div class="gc-class-section small">
                                                    ${course.teacherName}
                                                    <c:if test="${course.teacherId != sessionScope.loginUser.id}"> (Co-teaching)</c:if>
                                                </div>
                                            </div>
                                            <div class="gc-class-body"></div>
                                            <div class="gc-class-footer">
                                                <form action="${pageContext.request.contextPath}/course/detail" method="post" class="m-0">
                                                    <input type="hidden" name="courseId" value="${course.id}">
                                                    <button type="submit" class="gc-footer-icon-btn" title="Open folder">
                                                        <i class="bi bi-folder"></i>
                                                    </button>
                                                </form>
                                                <div class="dropdown">
                                                    <button class="gc-footer-icon-btn" type="button" data-bs-toggle="dropdown" title="More options">
                                                        <i class="bi bi-three-dots-vertical"></i>
                                                    </button>
                                                    <ul class="dropdown-menu dropdown-menu-end">
                                                        <li>
                                                            <button type="button" class="dropdown-item copy-code-btn" data-code="${course.classCode}">
                                                                <i class="bi bi-clipboard me-2"></i>Copy class code (${course.classCode})
                                                            </button>
                                                        </li>
                                                        <li>
                                                            <button type="button" class="dropdown-item edit-class-btn"
                                                                    data-id="${course.id}"
                                                                    data-name="${fn:escapeXml(course.name)}"
                                                                    data-section="${fn:escapeXml(course.section)}"
                                                                    data-description="${fn:escapeXml(course.description)}">
                                                                <i class="bi bi-pencil me-2"></i>Edit
                                                            </button>
                                                        </li>
                                                        <li>
                                                            <form action="${pageContext.request.contextPath}/course/archive" method="post"
                                                                  onsubmit="return confirm('Archive this class? You can restore or delete it later from Archived classes.');">
                                                                <input type="hidden" name="courseId" value="${course.id}">
                                                                <button type="submit" class="dropdown-item">
                                                                    <i class="bi bi-archive me-2"></i>Archive
                                                                </button>
                                                            </form>
                                                        </li>
                                                        <c:if test="${course.teacherId != sessionScope.loginUser.id}">
                                                            <li><hr class="dropdown-divider my-1"></li>
                                                            <li>
                                                                <form action="${pageContext.request.contextPath}/course/remove-teacher" method="post"
                                                                      onsubmit="return confirm('Leave this class as co-teacher?');">
                                                                    <input type="hidden" name="courseId" value="${course.id}">
                                                                    <input type="hidden" name="userId" value="${sessionScope.loginUser.id}">
                                                                    <button type="submit" class="dropdown-item text-danger">
                                                                        <i class="bi bi-box-arrow-left me-2"></i>Leave class
                                                                    </button>
                                                                </form>
                                                            </li>
                                                        </c:if>
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </div>
                        </c:if>

                        <!-- Enrolled Section -->
                        <c:if test="${hasEnrolled}">
                            <div class="tab-pane fade ${not hasTeaching ? 'show active' : ''}" id="tabEnrolled" role="tabpanel">
                                <div class="gc-cards-grid">
                                    <!-- Pending Student Invitations -->
                                    <c:forEach var="invCourse" items="${pendingStudentInvites}">
                                        <div class="gc-class-card">
                                            <div class="gc-class-banner gc-banner-enrolled">
                                                <div class="text-white fs-5 fw-normal text-truncate" title="${invCourse.name}">${invCourse.name}</div>
                                                <div class="gc-class-section" title="${invCourse.section}">${invCourse.section}</div>
                                                <div class="gc-class-section small">Teacher: ${invCourse.teacherName}</div>
                                            </div>
                                            <div class="gc-class-body d-flex flex-column justify-content-center">
                                                <span class="badge bg-success-subtle text-success border mb-2 align-self-start">
                                                    <i class="bi bi-envelope-paper me-1"></i>Class Invitation
                                                </span>
                                                <p class="small text-muted mb-0">
                                                    You're invited to join this class as a student. Accept to view classwork and submit assignments.
                                                </p>
                                            </div>
                                            <div class="gc-class-footer px-3 justify-content-end gap-2">
                                                <form action="${pageContext.request.contextPath}/course/decline-student-invite" method="post" class="m-0">
                                                    <input type="hidden" name="courseId" value="${invCourse.id}">
                                                    <button type="submit" class="btn btn-sm btn-outline-secondary rounded-pill px-3">Decline</button>
                                                </form>
                                                <form action="${pageContext.request.contextPath}/course/accept-student-invite" method="post" class="m-0">
                                                    <input type="hidden" name="courseId" value="${invCourse.id}">
                                                    <button type="submit" class="btn btn-sm btn-success rounded-pill px-3">Join</button>
                                                </form>
                                            </div>
                                        </div>
                                    </c:forEach>

                                    <!-- Enrolled Courses -->
                                    <c:forEach var="course" items="${enrolledCourses}">
                                        <div class="gc-class-card">
                                            <div class="gc-class-banner gc-banner-enrolled">
                                                <form action="${pageContext.request.contextPath}/course/detail" method="post" class="m-0">
                                                    <input type="hidden" name="courseId" value="${course.id}">
                                                    <button type="submit" class="gc-class-name-btn" title="${course.name}">${course.name}</button>
                                                </form>
                                                <div class="gc-class-section" title="${course.section}">${course.section}</div>
                                                <div class="gc-class-section small">${course.teacherName}</div>
                                            </div>
                                            <div class="gc-class-body"></div>
                                            <div class="gc-class-footer">
                                                <form action="${pageContext.request.contextPath}/course/detail" method="post" class="m-0">
                                                    <input type="hidden" name="courseId" value="${course.id}">
                                                    <button type="submit" class="gc-footer-icon-btn" title="Open folder">
                                                        <i class="bi bi-folder"></i>
                                                    </button>
                                                </form>
                                                <div class="dropdown">
                                                    <button class="gc-footer-icon-btn" type="button" data-bs-toggle="dropdown" title="More options">
                                                        <i class="bi bi-three-dots-vertical"></i>
                                                    </button>
                                                    <ul class="dropdown-menu dropdown-menu-end">
                                                        <li>
                                                            <form action="${pageContext.request.contextPath}/course/leave" method="post"
                                                                  onsubmit="return confirm('Unenroll from this class?');">
                                                                <input type="hidden" name="courseId" value="${course.id}">
                                                                <button type="submit" class="dropdown-item text-danger">
                                                                    <i class="bi bi-box-arrow-left me-2"></i>Unenroll
                                                                </button>
                                                            </form>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </div>
                        </c:if>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </main>
</div>

<!-- Edit Class Modal -->
<div class="modal fade custom-class-modal" id="editClassModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered" style="max-width: 540px;">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/course/update" method="post">
                <input type="hidden" name="courseId" id="editCourseId">

                <div class="custom-modal-header">
                    <div class="d-flex align-items-center gap-3">
                        <span class="custom-modal-icon">
                            <i class="bi bi-pencil-square"></i>
                        </span>
                        <div>
                            <h5 class="mb-0 fw-semibold fs-5">Edit Class Details</h5>
                            <small class="opacity-75">Update your course information</small>
                        </div>
                    </div>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <div class="custom-modal-body">
                    <div class="mb-3">
                        <label class="custom-form-label" for="editCourseName">
                            Class Name <span class="text-danger">*</span>
                        </label>
                        <div class="custom-input-wrap">
                            <i class="bi bi-book"></i>
                            <input type="text" name="name" id="editCourseName" class="custom-input" required>
                        </div>
                    </div>

                    <div class="row g-3 mb-3">
                        <div class="col-sm-6">
                            <label class="custom-form-label" for="editCourseSection">Section</label>
                            <div class="custom-input-wrap">
                                <i class="bi bi-layers"></i>
                                <input type="text" name="section" id="editCourseSection" class="custom-input">
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <label class="custom-form-label" for="editCourseLevel">Level</label>
                            <div class="custom-input-wrap">
                                <i class="bi bi-bar-chart"></i>
                                <input type="text" name="level" id="editCourseLevel" class="custom-input">
                            </div>
                        </div>
                    </div>

                    <div class="row g-3">
                        <div class="col-sm-6">
                            <label class="custom-form-label" for="editCourseSubject">Subject</label>
                            <div class="custom-input-wrap">
                                <i class="bi bi-tag"></i>
                                <input type="text" name="subject" id="editCourseSubject" class="custom-input">
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <label class="custom-form-label" for="editCourseRoom">Room</label>
                            <div class="custom-input-wrap">
                                <i class="bi bi-door-open"></i>
                                <input type="text" name="room" id="editCourseRoom" class="custom-input">
                            </div>
                        </div>
                    </div>
                </div>

                <div class="custom-modal-footer">
                    <button type="button" class="custom-btn-cancel" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="custom-btn-submit">
                        <i class="bi bi-check2-circle me-1"></i> Save Changes
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.getElementById('sidebarToggleBtn').addEventListener('click', function () {
        document.getElementById('gcSidebar').classList.toggle('collapsed');
        document.getElementById('gcMain').classList.toggle('expanded');
    });

    document.querySelectorAll('.copy-code-btn').forEach(function (btn) {
        btn.addEventListener('click', function () {
            var code = this.getAttribute('data-code');
            navigator.clipboard.writeText(code);
            this.innerHTML = '<i class="bi bi-check2 me-2 text-success"></i>Copied: ' + code;
        });
    });

    var editClassModal = new bootstrap.Modal(document.getElementById('editClassModal'));
    document.querySelectorAll('.edit-class-btn').forEach(function (btn) {
        btn.addEventListener('click', function () {
            document.getElementById('editCourseId').value = this.getAttribute('data-id') || '';
            document.getElementById('editCourseName').value = this.getAttribute('data-name') || '';
            document.getElementById('editCourseSection').value = this.getAttribute('data-section') || '';

            var level = '', subject = '', room = '';
            var desc = this.getAttribute('data-description') || '';
            desc.split('|').forEach(function (part) {
                var p = part.trim();
                if (p.indexOf('Level:') === 0) level = p.substring(6).trim();
                else if (p.indexOf('Subject:') === 0) subject = p.substring(8).trim();
                else if (p.indexOf('Room:') === 0) room = p.substring(5).trim();
            });

            document.getElementById('editCourseLevel').value = level;
            document.getElementById('editCourseSubject').value = subject;
            document.getElementById('editCourseRoom').value = room;
            editClassModal.show();
        });
    });
</script>
</body>
</html>