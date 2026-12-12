<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>To review - Classroom</title>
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

        /* Review Row Item */
        .gc-review-item {
            width: 100%; text-align: left; background: #fff;
            border: 1px solid #e8eaed; border-radius: 12px;
            padding: 14px 20px; margin-bottom: 10px;
            display: flex; align-items: center; justify-content: space-between; gap: 16px;
            cursor: pointer; transition: background-color 0.15s, box-shadow 0.15s;
        }
        .gc-review-item:hover {
            background-color: #f8f9fa; box-shadow: 0 1px 4px rgba(60, 64, 67, 0.12);
        }
        .gc-review-icon {
            width: 40px; height: 40px; border-radius: 50%; flex-shrink: 0;
            display: inline-flex; align-items: center; justify-content: center; font-size: 1.15rem;
        }
        .gc-icon-pending { background-color: #e8f0fe; color: #1967d2; }
        .gc-icon-reviewed { background-color: #e6f4ea; color: #137333; }

        /* Simple Status Badges */
        .gc-status-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 6px 14px;
            border-radius: 999px;
            font-size: 0.82rem;
            font-weight: 500;
            white-space: nowrap;
            flex-shrink: 0;
        }
        .gc-badge-pending {
            background-color: #e8f0fe;
            color: #1967d2;
        }
        .gc-badge-not-submitted {
            background-color: #e8eaed;
            color: #5f6368;
        }
        .gc-badge-reviewed {
            background-color: #e6f4ea;
            color: #137333;
        }
    </style>
</head>
<body>

<jsp:include page="common/header.jsp" />

<div class="gc-layout">
    <jsp:include page="common/sidebar.jsp">
        <jsp:param name="activePage" value="toreview" />
    </jsp:include>

    <main class="gc-main" id="gcMain">
        <div class="gc-main-card">

            <!-- Top Tabs (To review / Reviewed) -->
            <ul class="nav gc-tabs mb-4" id="reviewTabs" role="tablist">
                <li class="nav-item" role="presentation">
                    <button class="nav-link active" data-bs-toggle="tab" data-bs-target="#tabToReview" type="button">
                        To review
                        <span class="badge rounded-pill bg-light text-primary border ms-1">${fn:length(toReviewList)}</span>
                    </button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link" data-bs-toggle="tab" data-bs-target="#tabReviewed" type="button">
                        Reviewed
                        <span class="badge rounded-pill bg-light text-success border ms-1">${fn:length(reviewedList)}</span>
                    </button>
                </li>
            </ul>

            <!-- Class Filter Dropdown -->
            <form action="${pageContext.request.contextPath}/to-review" method="get" class="mb-4" style="max-width: 300px;">
                <select name="courseId" class="form-select rounded-3" onchange="this.form.submit()">
                    <option value="">All classes</option>
                    <c:forEach var="tc" items="${teachingCourses}">
                        <option value="${tc.id}" ${selectedCourseId == tc.id ? 'selected' : ''}>
                            ${tc.name}
                        </option>
                    </c:forEach>
                </select>
            </form>

            <!-- Tab Contents -->
            <div class="tab-content">

                <!-- 1. To Review Tab -->
                <div class="tab-pane fade show active" id="tabToReview" role="tabpanel">
                    <c:choose>
                        <c:when test="${empty toReviewList}">
                            <div class="text-center py-5 text-muted">
                                <i class="bi bi-check2-all fs-1 d-block mb-2"></i>
                                <div>All caught up! No assignments waiting for review.</div>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="item" items="${toReviewList}">
									<div class="gc-review-item" style="cursor: default;">
										<form
											action="${pageContext.request.contextPath}/classwork/assignment/detail"
											method="post" class="m-0 flex-grow-1 min-w-0">
											<input type="hidden" name="assignmentId"
												value="${item.assignmentId}">
											<button type="submit"
												class="btn btn-link text-decoration-none text-start p-0 w-100 d-flex align-items-center gap-3 text-dark">
												<span class="gc-review-icon gc-icon-pending"> <i
													class="bi bi-file-earmark-text"></i>
												</span>
												<div class="min-w-0">
													<div class="fw-medium text-truncate">${item.title}</div>
													<div class="small text-muted text-truncate">
														${item.courseName}
														<c:if test="${not empty item.courseSection}"> · ${item.courseSection}</c:if>
														<c:if test="${not empty item.formattedDueDate}"> · Due ${item.formattedDueDate}</c:if>
													</div>
												</div>
											</button>
										</form>

										<div class="d-flex align-items-center gap-2 flex-shrink-0">
											<c:choose>
												<c:when test="${item.turnedInCount > 0}">
													<span class="gc-status-badge gc-badge-pending">Pending
														(${item.turnedInCount})</span>
												</c:when>
												<c:otherwise>
													<span class="gc-status-badge gc-badge-not-submitted">Not
														submitted</span>
												</c:otherwise>
											</c:choose>

											<form
												action="${pageContext.request.contextPath}/to-review/toggle"
												method="post" class="m-0">
												<input type="hidden" name="assignmentId"
													value="${item.assignmentId}">
												<c:if test="${not empty selectedCourseId}">
													<input type="hidden" name="courseId"
														value="${selectedCourseId}">
												</c:if>
												<button type="submit"
													class="btn btn-sm btn-outline-success rounded-pill px-3"
													title="Mark as reviewed">
													<i class="bi bi-check2 me-1"></i>Mark as reviewed
												</button>
											</form>
										</div>
									</div>
								</c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>

                <!-- 2. Reviewed Tab -->
                <div class="tab-pane fade" id="tabReviewed" role="tabpanel">
                    <c:choose>
                        <c:when test="${empty reviewedList}">
                            <div class="text-center py-5 text-muted">
                                <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                                <div>No fully reviewed assignments yet.</div>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="item" items="${reviewedList}">
									<div class="gc-review-item" style="cursor: default;">
										<form
											action="${pageContext.request.contextPath}/classwork/assignment/detail"
											method="post" class="m-0 flex-grow-1 min-w-0">
											<input type="hidden" name="assignmentId"
												value="${item.assignmentId}">
											<button type="submit"
												class="btn btn-link text-decoration-none text-start p-0 w-100 d-flex align-items-center gap-3 text-dark">
												<span class="gc-review-icon gc-icon-reviewed"> <i
													class="bi bi-check-lg"></i>
												</span>
												<div class="min-w-0">
													<div class="fw-medium text-truncate">${item.title}</div>
													<div class="small text-muted text-truncate">
														${item.courseName}
														<c:if test="${not empty item.courseSection}"> · ${item.courseSection}</c:if>
														<c:if test="${not empty item.formattedDueDate}"> · Due ${item.formattedDueDate}</c:if>
													</div>
												</div>
											</button>
										</form>

										<div class="d-flex align-items-center gap-2 flex-shrink-0">
											<span class="gc-status-badge gc-badge-reviewed"> <i
												class="bi bi-check-circle-fill"></i> Reviewed
											</span>

											<form
												action="${pageContext.request.contextPath}/to-review/toggle"
												method="post" class="m-0">
												<input type="hidden" name="assignmentId"
													value="${item.assignmentId}">
												<c:if test="${not empty selectedCourseId}">
													<input type="hidden" name="courseId"
														value="${selectedCourseId}">
												</c:if>
												<button type="submit"
													class="btn btn-sm btn-outline-secondary rounded-pill px-3"
													title="Move back to To review">
													<i class="bi bi-arrow-counterclockwise me-1"></i>Undo
												</button>
											</form>
										</div>
									</div>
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