<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Archived classes - Classroom</title>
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
            background-color: var(--gc-bg);
            color: var(--gc-text);
            margin: 0;
            overflow-x: hidden;
        }

        /* Top Navbar */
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
            color: #ffffff;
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

        /* Layout Wrapper */
        .gc-layout {
            display: flex;
            padding-top: 64px;
            min-height: 100vh;
        }

        /* Left Sidebar */
        .gc-sidebar {
            width: var(--sidebar-width);
            padding: 12px 12px 24px 0;
            position: fixed;
            top: 64px;
            bottom: 0;
            left: 0;
            overflow-y: auto;
            transition: transform 0.2s ease, width 0.2s ease;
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

        /* Main Area */
        .gc-main {
            flex: 1;
            margin-left: var(--sidebar-width);
            padding: 8px 28px 32px 24px;
            transition: margin-left 0.2s ease;
        }

        .gc-main.expanded {
            margin-left: 28px;
        }

        .gc-main-card {
            background-color: var(--gc-surface);
            border-radius: 20px;
            padding: 24px 28px 36px;
            min-height: calc(100vh - 110px);
            box-shadow: 0 1px 2px rgba(0, 0, 0, 0.04);
        }

        .gc-card-topbar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 22px;
        }

        .gc-card-title {
            font-size: 1.35rem;
            font-weight: 400;
            color: var(--gc-text);
            margin: 0;
        }

        .gc-empty-state {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
            padding: 72px 16px;
        }

        /* Archived Class Cards */
        .gc-cards-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 24px;
        }

        .gc-class-card {
            width: 300px;
            height: 294px;
            border: 1px solid var(--gc-border);
            border-radius: 12px;
            background: #ffffff;
            display: flex;
            flex-direction: column;
            overflow: hidden;
            transition: box-shadow 0.18s ease;
        }

        .gc-class-card:hover {
            box-shadow: 0 2px 8px rgba(60, 64, 67, 0.18);
        }

        .gc-class-banner {
            height: 100px;
            padding: 16px 16px 12px;
            background-color: #5f6368;
            display: flex;
            flex-direction: column;
            justify-content: flex-start;
        }

        .gc-class-name-btn {
            background: none;
            border: none;
            color: #ffffff;
            font-size: 1.35rem;
            font-weight: 400;
            padding: 0;
            text-align: left;
            width: 100%;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            display: block;
            line-height: 1.3;
            cursor: pointer;
        }

        .gc-class-name-btn:hover {
            text-decoration: underline;
        }

        .gc-class-section {
            font-size: 0.85rem;
            color: rgba(255, 255, 255, 0.88);
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            margin-top: 2px;
        }

        .gc-class-body {
            flex: 1;
            padding: 14px 16px;
            background: #ffffff;
        }

        .gc-class-footer {
            height: 54px;
            padding: 0 8px;
            border-top: 1px solid #e8eaed;
            display: flex;
            align-items: center;
            justify-content: flex-end;
            gap: 4px;
            background-color: #ffffff;
        }

        .gc-footer-icon-btn {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            border: none;
            background: transparent;
            color: #444746;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 1.1rem;
            cursor: pointer;
            transition: background-color 0.15s;
        }

        .gc-footer-icon-btn:hover {
            background-color: rgba(60, 64, 67, 0.08);
            color: #1f1f1f;
        }

        .dropdown-menu {
            border-radius: 12px;
            border: 1px solid var(--gc-border);
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.12);
            padding: 6px 0;
        }

        .dropdown-item {
            padding: 9px 18px;
            font-size: 0.875rem;
        }
    </style>
</head>
<body>

<jsp:include page="common/header.jsp" />

<div class="gc-layout">
    <jsp:include page="common/sidebar.jsp">
        <jsp:param name="activePage" value="archived" />
    </jsp:include>

    <main class="gc-main" id="gcMain">
        <div class="gc-main-card">
            <div class="gc-card-topbar">
                <h1 class="gc-card-title">Archived classes</h1>
            </div>

            <c:choose>
                <c:when test="${empty archivedCourses}">
                    <div class="gc-empty-state">
                        <i class="bi bi-archive text-muted" style="font-size: 3rem;"></i>
                        <h5 class="fw-normal mt-3 mb-1">No archived classes</h5>
                        <p class="text-muted small mb-0">
                            Classes that you archive will appear here. You can restore or delete them anytime.
                        </p>
                    </div>
                </c:when>

                <c:otherwise>
                    <div class="gc-cards-grid">
                        <c:forEach var="course" items="${archivedCourses}">
                            <div class="gc-class-card">
                                <div class="gc-class-banner">
                                    <form action="${pageContext.request.contextPath}/course/detail" method="post" class="m-0">
                                        <input type="hidden" name="courseId" value="${course.id}">
                                        <button type="submit" class="gc-class-name-btn" title="${course.name}">
                                            ${course.name}
                                        </button>
                                    </form>
                                    <div class="gc-class-section" title="${course.section}">${course.section}</div>
                                    <div class="gc-class-section small">${course.teacherName}</div>
                                </div>

                                <div class="gc-class-body">
                                    <span class="badge bg-light text-secondary border">
                                        <i class="bi bi-archive me-1"></i>Archived
                                    </span>
                                </div>

									<div class="gc-class-footer">
										<c:if test="${teacherArchivedMap[course.id]}">
											<form
												action="${pageContext.request.contextPath}/course/restore"
												method="post" class="m-0">
												<input type="hidden" name="courseId" value="${course.id}">
												<button type="submit"
													class="btn btn-sm btn-outline-primary rounded-pill px-3 me-1">
													Restore</button>
											</form>
										</c:if>

										<div class="dropdown">
											<button class="gc-footer-icon-btn" type="button"
												data-bs-toggle="dropdown" title="More options">
												<i class="bi bi-three-dots-vertical"></i>
											</button>
											<ul class="dropdown-menu dropdown-menu-end">
												<li>
													<form
														action="${pageContext.request.contextPath}/course/detail"
														method="post" class="m-0">
														<input type="hidden" name="courseId" value="${course.id}">
														<button type="submit" class="dropdown-item">
															<i class="bi bi-eye me-2"></i>View class
														</button>
													</form>
												</li>
												<c:if test="${teacherArchivedMap[course.id]}">
													<li>
														<form
															action="${pageContext.request.contextPath}/course/restore"
															method="post" class="m-0">
															<input type="hidden" name="courseId" value="${course.id}">
															<button type="submit" class="dropdown-item">
																<i class="bi bi-arrow-counterclockwise me-2"></i>Restore
															</button>
														</form>
													</li>
												</c:if>
												<c:if
													test="${course.teacherId == sessionScope.loginUser.id}">
													<li><hr class="dropdown-divider my-1"></li>
													<li>
														<form
															action="${pageContext.request.contextPath}/course/delete"
															method="post"
															onsubmit="return confirm('Permanently delete this class and all its content?');">
															<input type="hidden" name="courseId" value="${course.id}">
															<button type="submit" class="dropdown-item text-danger">
																<i class="bi bi-trash me-2"></i>Delete permanently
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
                </c:otherwise>
            </c:choose>
        </div>
    </main>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>