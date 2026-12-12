<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Calendar - Classroom</title>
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

        /* Navbar & Sidebar */
        .gc-navbar {
            height: 64px; background-color: var(--gc-bg); padding: 0 16px;
            position: fixed; top: 0; left: 0; right: 0; z-index: 1030;
            display: flex; align-items: center; justify-content: space-between;
        }
        .gc-icon-btn {
            width: 40px; height: 40px; border-radius: 50%; border: none;
            background: transparent; color: var(--gc-muted);
            display: inline-flex; align-items: center; justify-content: center;
            font-size: 1.25rem; cursor: pointer; text-decoration: none;
        }
        .gc-icon-btn:hover { background-color: rgba(60, 64, 67, 0.08); color: var(--gc-text); }
        .gc-brand {
            display: flex; align-items: center; gap: 10px;
            text-decoration: none; color: var(--gc-muted); font-size: 1.35rem; margin-left: 4px;
        }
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
            font-size: 0.875rem; font-weight: 500; cursor: pointer;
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
            padding: 0 28px 40px 24px; transition: margin-left 0.2s ease;
        }
        .gc-main.expanded { margin-left: 28px; }
        .gc-cal-shell {
            background-color: var(--gc-surface);
            border-radius: 20px;
            min-height: calc(100vh - 88px);
            padding: 24px 28px;
            box-shadow: 0 1px 2px rgba(0, 0, 0, 0.04);
        }

        /* Calendar Toolbar */
        .gc-cal-toolbar {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            margin-bottom: 20px;
        }
        .gc-cal-range {
            font-size: 1.1rem;
            font-weight: 500;
            color: var(--gc-text);
            min-width: 190px;
            text-align: center;
        }
        .gc-today-btn {
            border: 1px solid var(--gc-border);
            background: #ffffff;
            color: var(--gc-text);
            border-radius: 20px;
            padding: 6px 16px;
            font-size: 0.85rem;
            font-weight: 500;
            text-decoration: none;
        }
        .gc-today-btn:hover { background-color: #f1f3f4; color: var(--gc-text); }

        /* 7-Day Calendar Grid */
        .gc-cal-grid {
            display: grid;
            grid-template-columns: repeat(7, minmax(0, 1fr));
            border: 1px solid var(--gc-border);
            border-radius: 12px;
            overflow: hidden;
        }
        .gc-cal-col {
            border-right: 1px solid #e8eaed;
            min-height: 460px;
            display: flex;
            flex-direction: column;
            background-color: #ffffff;
        }
        .gc-cal-col:last-child { border-right: none; }
        .gc-cal-col-header {
            text-align: center;
            padding: 12px 8px;
            border-bottom: 1px solid #e8eaed;
            background-color: #f8fafd;
        }
        .gc-cal-dow {
            font-size: 0.72rem;
            font-weight: 500;
            color: var(--gc-muted);
            letter-spacing: 0.5px;
        }
        .gc-cal-daynum {
            width: 34px;
            height: 34px;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 1.1rem;
            font-weight: 400;
            margin-top: 4px;
            color: var(--gc-text);
        }
        .gc-cal-daynum.is-today {
            background-color: var(--gc-primary);
            color: #ffffff;
            font-weight: 500;
        }
        .gc-cal-col-body {
            padding: 10px 8px;
            display: flex;
            flex-direction: column;
            gap: 8px;
            flex: 1;
        }

        /* Assignment Pills */
        .gc-cal-item {
            width: 100%;
            text-align: left;
            border: none;
            border-radius: 8px;
            padding: 8px 10px;
            cursor: pointer;
            transition: filter 0.15s;
        }
        .gc-cal-item:hover { filter: brightness(0.95); }
        .gc-cal-item-teaching {
            background-color: #e8f0fe;
            border-left: 3px solid #1967d2;
            color: #174ea6;
        }
        .gc-cal-item-enrolled {
            background-color: #e6f4ea;
            border-left: 3px solid #137333;
            color: #0d652d;
        }
        .gc-cal-item-title {
            font-size: 0.8rem;
            font-weight: 500;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            display: block;
        }
        .gc-cal-item-meta {
            font-size: 0.7rem;
            opacity: 0.85;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            display: block;
            margin-top: 2px;
        }

        @media (max-width: 992px) {
            .gc-cal-grid { grid-template-columns: 1fr; }
            .gc-cal-col { min-height: auto; border-right: none; border-bottom: 1px solid #e8eaed; }
        }
    </style>
</head>
<body>

<jsp:include page="common/header.jsp" />

<div class="gc-layout">
    <jsp:include page="common/sidebar.jsp">
        <jsp:param name="activePage" value="calendar" />
    </jsp:include>

    <main class="gc-main" id="gcMain">
        <div class="gc-cal-shell">

            <!-- Toolbar: Class Filter + Week Navigation -->
            <div class="gc-cal-toolbar">
                <!-- Filter by Class -->
                <form action="${pageContext.request.contextPath}/calendar" method="get" class="d-flex align-items-center gap-2 m-0">
                    <input type="hidden" name="weekStart" value="${currentWeekStart}">
                    <select name="courseId" class="form-select form-select-sm rounded-3"
                            style="width: 240px;" onchange="this.form.submit()">
                        <option value="">All classes</option>
                        <c:if test="${not empty teachingCourses}">
                            <optgroup label="Teaching">
                                <c:forEach var="c" items="${teachingCourses}">
                                    <option value="${c.id}" ${selectedCourseId == c.id ? 'selected' : ''}>
                                        ${c.name}
                                    </option>
                                </c:forEach>
                            </optgroup>
                        </c:if>
                        <c:if test="${not empty enrolledCourses}">
                            <optgroup label="Enrolled">
                                <c:forEach var="c" items="${enrolledCourses}">
                                    <option value="${c.id}" ${selectedCourseId == c.id ? 'selected' : ''}>
                                        ${c.name}
                                    </option>
                                </c:forEach>
                            </optgroup>
                        </c:if>
                    </select>
                </form>

                <!-- Prev / Date Range / Next / Today -->
                <div class="d-flex align-items-center gap-2">
                    <a href="${pageContext.request.contextPath}/calendar?weekStart=${prevWeekStart}<c:if test='${not empty selectedCourseId}'>&courseId=${selectedCourseId}</c:if>"
                       class="gc-icon-btn" title="Previous week">
                        <i class="bi bi-chevron-left"></i>
                    </a>

                    <span class="gc-cal-range">${weekRangeLabel}</span>

                    <a href="${pageContext.request.contextPath}/calendar?weekStart=${nextWeekStart}<c:if test='${not empty selectedCourseId}'>&courseId=${selectedCourseId}</c:if>"
                       class="gc-icon-btn" title="Next week">
                        <i class="bi bi-chevron-right"></i>
                    </a>

                    <a href="${pageContext.request.contextPath}/calendar<c:if test='${not empty selectedCourseId}'>?courseId=${selectedCourseId}</c:if>"
                       class="gc-today-btn ms-2">
                        Today
                    </a>
                </div>
            </div>

            <!-- 7-Day Weekly Grid -->
            <div class="gc-cal-grid">
                <c:forEach var="day" items="${weekDays}">
                    <div class="gc-cal-col">
                        <div class="gc-cal-col-header">
                            <div class="gc-cal-dow">${day.dayOfWeek}</div>
                            <div class="gc-cal-daynum ${day.today ? 'is-today' : ''}">
                                ${day.dayNumber}
                            </div>
                        </div>

                        <div class="gc-cal-col-body">
                            <c:forEach var="item" items="${day.items}">
                                <form action="${pageContext.request.contextPath}/classwork/assignment/detail"
                                      method="post" class="m-0">
                                    <input type="hidden" name="assignmentId" value="${item.assignmentId}">
                                    <button type="submit"
                                            class="gc-cal-item ${item.teacher ? 'gc-cal-item-teaching' : 'gc-cal-item-enrolled'}"
                                            title="${item.title} (${item.courseName})">
                                        <span class="gc-cal-item-title">${item.title}</span>
                                        <span class="gc-cal-item-meta">${item.dueTime} &bull; ${item.courseName}</span>
                                    </button>
                                </form>
                            </c:forEach>
                        </div>
                    </div>
                </c:forEach>
            </div>

            <!-- Legend -->
            <div class="d-flex align-items-center gap-4 mt-3 small text-muted">
                <div class="d-flex align-items-center gap-2">
                    <span style="width: 12px; height: 12px; border-radius: 3px; background-color: #1967d2; display: inline-block;"></span>
                    <span>Teaching</span>
                </div>
                <div class="d-flex align-items-center gap-2">
                    <span style="width: 12px; height: 12px; border-radius: 3px; background-color: #137333; display: inline-block;"></span>
                    <span>Enrolled</span>
                </div>
            </div>

        </div>
    </main>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>