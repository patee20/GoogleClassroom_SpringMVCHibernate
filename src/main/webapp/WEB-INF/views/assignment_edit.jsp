<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Assignment - ${course.name}</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        :root {
            --gc-bg: #f8fafd;
            --gc-surface: #ffffff;
            --gc-primary: #0b57d0;
            --gc-primary-hover: #0842a0;
            --gc-text: #1f1f1f;
            --gc-muted: #5f6368;
            --gc-border: #dadce0;
            --app-bg: #f8fafd;
            --app-surface: #ffffff;
            --app-primary: #0b57d0;
            --app-primary-hover: #0842a0;
            --app-text: #1f1f1f;
            --app-muted: #5f6368;
            --app-border: #e0e3e7;
            --gc-pill-active: #c2e7ff;
			--sidebar-width: 260px;
        }
        body {
            font-family: 'Roboto', -apple-system, BlinkMacSystemFont, sans-serif;
            background-color: var(--gc-bg);
            color: var(--gc-text);
            margin: 0;
            min-height: 100vh;
            
        }
        /* common/header.jsp အတွက် CSS */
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
            border-bottom: 1px solid #e8eaed;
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
       
        .form-shell {
            max-width: 760px;
            margin: 24px auto 48px;
            padding: 0 16px;
        }
        
        .back-link {
            display: inline-flex; align-items: center; gap: 6px;
            color: var(--app-muted); text-decoration: none;
            font-size: 0.9rem; font-weight: 500; margin-bottom: 14px;
            transition: color 0.15s;
        }
        .back-link:hover { color: var(--app-primary); }
        .form-card {
            background: var(--app-surface);
            border: 1px solid var(--app-border);
            border-radius: 16px;
            box-shadow: 0 4px 20px rgba(15, 23, 42, 0.05);
            overflow: hidden;
        }
        .form-card-header {
            padding: 20px 28px;
            border-bottom: 1px solid var(--app-border);
            display: flex; align-items: center; justify-content: space-between;
            flex-wrap: wrap; gap: 12px;
        }
        .header-icon {
            width: 40px; height: 40px; border-radius: 10px;
            background-color: #e8f0fe; color: var(--app-primary);
            display: inline-flex; align-items: center; justify-content: center;
            font-size: 1.2rem;
        }
        .form-card-body { padding: 24px 28px; }
        .form-card-footer {
            padding: 16px 28px; background-color: #fafbfd;
            border-top: 1px solid var(--app-border);
            display: flex; justify-content: flex-end; gap: 10px;
        }
        .field-label { font-size: 0.85rem; font-weight: 500; color: #3c4043; margin-bottom: 6px; }
        .form-control, .form-select {
            border-radius: 10px; border-color: #d2d6dc;
            padding: 10px 14px; font-size: 0.92rem;
        }
        .form-control:focus, .form-select:focus {
            border-color: var(--app-primary);
            box-shadow: 0 0 0 3px rgba(11, 87, 208, 0.12);
        }
        .attach-dropzone {
            border: 1.5px dashed #cbd5e1; border-radius: 12px;
            background-color: #f8fafd; padding: 18px;
        }
        .attach-btn {
            background: #ffffff; border: 1px solid #d2d6dc; border-radius: 20px;
            padding: 7px 16px; font-size: 0.85rem; font-weight: 500; color: var(--app-text);
            display: inline-flex; align-items: center; gap: 7px;
            transition: background-color 0.15s, border-color 0.15s;
        }
        .attach-btn:hover { background-color: #edf2fa; border-color: var(--app-primary); color: var(--app-primary); }
        .attach-preview-card {
            display: flex; align-items: center; justify-content: space-between;
            border: 1px solid var(--app-border); border-radius: 10px;
            padding: 10px 14px; background: #ffffff; margin-bottom: 10px;
        }
        .btn-primary-pill {
            background-color: var(--app-primary); color: #ffffff; border: none;
            border-radius: 24px; padding: 9px 26px; font-size: 0.9rem; font-weight: 500;
        }
        .btn-primary-pill:hover { background-color: var(--app-primary-hover); color: #ffffff; }
        .btn-cancel-pill {
            background: #ffffff; color: #3c4043; border: 1px solid #d2d6dc;
            border-radius: 24px; padding: 9px 20px; font-size: 0.9rem; font-weight: 500;
            text-decoration: none;
        }
        .btn-cancel-pill:hover { background: #f1f3f4; color: #1f1f1f; }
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

<div class="form-shell">
    <a href="${pageContext.request.contextPath}/course/classwork" class="back-link">
        <i class="bi bi-arrow-left"></i> Back to Classwork
    </a>

    <form action="${pageContext.request.contextPath}/classwork/assignment/update"
          method="post" enctype="multipart/form-data">
        <input type="hidden" name="courseId" value="${course.id}">
        <input type="hidden" name="assignmentId" value="${assignment.id}">

        <div class="form-card">
            <div class="form-card-header">
                <div class="d-flex align-items-center gap-3">
                    <span class="header-icon">
                        <i class="bi bi-clipboard-check-fill"></i>
                    </span>
                    <div>
                        <h5 class="mb-0 fw-medium">Edit Assignment</h5>
                        <div class="text-muted small">${course.name}</div>
                    </div>
                </div>
                <span class="badge rounded-pill bg-light text-secondary border px-3 py-2 fw-normal">
                    <i class="bi bi-people me-1"></i>All students
                </span>
            </div>

            <div class="form-card-body">
                <div class="mb-3">
                    <label for="asgTitleInput" class="field-label">Title <span class="text-danger">*</span></label>
                    <input type="text" name="title" id="asgTitleInput" class="form-control"
                           value="${fn:escapeXml(assignment.title)}" required>
                </div>

                <div class="mb-4">
                    <label for="asgDescInput" class="field-label">Instructions (optional)</label>
                    <textarea name="description" id="asgDescInput" class="form-control" rows="4"
                              placeholder="Add instructions for students...">${fn:escapeXml(assignment.description)}</textarea>
                </div>

                <div class="row g-3 mb-4">
                    <div class="col-sm-3">
                        <label for="pointsInput" class="field-label">Points</label>
                        <input type="number" name="maxPoints" id="pointsInput" class="form-control"
                               value="${not empty assignment.maxPoints ? assignment.maxPoints : 100}" min="0">
                    </div>
                    <div class="col-sm-5">
                        <label for="dueDateInput" class="field-label">Due Date</label>
                        <input type="datetime-local" name="dueDate" id="dueDateInput"
                               class="form-control" value="${assignment.dueDateInput}">
                    </div>
                    <div class="col-sm-4">
                        <label for="topicSelect" class="field-label">Topic</label>
                        <select name="topicId" id="topicSelect" class="form-select">
                            <option value="0" ${empty assignment.topicId ? 'selected' : ''}>No topic</option>
                            <c:forEach var="t" items="${topics}">
                                <option value="${t.id}" ${assignment.topicId == t.id ? 'selected' : ''}>${t.name}</option>
                            </c:forEach>
                            <option value="-1">+ Create topic</option>
                        </select>
                    </div>
                </div>

                <div id="newTopicWrapper" class="d-none mb-4">
                    <label for="newTopicInput" class="field-label">New Topic Name</label>
                    <input type="text" name="newTopicName" id="newTopicInput"
                           class="form-control" placeholder="Enter new topic name">
                </div>

                <div class="mb-1">
                    <label class="field-label">Attachments</label>
                    <div class="attach-dropzone">
                        <!-- ရှိပြီးသား Attachments များ (Remove checkbox ခြစ်ပြီး ဖြုတ်နိုင်သည်) -->
                        <c:if test="${not empty assignment.files}">
                            <div class="mb-3">
                                <label class="form-label small fw-medium mb-2">Current Attachments</label>
                                <c:forEach var="f" items="${assignment.files}">
                                    <div class="attach-preview-card">
                                        <div class="d-flex align-items-center gap-2 overflow-hidden">
                                            <i class="bi ${f.fileType == 'YouTube video' ? 'bi-youtube text-danger' : (f.fileType == 'Link' ? 'bi-link-45deg text-secondary' : 'bi-file-earmark-text-fill text-primary')} fs-5"></i>
                                            <div class="overflow-hidden">
                                                <div class="fw-medium small text-truncate">${f.fileName}</div>
                                                <div class="text-muted" style="font-size:0.75rem;">${f.fileType}</div>
                                            </div>
                                        </div>
                                        <div class="form-check m-0 flex-shrink-0 ms-2">
                                            <input class="form-check-input" type="checkbox"
                                                   name="removeFileIds" value="${f.id}" id="rm_${f.id}">
                                            <label class="form-check-label small text-danger" for="rm_${f.id}">Remove</label>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:if>

                        <div class="mb-3">
                            <label class="form-label small fw-medium mb-1">Add More Files</label>
                            <input type="file" name="files" class="form-control form-control-sm" multiple>
                        </div>

                        <div>
                            <label class="form-label small fw-medium mb-1">Add Links / YouTube URLs</label>
                            <div id="linkInputsWrap">
                                <input type="text" name="linkUrls" class="form-control form-control-sm mb-2"
                                       placeholder="https://... (Website link or YouTube URL)">
                            </div>
                            <button type="button" class="btn btn-sm btn-outline-primary rounded-pill px-3" id="addLinkRowBtn">
                                <i class="bi bi-plus-lg me-1"></i>Add another link
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <div class="form-card-footer">
                <a href="${pageContext.request.contextPath}/course/classwork" class="btn-cancel-pill">Cancel</a>
                <button type="submit" class="btn-primary-pill" id="saveAsgBtn">Save</button>
            </div>
        </div>
    </form>
    </div>
    </main>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // 1. Create Topic အကွက် အဖွင့်/အပိတ်
    var topicSelect = document.getElementById('topicSelect');
    var newTopicWrapper = document.getElementById('newTopicWrapper');
    var newTopicInput = document.getElementById('newTopicInput');
    topicSelect.addEventListener('change', function () {
        var isNew = this.value === '-1';
        newTopicWrapper.classList.toggle('d-none', !isNew);
        if (isNew) { newTopicInput.focus(); } else { newTopicInput.value = ''; }
    });

    // 2. Link အကွက် အသစ်ထပ်တိုးခြင်း
    document.getElementById('addLinkRowBtn').addEventListener('click', function () {
        var row = document.createElement('div');
        row.className = 'input-group input-group-sm mb-2';
        row.innerHTML =
            '<input type="text" name="linkUrls" class="form-control" placeholder="https://...">' +
            '<button type="button" class="btn btn-outline-danger" onclick="this.parentElement.remove()">' +
                '<i class="bi bi-x-lg"></i>' +
            '</button>';
        document.getElementById('linkInputsWrap').appendChild(row);
    });
</script>
</body>
</html>