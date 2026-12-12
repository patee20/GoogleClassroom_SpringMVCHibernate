<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Settings - Classroom</title>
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
            font-size: 1.25rem; cursor: pointer;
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
            padding: 12px 28px 40px 24px; transition: margin-left 0.2s ease;
        }
        .gc-main.expanded { margin-left: 28px; }
        .gc-settings-wrap { max-width: 680px; margin: 12px auto; }

        /* Account Overview Card */
        .gc-overview-card {
            background-color: var(--gc-surface);
            border: 1px solid var(--gc-border);
            border-radius: 16px;
            padding: 22px 28px;
            margin-bottom: 20px;
        }
        .gc-stat-box {
            background-color: #f8fafd;
            border: 1px solid #e8eaed;
            border-radius: 12px;
            padding: 12px 14px;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .gc-stat-icon {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 1.1rem;
            flex-shrink: 0;
        }

        /* Settings Card */
        .gc-settings-card {
            background-color: var(--gc-surface);
            border: 1px solid var(--gc-border);
            border-radius: 16px;
            overflow: hidden;
            margin-bottom: 20px;
        }
        .gc-settings-header {
            padding: 22px 28px 14px;
        }
        .gc-settings-title {
            font-size: 1.5rem;
            font-weight: 400;
            color: var(--gc-text);
            margin: 0;
        }
        .gc-settings-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            padding: 18px 28px;
            border-top: 1px solid #f1f3f4;
        }
        .gc-settings-label {
            font-size: 0.82rem;
            font-weight: 500;
            color: var(--gc-muted);
            margin-bottom: 4px;
        }
        .gc-settings-value {
            font-size: 0.95rem;
            color: var(--gc-text);
        }
        .gc-action-link {
            color: var(--gc-primary);
            background: transparent;
            border: none;
            border-radius: 20px;
            padding: 7px 16px;
            font-size: 0.875rem;
            font-weight: 500;
            cursor: pointer;
            transition: background-color 0.15s;
            flex-shrink: 0;
        }
        .gc-action-link:hover {
            background-color: #edf2fa;
        }

        /* Avatars */
        .gc-profile-avatar-md {
            width: 56px; height: 56px; border-radius: 50%;
            background-color: #1a73e8; color: #ffffff;
            font-size: 1.45rem; font-weight: 500;
            display: inline-flex; align-items: center; justify-content: center;
            overflow: hidden; flex-shrink: 0; text-transform: uppercase;
        }
        .gc-profile-avatar-md img,
        .gc-profile-avatar-lg img {
            width: 100%; height: 100%; object-fit: cover;
        }
        .gc-profile-avatar-lg {
            width: 112px; height: 112px; border-radius: 50%;
            background-color: #1a73e8; color: #ffffff;
            font-size: 2.8rem; font-weight: 500;
            display: inline-flex; align-items: center; justify-content: center;
            overflow: hidden; text-transform: uppercase;
        }

        /* Modals */
        .gc-clean-modal .modal-content {
            border-radius: 20px;
            border: none;
            padding: 22px 26px 18px;
            box-shadow: 0 12px 32px rgba(0, 0, 0, 0.2);
        }
        .gc-btn-pill {
            background-color: var(--gc-primary); color: #fff; border: none;
            padding: 8px 22px; border-radius: 24px; font-size: 0.875rem; font-weight: 500;
        }
        .gc-btn-pill:hover { background-color: var(--gc-primary-hover); color: #fff; }
        .gc-btn-text {
            background: transparent; color: var(--gc-muted); border: none;
            padding: 8px 16px; border-radius: 24px; font-size: 0.875rem; font-weight: 500;
        }
        .gc-btn-text:hover { background-color: #f1f3f4; color: var(--gc-text); }
    </style>
</head>
<body>

<jsp:include page="common/header.jsp" />

<div class="gc-layout">
    <jsp:include page="common/sidebar.jsp">
        <jsp:param name="activePage" value="settings" />
    </jsp:include>

    <main class="gc-main" id="gcMain">
        <div class="gc-settings-wrap">

            <!-- Flash Messages -->
            <c:if test="${not empty profileSuccess}">
                <div class="alert alert-success alert-dismissible fade show py-2 px-3 small rounded-3 mb-3">
                    <i class="bi bi-check-circle me-2"></i>${profileSuccess}
                    <button type="button" class="btn-close py-2" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            <c:if test="${not empty profileError}">
                <div class="alert alert-danger alert-dismissible fade show py-2 px-3 small rounded-3 mb-3">
                    <i class="bi bi-exclamation-circle me-2"></i>${profileError}
                    <button type="button" class="btn-close py-2" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            <c:if test="${not empty passwordSuccess}">
                <div class="alert alert-success alert-dismissible fade show py-2 px-3 small rounded-3 mb-3">
                    <i class="bi bi-check-circle me-2"></i>${passwordSuccess}
                    <button type="button" class="btn-close py-2" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            <c:if test="${not empty passwordError}">
                <div class="alert alert-danger alert-dismissible fade show py-2 px-3 small rounded-3 mb-3">
                    <i class="bi bi-exclamation-circle me-2"></i>${passwordError}
                    <button type="button" class="btn-close py-2" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <!-- Account Overview Card -->
            <div class="gc-overview-card">
                <div class="d-flex flex-wrap align-items-center justify-content-between gap-3 pb-3 mb-3 border-bottom">
                    <div class="d-flex align-items-center gap-3">
                        <div class="gc-profile-avatar-md">
                            <c:choose>
                                <c:when test="${not empty sessionScope.loginUser.profileImage}">
                                    <img src="${pageContext.request.contextPath}/settings/profile-image?name=${sessionScope.loginUser.profileImage}"
                                         alt="${sessionScope.loginUser.name}">
                                </c:when>
                                <c:otherwise>
                                    ${fn:substring(sessionScope.loginUser.name, 0, 1)}
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div>
                            <h5 class="fw-medium mb-0 text-dark">${sessionScope.loginUser.name}</h5>
                            <div class="small text-muted">${sessionScope.loginUser.email}</div>
                        </div>
                    </div>

                    <span class="badge rounded-pill bg-success-subtle text-success px-3 py-2 fw-normal">
                        <i class="bi bi-check-circle-fill me-1"></i>Active Account
                    </span>
                </div>

                <div class="row g-3">
                    <div class="col-sm-4">
                        <div class="gc-stat-box">
                            <span class="gc-stat-icon" style="background-color: #f3e8fd; color: #7627bb;">
                                <i class="bi bi-easel"></i>
                            </span>
                            <div>
                                <div class="fs-5 fw-medium text-dark lh-1">${fn:length(teachingCourses)}</div>
                                <div class="small text-muted mt-1">Teaching</div>
                            </div>
                        </div>
                    </div>

                    <div class="col-sm-4">
                        <div class="gc-stat-box">
                            <span class="gc-stat-icon" style="background-color: #e6f4ea; color: #137333;">
                                <i class="bi bi-book"></i>
                            </span>
                            <div>
                                <div class="fs-5 fw-medium text-dark lh-1">${fn:length(enrolledCourses)}</div>
                                <div class="small text-muted mt-1">Enrolled</div>
                            </div>
                        </div>
                    </div>

                    <div class="col-sm-4">
                        <div class="gc-stat-box">
                            <span class="gc-stat-icon" style="background-color: #e8f0fe; color: #1967d2;">
                                <i class="bi bi-collection"></i>
                            </span>
                            <div>
                                <div class="fs-5 fw-medium text-dark lh-1">
                                    ${fn:length(teachingCourses) + fn:length(enrolledCourses)}
                                </div>
                                <div class="small text-muted mt-1">Total Classes</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Profile Settings Card -->
            <div class="gc-settings-card">
                <div class="gc-settings-header">
                    <h2 class="gc-settings-title">Profile</h2>
                </div>

                <!-- Profile Picture Row -->
                <div class="gc-settings-row">
                    <div class="d-flex align-items-center gap-3">
                        <div class="gc-profile-avatar-md">
                            <c:choose>
                                <c:when test="${not empty sessionScope.loginUser.profileImage}">
                                    <img src="${pageContext.request.contextPath}/settings/profile-image?name=${sessionScope.loginUser.profileImage}"
                                         alt="${sessionScope.loginUser.name}">
                                </c:when>
                                <c:otherwise>
                                    ${fn:substring(sessionScope.loginUser.name, 0, 1)}
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div>
                            <div class="gc-settings-label mb-0">Profile picture</div>
                            <div class="small text-muted">A picture helps personalize your account</div>
                        </div>
                    </div>
                    <button type="button" class="gc-action-link" data-bs-toggle="modal" data-bs-target="#photoModal">
                        Change
                    </button>
                </div>

                <!-- Name Row -->
                <div class="gc-settings-row">
                    <div>
                        <div class="gc-settings-label">Name</div>
                        <div class="gc-settings-value">${sessionScope.loginUser.name}</div>
                    </div>
                    <button type="button" class="gc-action-link" data-bs-toggle="modal" data-bs-target="#nameModal">
                        Edit
                    </button>
                </div>

                <!-- Email Row -->
                <div class="gc-settings-row">
                    <div>
                        <div class="gc-settings-label">Email</div>
                        <div class="gc-settings-value">${sessionScope.loginUser.email}</div>
                    </div>
                    <button type="button" class="gc-action-link" data-bs-toggle="modal" data-bs-target="#emailModal">
                        Edit
                    </button>
                </div>

                <!-- Password Row -->
                <div class="gc-settings-row">
                    <div>
                        <div class="gc-settings-label">Password</div>
                        <div class="gc-settings-value">••••••••</div>
                    </div>
                    <button type="button" class="gc-action-link" data-bs-toggle="modal" data-bs-target="#passwordModal">
                        Change
                    </button>
                </div>
            </div>

        </div>
    </main>
</div>

<!-- Modal: Change Profile Photo -->
<div class="modal fade gc-clean-modal" id="photoModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered" style="max-width: 420px;">
        <div class="modal-content">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h5 class="fw-normal m-0">Profile picture</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <form action="${pageContext.request.contextPath}/settings/profile" method="post" enctype="multipart/form-data">
                <input type="hidden" name="name" value="${fn:escapeXml(sessionScope.loginUser.name)}">

                <div class="text-center my-3">
                    <div class="gc-profile-avatar-lg mx-auto mb-3" id="avatarPreviewBox">
                        <c:choose>
                            <c:when test="${not empty sessionScope.loginUser.profileImage}">
                                <img src="${pageContext.request.contextPath}/settings/profile-image?name=${sessionScope.loginUser.profileImage}"
                                     alt="${sessionScope.loginUser.name}">
                            </c:when>
                            <c:otherwise>
                                ${fn:substring(sessionScope.loginUser.name, 0, 1)}
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <input type="file" name="profilePhoto" id="profilePhotoInput" accept="image/*" class="d-none">
                    <div class="d-flex justify-content-center gap-2 mb-2">
                        <button type="button" class="btn btn-outline-primary btn-sm rounded-pill px-3" id="btnChoosePhoto">
                            <i class="bi bi-camera me-1"></i>Choose photo
                        </button>
                        <c:if test="${not empty sessionScope.loginUser.profileImage}">
                            <button type="submit" form="removePhotoForm"
                                    class="btn btn-outline-danger btn-sm rounded-pill px-3"
                                    onclick="return confirm('Remove profile photo?');">
                                <i class="bi bi-trash me-1"></i>Remove
                            </button>
                        </c:if>
                    </div>
                    <div class="small text-muted" id="selectedPhotoName">JPG, PNG or GIF</div>
                </div>

                <div class="d-flex justify-content-end gap-2 pt-3 border-top">
                    <button type="button" class="gc-btn-text" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="gc-btn-pill" id="savePhotoBtn" disabled>Save</button>
                </div>
            </form>

            <form id="removePhotoForm" action="${pageContext.request.contextPath}/settings/profile/remove-photo"
                  method="post" class="d-none"></form>
        </div>
    </div>
</div>

<!-- Modal: Edit Name -->
<div class="modal fade gc-clean-modal" id="nameModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered" style="max-width: 420px;">
        <div class="modal-content">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h5 class="fw-normal m-0">Change name</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <form action="${pageContext.request.contextPath}/settings/profile" method="post">
                <div class="mb-4">
                    <label for="profileNameInput" class="form-label small fw-medium text-muted">Full name</label>
                    <input type="text" name="name" id="profileNameInput" class="form-control rounded-3"
                           value="${fn:escapeXml(sessionScope.loginUser.name)}" minlength="2" maxlength="50" required>
                </div>

                <div class="d-flex justify-content-end gap-2">
                    <button type="button" class="gc-btn-text" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="gc-btn-pill">Save</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Modal: Change Password -->
<div class="modal fade gc-clean-modal" id="passwordModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered" style="max-width: 440px;">
        <div class="modal-content">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h5 class="fw-normal m-0">Change password</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <form action="${pageContext.request.contextPath}/settings/password" method="post">
                <div class="mb-3">
                    <label class="form-label small fw-medium text-muted">Current password</label>
                    <input type="password" name="currentPassword" class="form-control rounded-3" required>
                </div>

                <div class="mb-3">
                    <label class="form-label small fw-medium text-muted">New password</label>
                    <input type="password" name="newPassword" class="form-control rounded-3" minlength="6" required>
                </div>

                <div class="mb-4">
                    <label class="form-label small fw-medium text-muted">Confirm new password</label>
                    <input type="password" name="confirmPassword" class="form-control rounded-3" minlength="6" required>
                </div>

                <div class="d-flex justify-content-end gap-2">
                    <button type="button" class="gc-btn-text" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="gc-btn-pill">Update</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Modal: Edit Email -->
<div class="modal fade gc-clean-modal" id="emailModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered" style="max-width: 420px;">
        <div class="modal-content">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h5 class="fw-normal m-0">Change email</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <form action="${pageContext.request.contextPath}/settings/email" method="post">
                <div class="mb-4">
                    <label for="profileEmailInput" class="form-label small fw-medium text-muted">Email address</label>
                    <input type="email" name="email" id="profileEmailInput" class="form-control rounded-3"
                           value="${fn:escapeXml(sessionScope.loginUser.email)}" maxlength="150" required>
                </div>

                <div class="d-flex justify-content-end gap-2">
                    <button type="button" class="gc-btn-text" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="gc-btn-pill">Save</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Profile photo picker and live preview
    var btnChoose = document.getElementById('btnChoosePhoto');
    var photoInput = document.getElementById('profilePhotoInput');
    var previewBox = document.getElementById('avatarPreviewBox');
    var photoNameLabel = document.getElementById('selectedPhotoName');
    var savePhotoBtn = document.getElementById('savePhotoBtn');

    btnChoose.addEventListener('click', function () {
        photoInput.click();
    });

    photoInput.addEventListener('change', function () {
        if (this.files && this.files[0]) {
            var file = this.files[0];
            photoNameLabel.textContent = file.name;
            savePhotoBtn.disabled = false;
            var reader = new FileReader();
            reader.onload = function (e) {
                previewBox.innerHTML = '<img src="' + e.target.result + '" alt="Preview">';
            };
            reader.readAsDataURL(file);
        }
    });
</script>
</body>
</html>