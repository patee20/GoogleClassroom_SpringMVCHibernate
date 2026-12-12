<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<style>
    /* Unified Blue Brand Icon in Navbar */
    .gc-brand-icon {
        width: 34px;
        height: 34px;
        border-radius: 10px;
        background: linear-gradient(135deg, #1a73e8 0%, #0b57d0 100%);
        color: #ffffff;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.1rem;
        box-shadow: 0 2px 6px rgba(26, 115, 232, 0.25);
    }

    /* Custom Modern Create/Edit/Join Class Modal */
    .custom-class-modal .modal-content {
        border: none;
        border-radius: 18px;
        overflow: hidden;
        box-shadow: 0 18px 45px rgba(15, 23, 42, 0.18);
        background-color: #ffffff;
    }

    .custom-modal-header {
        background: linear-gradient(135deg, #1a73e8 0%, #0b57d0 100%);
        color: #ffffff;
        padding: 20px 24px;
        display: flex;
        align-items: center;
        justify-content: space-between;
    }

    .custom-modal-icon {
        width: 42px;
        height: 42px;
        border-radius: 12px;
        background: rgba(255, 255, 255, 0.18);
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.25rem;
        flex-shrink: 0;
    }

    .custom-modal-body {
        padding: 24px;
    }

    .custom-form-label {
        font-size: 0.82rem;
        font-weight: 600;
        color: #334155;
        margin-bottom: 6px;
        display: block;
    }

    .custom-input-wrap {
        position: relative;
    }

    .custom-input-wrap i {
        position: absolute;
        left: 13px;
        top: 50%;
        transform: translateY(-50%);
        color: #64748b;
        font-size: 0.95rem;
        pointer-events: none;
    }

    .custom-input {
        width: 100%;
        padding: 10px 14px 10px 38px;
        border: 1.5px solid #cbd5e1;
        border-radius: 10px;
        font-size: 0.9rem;
        color: #0f172a;
        background-color: #f8fafc;
        transition: all 0.15s ease;
    }

    .custom-input:focus {
        outline: none;
        background-color: #ffffff;
        border-color: #1a73e8;
        box-shadow: 0 0 0 3px rgba(26, 115, 232, 0.14);
    }

    .custom-modal-footer {
        background-color: #f8fafc;
        border-top: 1px solid #e2e8f0;
        padding: 14px 24px;
        display: flex;
        justify-content: flex-end;
        gap: 10px;
    }

    .custom-btn-cancel {
        background: #ffffff;
        border: 1.5px solid #cbd5e1;
        color: #475569;
        border-radius: 10px;
        padding: 8px 18px;
        font-size: 0.875rem;
        font-weight: 500;
    }

    .custom-btn-cancel:hover {
        background: #f1f5f9;
        color: #0f172a;
    }

    .custom-btn-submit {
        background: #1a73e8;
        border: none;
        color: #ffffff;
        border-radius: 10px;
        padding: 8px 20px;
        font-size: 0.875rem;
        font-weight: 500;
    }

    .custom-btn-submit:hover {
        background: #1557b0;
        color: #ffffff;
    }
</style>

<!-- Top Navbar -->
<header class="gc-navbar">
    <div class="d-flex align-items-center">
        <button class="gc-icon-btn" id="sidebarToggleBtn" type="button" title="Main menu">
            <i class="bi bi-list"></i>
        </button>

        <a href="${pageContext.request.contextPath}/course/list" class="gc-brand">
            <span class="gc-brand-icon"><i class="bi bi-mortarboard-fill"></i></span>
            <span class="fw-semibold" style="color: #1f1f1f;">Classroom</span>
        </a>

        <c:if test="${not empty param.courseName}">
            <i class="bi bi-chevron-right mx-2 text-muted small"></i>
            <span class="fw-medium text-dark text-truncate" style="max-width: 240px;">
                ${param.courseName}
            </span>
        </c:if>
    </div>

    <div class="d-flex align-items-center gap-2">
        <!-- + Dropdown (Create / Join Class) -->
        <div class="dropdown">
            <button class="gc-icon-btn" type="button" data-bs-toggle="dropdown" title="Create or join a class">
                <i class="bi bi-plus-lg"></i>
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

        <!-- Profile Avatar Dropdown -->
        <div class="dropdown ms-1">
            <button class="gc-avatar p-0 overflow-hidden" type="button" data-bs-toggle="dropdown" title="${sessionScope.loginUser.name}">
                <c:choose>
                    <c:when test="${not empty sessionScope.loginUser.profileImage}">
                        <img src="${pageContext.request.contextPath}/settings/profile-image?name=${sessionScope.loginUser.profileImage}"
                             alt="${sessionScope.loginUser.name}"
                             style="width: 100%; height: 100%; object-fit: cover; display: block;">
                    </c:when>
                    <c:otherwise>
                        ${fn:substring(sessionScope.loginUser.name, 0, 1)}
                    </c:otherwise>
                </c:choose>
            </button>
            <ul class="dropdown-menu dropdown-menu-end p-2" style="min-width: 230px;">
                <li class="px-3 py-2 border-bottom mb-1">
                    <div class="fw-medium text-dark">${sessionScope.loginUser.name}</div>
                    <div class="small text-muted text-truncate">${sessionScope.loginUser.email}</div>
                </li>
                <li>
                    <a class="dropdown-item rounded" href="${pageContext.request.contextPath}/settings">
                        <i class="bi bi-gear me-2"></i>Settings
                    </a>
                </li>
                <li>
                    <a class="dropdown-item rounded text-danger" href="${pageContext.request.contextPath}/logout">
                        <i class="bi bi-box-arrow-right me-2"></i>Sign out
                    </a>
                </li>
            </ul>
        </div>
    </div>
</header>

<!-- Create Class Form Modal -->
<div class="modal fade custom-class-modal" id="createClassModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered" style="max-width: 540px;">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/course/create" method="post" id="createClassForm">
                <div class="custom-modal-header">
                    <div class="d-flex align-items-center gap-3">
                        <span class="custom-modal-icon">
                            <i class="bi bi-journal-plus"></i>
                        </span>
                        <div>
                            <h5 class="mb-0 fw-semibold fs-5">Create New Class</h5>
                            <small class="opacity-75">Set up a workspace for your course</small>
                        </div>
                    </div>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <div class="custom-modal-body">
                    <div class="mb-3">
                        <label class="custom-form-label" for="classNameInput">
                            Class Name <span class="text-danger">*</span>
                        </label>
                        <div class="custom-input-wrap">
                            <i class="bi bi-book"></i>
                            <input type="text" name="name" id="classNameInput" class="custom-input" required>
                        </div>
                    </div>

                    <div class="row g-3 mb-3">
                        <div class="col-sm-6">
                            <label class="custom-form-label" for="sectionInput">Section</label>
                            <div class="custom-input-wrap">
                                <i class="bi bi-layers"></i>
                                <input type="text" name="section" id="sectionInput" class="custom-input">
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <label class="custom-form-label" for="levelInput">Level(s)</label>
                            <div class="custom-input-wrap">
                                <i class="bi bi-bar-chart"></i>
                                <input type="text" id="levelInput" class="custom-input">
                            </div>
                        </div>
                    </div>

                    <div class="row g-3">
                        <div class="col-sm-6">
                            <label class="custom-form-label" for="subjectInput">Subject</label>
                            <div class="custom-input-wrap">
                                <i class="bi bi-tag"></i>
                                <input type="text" id="subjectInput" class="custom-input">
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <label class="custom-form-label" for="roomInput">Room</label>
                            <div class="custom-input-wrap">
                                <i class="bi bi-door-open"></i>
                                <input type="text" id="roomInput" class="custom-input">
                            </div>
                        </div>
                    </div>

                    <!-- Level(s), Subject, Room တွေကို ERD ရဲ့ description column ထဲ စုသိမ်းပေးမယ့် hidden input -->
                    <input type="hidden" name="description" id="combinedDescription">
                </div>

                <div class="custom-modal-footer">
                    <button type="button" class="custom-btn-cancel" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="custom-btn-submit" id="createClassSubmitBtn">
                        <i class="bi bi-plus-circle me-1"></i> Create Class
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Join Class Modal -->
<div class="modal fade custom-class-modal" id="joinClassModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered" style="max-width: 460px;">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/course/join" method="post">
                <div class="custom-modal-header">
                    <div class="d-flex align-items-center gap-3">
                        <span class="custom-modal-icon">
                            <i class="bi bi-door-open"></i>
                        </span>
                        <div>
                            <h5 class="mb-0 fw-semibold fs-5">Join a Class</h5>
                            <small class="opacity-75">Enter the class code from your teacher</small>
                        </div>
                    </div>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <div class="custom-modal-body">
                    <label class="custom-form-label" for="classCodeInput">
                        Class Code <span class="text-danger">*</span>
                    </label>
                    <div class="custom-input-wrap">
                        <i class="bi bi-key"></i>
                        <input type="text" name="classCode" id="classCodeInput"
                               class="custom-input text-uppercase" required>
                    </div>
                    <small class="text-muted d-block mt-2" style="font-size: 0.78rem;">
                        Ask your teacher for the class code, then enter it here.
                    </small>
                </div>

                <div class="custom-modal-footer">
                    <button type="button" class="custom-btn-cancel" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="custom-btn-submit">
                        <i class="bi bi-box-arrow-in-right me-1"></i> Join Class
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function () {
        var createForm = document.getElementById('createClassForm');

        // Submit နှိပ်တဲ့အခါ Level, Subject, Room ကို description ထဲ စုထည့်ပေးခြင်း
        createForm.addEventListener('submit', function () {
            var parts = [];
            var level = document.getElementById('levelInput').value.trim();
            var subject = document.getElementById('subjectInput').value.trim();
            var room = document.getElementById('roomInput').value.trim();

            if (level) parts.push('Level: ' + level);
            if (subject) parts.push('Subject: ' + subject);
            if (room) parts.push('Room: ' + room);

            document.getElementById('combinedDescription').value = parts.join(' | ');
        });
    });
</script>