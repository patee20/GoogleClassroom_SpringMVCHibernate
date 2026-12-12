<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>To-do - Classroom</title>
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
            top: 0; left: 0; right: 0;
            z-index: 1030;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .gc-icon-btn {
            width: 40px; height: 40px; border-radius: 50%; border: none;
            background: transparent; color: var(--gc-muted);
            display: inline-flex; align-items: center; justify-content: center;
            font-size: 1.25rem; cursor: pointer;
        }
        .gc-icon-btn:hover { background-color: rgba(60, 64, 67, 0.08); color: var(--gc-text); }
        .gc-brand {
            display: flex; align-items: center; gap: 10px;
            text-decoration: none; color: var(--gc-muted); font-size: 1.35rem; margin-left: 4px;
        }
        .gc-logo-box {
            width: 28px; height: 24px; background-color: #1e8e3e; border-radius: 4px;
            border: 2px solid #fbbc04; display: inline-flex; align-items: center; justify-content: center;
            color: #fff; font-size: 0.75rem;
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
            padding: 8px 28px 32px 24px; transition: margin-left 0.2s ease;
        }
        .gc-main.expanded { margin-left: 28px; }
        .gc-main-card {
            background-color: var(--gc-surface); border-radius: 20px;
            padding: 20px 28px 36px; min-height: calc(100vh - 110px);
            box-shadow: 0 1px 2px rgba(0, 0, 0, 0.04);
        }

        /* Google Classroom Tabs */
        .gc-tabs { border-bottom: 1px solid var(--gc-border); gap: 8px; }
        .gc-tabs .nav-link {
            border: none; border-bottom: 3px solid transparent; border-radius: 0;
            color: var(--gc-muted); font-weight: 500; font-size: 0.92rem; padding: 12px 20px;
        }
        .gc-tabs .nav-link:hover { background-color: #f1f3f4; color: var(--gc-text); }
        .gc-tabs .nav-link.active {
            color: var(--gc-primary); border-bottom-color: var(--gc-primary); background: transparent;
        }

        /* Todo Row Item */
        .gc-todo-item {
            width: 100%; text-align: left; background: #fff;
            border: 1px solid #e8eaed; border-radius: 12px;
            padding: 14px 18px; margin-bottom: 10px;
            display: flex; align-items: center; justify-content: space-between; gap: 16px;
            cursor: pointer; transition: background-color 0.15s, box-shadow 0.15s;
        }
        .gc-todo-item:hover {
            background-color: #f8f9fa; box-shadow: 0 1px 4px rgba(60, 64, 67, 0.12);
        }
        .gc-todo-icon {
            width: 40px; height: 40px; border-radius: 50%; flex-shrink: 0;
            display: inline-flex; align-items: center; justify-content: center; font-size: 1.15rem;
        }
        .gc-icon-assigned { background-color: #e8f0fe; color: #1967d2; }
        .gc-icon-missing { background-color: #fce8e6; color: #c5221f; }
        .gc-icon-done { background-color: #e6f4ea; color: #137333; }
    </style>
</head>
<body>

<jsp:include page="common/header.jsp" />

<div class="gc-layout">
    <jsp:include page="common/sidebar.jsp">
        <jsp:param name="activePage" value="todo" />
    </jsp:include>

    <main class="gc-main" id="gcMain">
        <div class="gc-main-card">

            <!-- Top Tabs (Assigned / Missing / Done) -->
            <ul class="nav gc-tabs mb-4" id="todoTabs" role="tablist">
                <li class="nav-item" role="presentation">
                    <button class="nav-link active" data-bs-toggle="tab" data-bs-target="#tabAssigned" type="button">
                        Assigned
                        <span class="badge rounded-pill bg-light text-primary border ms-1">${fn:length(assignedList)}</span>
                    </button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link" data-bs-toggle="tab" data-bs-target="#tabMissing" type="button">
                        Missing
                        <span class="badge rounded-pill bg-light text-danger border ms-1">${fn:length(missingList)}</span>
                    </button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link" data-bs-toggle="tab" data-bs-target="#tabDone" type="button">
                        Done
                        <span class="badge rounded-pill bg-light text-success border ms-1">${fn:length(doneList)}</span>
                    </button>
                </li>
            </ul>

            <!-- Class Filter Dropdown -->
            <form action="${pageContext.request.contextPath}/todo" method="get" class="mb-4" style="max-width: 300px;">
                <select name="courseId" class="form-select rounded-3" onchange="this.form.submit()">
                    <option value="">All classes</option>
                    <c:forEach var="ec" items="${enrolledCourses}">
                        <option value="${ec.id}" ${selectedCourseId == ec.id ? 'selected' : ''}>
                            ${ec.name}
                        </option>
                    </c:forEach>
                </select>
            </form>

            <!-- Tab Contents -->
            <div class="tab-content">

                <!-- 1. Assigned Tab -->
                <div class="tab-pane fade show active" id="tabAssigned" role="tabpanel">
                    <c:choose>
                        <c:when test="${empty assignedList}">
                            <div class="text-center py-5 text-muted">
                                <i class="bi bi-check2-circle fs-1 d-block mb-2"></i>
                                <div>No assigned work right now.</div>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="item" items="${assignedList}">
                                <form action="${pageContext.request.contextPath}/classwork/assignment/detail" method="post" class="m-0">
                                    <input type="hidden" name="assignmentId" value="${item.assignmentId}">
                                    <button type="submit" class="gc-todo-item">
                                        <div class="d-flex align-items-center gap-3 min-w-0">
                                            <span class="gc-todo-icon gc-icon-assigned">
                                                <i class="bi bi-file-earmark-text"></i>
                                            </span>
                                            <div class="min-w-0">
                                                <div class="fw-medium text-truncate">${item.title}</div>
                                                <div class="small text-muted text-truncate">
                                                    ${item.courseName}
                                                    <c:if test="${not empty item.courseSection}"> · ${item.courseSection}</c:if>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="text-end flex-shrink-0">
                                            <div class="small fw-medium text-primary">
                                                <c:choose>
                                                    <c:when test="${not empty item.formattedDueDate}">Due ${item.formattedDueDate}</c:when>
                                                    <c:otherwise>No due date</c:otherwise>
                                                </c:choose>
                                            </div>
                                            <div class="small text-muted">${item.maxPoints} pts</div>
                                        </div>
                                    </button>
                                </form>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>

                <!-- 2. Missing Tab -->
                <div class="tab-pane fade" id="tabMissing" role="tabpanel">
                    <c:choose>
                        <c:when test="${empty missingList}">
                            <div class="text-center py-5 text-muted">
                                <i class="bi bi-emoji-smile fs-1 d-block mb-2"></i>
                                <div>No missing assignments!</div>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="item" items="${missingList}">
                                <form action="${pageContext.request.contextPath}/classwork/assignment/detail" method="post" class="m-0">
                                    <input type="hidden" name="assignmentId" value="${item.assignmentId}">
                                    <button type="submit" class="gc-todo-item">
                                        <div class="d-flex align-items-center gap-3 min-w-0">
                                            <span class="gc-todo-icon gc-icon-missing">
                                                <i class="bi bi-exclamation-circle"></i>
                                            </span>
                                            <div class="min-w-0">
                                                <div class="fw-medium text-truncate">${item.title}</div>
                                                <div class="small text-muted text-truncate">
                                                    ${item.courseName}
                                                    <c:if test="${not empty item.courseSection}"> · ${item.courseSection}</c:if>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="text-end flex-shrink-0">
                                            <div class="small fw-medium text-danger">Due ${item.formattedDueDate}</div>
                                            <span class="badge bg-danger-subtle text-danger rounded-pill">Missing</span>
                                        </div>
                                    </button>
                                </form>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>

                <!-- 3. Done Tab -->
                <div class="tab-pane fade" id="tabDone" role="tabpanel">
                    <c:choose>
                        <c:when test="${empty doneList}">
                            <div class="text-center py-5 text-muted">
                                <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                                <div>No completed work yet.</div>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="item" items="${doneList}">
                                <form action="${pageContext.request.contextPath}/classwork/assignment/detail" method="post" class="m-0">
                                    <input type="hidden" name="assignmentId" value="${item.assignmentId}">
                                    <button type="submit" class="gc-todo-item">
                                        <div class="d-flex align-items-center gap-3 min-w-0">
                                            <span class="gc-todo-icon gc-icon-done">
                                                <i class="bi bi-check-lg"></i>
                                            </span>
                                            <div class="min-w-0">
                                                <div class="fw-medium text-truncate">${item.title}</div>
                                                <div class="small text-muted text-truncate">
                                                    ${item.courseName}
                                                    <c:if test="${not empty item.courseSection}"> · ${item.courseSection}</c:if>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="text-end flex-shrink-0">
                                            <c:choose>
                                                <c:when test="${not empty item.scoreDisplay}">
                                                    <div class="fw-medium text-success">${item.scoreDisplay} / ${item.maxPoints}</div>
                                                    <div class="small text-muted">Graded</div>
                                                </c:when>
                                                <c:when test="${item.late}">
                                                    <span class="badge bg-warning-subtle text-warning-emphasis rounded-pill">Turned in late</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge bg-success-subtle text-success rounded-pill">Turned in</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </button>
                                </form>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>

            </div>
        </div>
    </main>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>