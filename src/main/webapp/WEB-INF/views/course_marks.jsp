<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${course.name} - Marks</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        :root {
            --gc-bg: #f8fafd;
            --gc-surface: #ffffff;
            --gc-primary: #0b57d0;
            --gc-primary-soft: #eef4ff;
            --gc-pill-active: #c2e7ff;
            --gc-text: #1f1f1f;
            --gc-muted: #5f6368;
            --gc-border: #e2e8f0;
            --sidebar-width: 260px;
        }

        body {
            font-family: 'Roboto', -apple-system, BlinkMacSystemFont, sans-serif;
            background-color: var(--gc-bg); color: var(--gc-text); margin: 0; overflow-x: hidden;
        }

        /* Navbar & Sidebar */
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

        /* Main Container */
        .gc-main {
            flex: 1;
            min-width: 0;
            margin-left: var(--sidebar-width);
            padding: 0 28px 40px 24px;
            transition: margin-left 0.2s ease;
        }
        .gc-main.expanded { margin-left: 28px; }
        .gc-detail-shell {
            background-color: var(--gc-surface);
            border-radius: 20px;
            min-height: calc(100vh - 88px);
            box-shadow: 0 2px 10px rgba(15, 23, 42, 0.05);
            overflow: hidden;
            width: 100%;
            max-width: 100%;
        }
        .gc-tabs-bar {
            border-bottom: 1px solid #dadce0;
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

        /* Marks Container */
        .lms-marks-container {
            padding: 24px 28px 32px;
            width: 100%;
            max-width: 100%;
            box-sizing: border-box;
        }

        /* Toolbar: Search + Assignment Filter + Horizontal Scroll Buttons */
        .lms-marks-toolbar {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            margin-bottom: 16px;
            width: 100%;
        }
        .lms-toolbar-left {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 10px;
        }
        .lms-search-box {
            position: relative;
            width: 220px;
            max-width: 100%;
        }
        .lms-search-box i {
            position: absolute;
            left: 14px; top: 50%;
            transform: translateY(-50%);
            color: var(--gc-muted);
            font-size: 0.88rem;
        }
        .lms-search-input {
            width: 100%;
            padding: 8px 14px 8px 36px;
            border: 1px solid var(--gc-border);
            border-radius: 999px;
            font-size: 0.85rem;
            background: #f8fafd;
            transition: all 0.15s ease;
        }
        .lms-search-input:focus {
            outline: none;
            background: #ffffff;
            border-color: var(--gc-primary);
            box-shadow: 0 0 0 3px rgba(11, 87, 208, 0.12);
        }
        .lms-filter-select {
            padding: 8px 32px 8px 14px;
            border: 1px solid var(--gc-border);
            border-radius: 999px;
            font-size: 0.85rem;
            background-color: #f8fafd;
            color: var(--gc-text);
            max-width: 230px;
            cursor: pointer;
            transition: all 0.15s ease;
        }
        .lms-filter-select:focus {
            outline: none;
            background-color: #ffffff;
            border-color: var(--gc-primary);
            box-shadow: 0 0 0 3px rgba(11, 87, 208, 0.12);
        }

        /* Scroll Buttons */
        .lms-scroll-controls {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: #f1f5f9;
            padding: 3px 6px;
            border-radius: 999px;
        }
        .lms-scroll-btn {
            width: 30px; height: 30px;
            border-radius: 50%;
            border: 1px solid var(--gc-border);
            background: #ffffff;
            color: #0b57d0;
            display: inline-flex; align-items: center; justify-content: center;
            cursor: pointer;
            font-size: 0.85rem;
            transition: all 0.15s ease;
            box-shadow: 0 1px 2px rgba(0,0,0,0.05);
        }
        .lms-scroll-btn:hover:not(:disabled) {
            background: #0b57d0;
            color: #ffffff;
            border-color: #0b57d0;
        }
        .lms-scroll-btn:disabled {
            opacity: 0.35;
            cursor: not-allowed;
            color: var(--gc-muted);
            background: #ffffff;
        }

        /* Gradebook Table with Sticky Header & Sticky Student Column */
        .lms-table-card {
            border: 1px solid var(--gc-border);
            border-radius: 16px;
            overflow: hidden;
            background: #ffffff;
            box-shadow: 0 1px 4px rgba(15, 23, 42, 0.03);
            width: 100%;
            max-width: 100%;
        }
        .lms-table-scroll {
            width: 100%;
            max-width: 100%;
            max-height: 540px;
            overflow: auto;
            display: block;
        }
        .lms-grade-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
        }

        /* Original Soft Blue Gradient Header */
        .lms-grade-table thead th {
            position: sticky;
            top: 0;
            z-index: 4;
            background: linear-gradient(180deg, #f3f7ff 0%, #eaf1fe 100%);
            border-bottom: 2px solid #d2e3fc;
            padding: 14px 16px;
            vertical-align: top;
            font-weight: 500;
        }
        .lms-col-student-head {
            width: 250px;
            min-width: 250px;
            position: sticky;
            left: 0;
            top: 0;
            z-index: 6 !important;
            background: linear-gradient(180deg, #f3f7ff 0%, #eaf1fe 100%) !important;
            border-right: 1px solid #d2e3fc;
            vertical-align: middle !important;
            color: #0b57d0;
            font-size: 0.82rem;
            font-weight: 700 !important;
            text-transform: uppercase;
            letter-spacing: 0.4px;
        }
        .lms-col-asg-head {
            min-width: 185px;
            max-width: 220px;
            border-right: 1px solid #e2ecfd;
        }
        .lms-col-asg-head:last-child { border-right: none; }

        .lms-asg-due-pill {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            font-size: 0.7rem;
            color: #475569;
            background: rgba(255, 255, 255, 0.85);
            padding: 2px 8px;
            border-radius: 999px;
            margin-bottom: 6px;
        }
        .lms-asg-title-btn {
            background: none;
            border: none;
            padding: 0;
            color: #0b57d0;
            font-size: 0.88rem;
            font-weight: 600;
            text-align: left;
            max-width: 175px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            display: block;
            cursor: pointer;
            margin-bottom: 6px;
        }
        .lms-asg-title-btn:hover { text-decoration: underline; color: #0842a0; }
        .lms-asg-pts {
            font-size: 0.72rem;
            color: var(--gc-muted);
            font-weight: 500;
        }

        /* Table Body */
        .lms-grade-table tbody tr {
            transition: background-color 0.15s ease;
        }
        .lms-grade-table tbody tr:hover td {
            background-color: #f8fbff;
        }
        .lms-grade-table tbody td {
            border-bottom: 1px solid #eef2f6;
            padding: 13px 16px;
            vertical-align: middle;
            background-color: #ffffff;
        }
        .lms-grade-table tbody tr:last-child td {
            border-bottom: none;
        }
        .lms-col-student-cell {
            position: sticky;
            left: 0;
            z-index: 2;
            border-right: 1px solid #eef2f6;
            background-color: #ffffff;
        }
        .lms-grade-table tbody tr:hover .lms-col-student-cell {
            background-color: #f8fbff;
        }

        .lms-student-avatar {
            width: 34px; height: 34px; border-radius: 50%;
            background: linear-gradient(135deg, #1a73e8, #0b57d0);
            color: #ffffff;
            font-weight: 600; font-size: 0.85rem;
            display: inline-flex; align-items: center; justify-content: center;
            flex-shrink: 0; text-transform: uppercase; overflow: hidden;
        }

        /* Color Badges Inside Cells */
        .lms-cell-score {
            text-align: center;
        }
        .lms-badge {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            padding: 5px 11px;
            border-radius: 999px;
            font-size: 0.78rem;
            font-weight: 600;
            line-height: 1.2;
            white-space: nowrap;
        }
        .lms-badge-graded {
            background-color: #e6f4ea;
            color: #137333;
            border: 1px solid #ceead6;
        }
        .lms-badge-turned {
            background-color: #e8f0fe;
            color: #0b57d0;
            border: 1px solid #d2e3fc;
        }
        .lms-badge-late {
            background-color: #fef7e0;
            color: #b06000;
            border: 1px solid #fde293;
        }
        .lms-badge-missing {
            background-color: #fce8e6;
            color: #c5221f;
            border: 1px solid #fad2cf;
        }
        .lms-sub-tag {
            display: block;
            font-size: 0.68rem;
            font-weight: 500;
            margin-top: 4px;
        }
        .lms-dash {
            color: #cbd5e1;
            font-weight: 500;
            font-size: 0.9rem;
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
                <jsp:param name="activeTab" value="marks" />
            </jsp:include>

            <div class="lms-marks-container">
                <c:choose>
                    <c:when test="${empty students or empty assignments}">
                        <div class="text-center py-5 px-4">
                            <i class="bi bi-table text-muted" style="font-size: 2.4rem;"></i>
                            <h6 class="fw-semibold text-dark mt-3">No marks to display yet</h6>
                            <p class="text-muted small mb-0">
                                Marks will appear here once students join and assignments are created.
                            </p>
                        </div>
                    </c:when>
                    <c:otherwise>

                        <c:set var="totalAssignments" value="${fn:length(assignments)}" />

                        <%-- Toolbar: Search + Assignment Filter + Scroll Buttons --%>
                        <div class="lms-marks-toolbar">
                            <div class="lms-toolbar-left">
                                <div class="lms-search-box">
                                    <i class="bi bi-search"></i>
                                    <input type="text" id="studentSearchInput" class="lms-search-input"
                                           placeholder="Search student...">
                                </div>
                                <select id="assignmentFilterSelect" class="lms-filter-select" aria-label="Filter by assignment">
                                    <option value="all">All Assignments (${totalAssignments})</option>
                                    <c:forEach var="asgOpt" items="${assignments}">
                                        <option value="${asgOpt.id}">${asgOpt.title}</option>
                                    </c:forEach>
                                </select>
                                <div class="lms-scroll-controls" title="Scroll assignments horizontally">
                                    <button type="button" id="scrollLeftBtn" class="lms-scroll-btn" title="Scroll left">
                                        <i class="bi bi-chevron-left"></i>
                                    </button>
                                    <button type="button" id="scrollRightBtn" class="lms-scroll-btn" title="Scroll right">
                                        <i class="bi bi-chevron-right"></i>
                                    </button>
                                </div>
                            </div>
                            <div class="text-muted small">
                                Total: ${fn:length(students)} students
                            </div>
                        </div>

                        <%-- Modern Gradebook Table --%>
                        <div class="lms-table-card">
                            <div class="lms-table-scroll" id="marksTableScroll">
                                <table class="lms-grade-table">
                                    <thead>
                                        <tr>
                                            <th class="lms-col-student-head">
                                                <i class="bi bi-person-lines-fill me-1"></i> Student
                                            </th>
                                            <c:forEach var="asg" items="${assignments}">
                                                <th class="lms-col-asg-head lms-asg-col" data-asg-id="${asg.id}">
                                                    <div class="lms-asg-due-pill">
                                                        <i class="bi bi-calendar3"></i>
                                                        <c:choose>
                                                            <c:when test="${not empty asg.formattedDueDate}">
                                                                ${asg.formattedDueDate}
                                                            </c:when>
                                                            <c:otherwise>No due date</c:otherwise>
                                                        </c:choose>
                                                    </div>
                                                    <form action="${pageContext.request.contextPath}/classwork/assignment/detail"
                                                          method="post" class="m-0">
                                                        <input type="hidden" name="assignmentId" value="${asg.id}">
                                                        <button type="submit" class="lms-asg-title-btn" title="${asg.title}">
                                                            ${asg.title}
                                                        </button>
                                                    </form>
                                                    <div class="lms-asg-pts">Max ${asg.maxPoints} pts</div>
                                                </th>
                                            </c:forEach>
                                        </tr>
                                    </thead>
                                    <tbody id="gradebookTableBody">
                                        <c:forEach var="stud" items="${students}">
                                            <tr class="lms-student-row" data-student-name="${fn:toLowerCase(stud.name)}">
                                                <td class="lms-col-student-cell">
                                                    <div class="d-flex align-items-center gap-3">
                                                        <span class="lms-student-avatar">
                                                            <c:choose>
                                                                <c:when test="${not empty stud.profileImage}">
                                                                    <img src="${pageContext.request.contextPath}/settings/profile-image?name=${stud.profileImage}"
                                                                         alt="${stud.name}"
                                                                         style="width: 100%; height: 100%; object-fit: cover; display: block;">
                                                                </c:when>
                                                                <c:otherwise>${fn:substring(stud.name, 0, 1)}</c:otherwise>
                                                            </c:choose>
                                                        </span>
                                                        <span class="small fw-semibold text-dark text-truncate">${stud.name}</span>
                                                    </div>
                                                </td>

                                                <c:forEach var="asg" items="${assignments}">
                                                    <c:set var="sub" value="${submissionMap[stud.id][asg.id]}" />
                                                    <td class="lms-cell-score lms-asg-col" data-asg-id="${asg.id}">
                                                        <c:choose>
                                                            <c:when test="${sub != null and not empty sub.scoreDisplay}">
                                                                <span class="lms-badge lms-badge-graded">
                                                                    ${sub.scoreDisplay} / ${asg.maxPoints}
                                                                </span>
                                                                <c:choose>
                                                                    <c:when test="${sub.status.name() == 'DRAFT'}">
                                                                        <span class="lms-sub-tag text-muted">Draft</span>
                                                                    </c:when>
                                                                    <c:when test="${sub.late}">
                                                                        <span class="lms-sub-tag text-warning-emphasis">Done late</span>
                                                                    </c:when>
                                                                </c:choose>
                                                            </c:when>
                                                            <c:when test="${sub != null and (sub.status.name() == 'TURNED_IN' or sub.status.name() == 'SUBMITTED')}">
                                                                <c:choose>
                                                                    <c:when test="${sub.late}">
                                                                        <span class="lms-badge lms-badge-late">
                                                                            <i class="bi bi-clock-history"></i> Done late
                                                                        </span>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <span class="lms-badge lms-badge-turned">
                                                                            <i class="bi bi-check-circle"></i> Turned in
                                                                        </span>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </c:when>
                                                            <c:when test="${asg.overdue}">
                                                                <span class="lms-badge lms-badge-missing">
                                                                    <i class="bi bi-exclamation-circle"></i> Missing
                                                                </span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="lms-dash">&mdash;</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                </c:forEach>
                                            </tr>
                                        </c:forEach>

                                        <tr id="noSearchResultRow" style="display: none;">
                                            <td id="noSearchResultCell" colspan="${totalAssignments + 1}" class="text-center py-4 text-muted small">
                                                No matching students found.
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>

                    </c:otherwise>
                </c:choose>
            </div>

        </div>
    </main>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    (function () {
        var searchInput = document.getElementById("studentSearchInput");
        var asgFilter = document.getElementById("assignmentFilterSelect");
        var scrollBox = document.getElementById("marksTableScroll");
        var leftBtn = document.getElementById("scrollLeftBtn");
        var rightBtn = document.getElementById("scrollRightBtn");
        var rows = document.querySelectorAll(".lms-student-row");
        var emptyRow = document.getElementById("noSearchResultRow");
        var emptyCell = document.getElementById("noSearchResultCell");
        var asgCols = document.querySelectorAll(".lms-asg-col");

        // 1. Live Student Search
        if (searchInput) {
            searchInput.addEventListener("input", function () {
                var keyword = this.value.trim().toLowerCase();
                var visibleCount = 0;

                for (var i = 0; i < rows.length; i++) {
                    var name = rows[i].getAttribute("data-student-name") || "";
                    if (name.indexOf(keyword) !== -1) {
                        rows[i].style.display = "";
                        visibleCount++;
                    } else {
                        rows[i].style.display = "none";
                    }
                }

                if (emptyRow) {
                    emptyRow.style.display = (visibleCount === 0) ? "" : "none";
                }
            });
        }

        // 2. Assignment Column Filter
        if (asgFilter) {
            var totalAsgCount = asgFilter.options.length - 1;
            asgFilter.addEventListener("change", function () {
                var selectedId = this.value;
                for (var i = 0; i < asgCols.length; i++) {
                    var colAsgId = asgCols[i].getAttribute("data-asg-id");
                    if (selectedId === "all" || colAsgId === selectedId) {
                        asgCols[i].style.display = "";
                    } else {
                        asgCols[i].style.display = "none";
                    }
                }
                if (emptyCell) {
                    emptyCell.colSpan = (selectedId === "all") ? (totalAsgCount + 1) : 2;
                }
                if (scrollBox) {
                    scrollBox.scrollLeft = 0;
                    updateScrollButtons();
                }
            });
        }

        // 3. Horizontal Scroll Buttons
        function updateScrollButtons() {
            if (!scrollBox || !leftBtn || !rightBtn) return;
            var maxScroll = scrollBox.scrollWidth - scrollBox.clientWidth;

            if (maxScroll <= 4) {
                leftBtn.disabled = true;
                rightBtn.disabled = true;
            } else {
                leftBtn.disabled = scrollBox.scrollLeft <= 4;
                rightBtn.disabled = scrollBox.scrollLeft >= maxScroll - 4;
            }
        }

        if (scrollBox && leftBtn && rightBtn) {
            leftBtn.addEventListener("click", function () {
                scrollBox.scrollBy({ left: -320, behavior: "smooth" });
            });
            rightBtn.addEventListener("click", function () {
                scrollBox.scrollBy({ left: 320, behavior: "smooth" });
            });
            scrollBox.addEventListener("scroll", updateScrollButtons);
            window.addEventListener("resize", updateScrollButtons);
            setTimeout(updateScrollButtons, 150);
        }
    })();
</script>

</body>
</html>