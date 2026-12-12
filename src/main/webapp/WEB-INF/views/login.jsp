<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign in - Classroom</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        :root {
            --gc-bg: #f0f4f9;
            --gc-primary: #0b57d0;
            --gc-primary-hover: #0842a0;
            --gc-text: #1f1f1f;
            --gc-muted: #5f6368;
            --gc-border: #dadce0;
        }

        body {
            font-family: 'Roboto', -apple-system, BlinkMacSystemFont, sans-serif;
            background: radial-gradient(circle at top left, #e8f0fe 0%, var(--gc-bg) 55%, #e3edf9 100%);
            color: var(--gc-text);
            margin: 0;
        }

        .auth-wrapper {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 16px;
        }

        .auth-card {
            max-width: 900px;
            width: 100%;
            background: #ffffff;
            border-radius: 24px;
            overflow: hidden;
            box-shadow: 0 14px 40px rgba(11, 87, 208, 0.12);
            border: 1px solid rgba(218, 220, 224, 0.7);
        }

        /* Left Brand Panel */
        .auth-brand-panel {
            background: linear-gradient(145deg, #1a73e8 0%, #0b57d0 60%, #0842a0 100%);
            color: #ffffff;
            padding: 44px 36px;
            position: relative;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .auth-brand-panel::before {
            content: "";
            position: absolute;
            width: 240px;
            height: 240px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.08);
            top: -70px;
            right: -70px;
        }

        .auth-brand-panel::after {
            content: "";
            position: absolute;
            width: 180px;
            height: 180px;
            border-radius: 50%;
            background: rgba(194, 231, 255, 0.12);
            bottom: -55px;
            left: -45px;
        }

        .brand-content {
            position: relative;
            z-index: 2;
        }

        .gc-logo-box {
            width: 42px;
            height: 42px;
            background: rgba(255, 255, 255, 0.18);
            border-radius: 12px;
            border: 1.5px solid rgba(255, 255, 255, 0.35);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            color: #ffffff;
            font-size: 1.3rem;
        }

        .gc-logo-box-mobile {
            width: 34px;
            height: 34px;
            background: linear-gradient(135deg, #1a73e8 0%, #0b57d0 100%);
            border-radius: 9px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            color: #ffffff;
            font-size: 1.05rem;
        }

        .brand-feature {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 10px 14px;
            background: rgba(255, 255, 255, 0.12);
            border-radius: 12px;
            font-size: 0.875rem;
            backdrop-filter: blur(4px);
        }

        .brand-feature i {
            font-size: 1.1rem;
            color: #c2e7ff;
        }

        /* Right Form Panel */
        .auth-form-panel {
            padding: 44px 44px;
            background: #ffffff;
        }

        .form-label {
            font-size: 0.85rem;
            font-weight: 500;
            color: #3c4043;
            margin-bottom: 6px;
        }

        .gc-input-group {
            position: relative;
        }

        .gc-input-icon {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gc-muted);
            font-size: 1rem;
            pointer-events: none;
        }

        .gc-input {
            padding: 11px 42px 11px 42px;
            border-radius: 12px;
            border: 1px solid var(--gc-border);
            font-size: 0.92rem;
            transition: border-color 0.15s, box-shadow 0.15s;
        }

        .gc-input:focus {
            border-color: var(--gc-primary);
            box-shadow: 0 0 0 3px rgba(11, 87, 208, 0.14);
        }

        .gc-toggle-pw {
            position: absolute;
            right: 10px;
            top: 50%;
            transform: translateY(-50%);
            border: none;
            background: transparent;
            color: var(--gc-muted);
            width: 32px;
            height: 32px;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
        }

        .gc-toggle-pw:hover {
            background-color: #f1f3f4;
            color: var(--gc-text);
        }

        .gc-btn-pill {
            background-color: var(--gc-primary);
            color: #ffffff;
            border: none;
            padding: 11px 24px;
            border-radius: 24px;
            font-weight: 500;
            font-size: 0.95rem;
            transition: background-color 0.15s, box-shadow 0.15s;
        }

        .gc-btn-pill:hover {
            background-color: var(--gc-primary-hover);
            box-shadow: 0 4px 12px rgba(11, 87, 208, 0.25);
            color: #ffffff;
        }

        @media (max-width: 767.98px) {
            .auth-form-panel {
                padding: 32px 24px;
            }
        }
    </style>
</head>
<body class="d-flex flex-column min-vh-100">

    <!-- 1. Public Header -->
    <jsp:include page="/WEB-INF/views/common/public_header.jsp" />

    <!-- 2. Main Login Card -->
    <main class="auth-wrapper">
        <div class="auth-card row g-0">

            <!-- Left Side: Branding Panel -->
            <div class="col-md-5 auth-brand-panel d-none d-md-flex">
                <div class="brand-content">
                    <div class="d-flex align-items-center gap-3 mb-4">
                        <span class="gc-logo-box">
                            <i class="bi bi-mortarboard-fill"></i>
                        </span>
                        <span class="fs-5 fw-medium">Classroom</span>
                    </div>

                    <h2 class="fw-medium mb-3" style="line-height: 1.3;">Welcome back!</h2>
                    <p class="small opacity-75 mb-4" style="line-height: 1.6;">
                        Sign in to access your classes, share announcements, submit assignments, and collaborate with teachers.
                    </p>

                    <div class="d-flex flex-column gap-2 mt-4">
                        <div class="brand-feature">
                            <i class="bi bi-journal-bookmark-fill"></i>
                            <span>Organized classwork &amp; materials</span>
                        </div>
                        <div class="brand-feature">
                            <i class="bi bi-clipboard-check-fill"></i>
                            <span>Easy assignment turn-in &amp; grading</span>
                        </div>
                        <div class="brand-feature">
                            <i class="bi bi-people-fill"></i>
                            <span>Seamless co-teaching support</span>
                        </div>
                    </div>
                </div>

                <div class="brand-content small opacity-75 pt-4">
                    &copy; 2026 OJT23-GCR Classroom
                </div>
            </div>

            <!-- Right Side: Login Form -->
            <div class="col-md-7 auth-form-panel d-flex flex-column justify-content-center">

                <!-- Mobile Logo -->
                <div class="d-flex d-md-none align-items-center gap-2 mb-4">
                    <span class="gc-logo-box-mobile">
                        <i class="bi bi-mortarboard-fill"></i>
                    </span>
                    <span class="fs-5 fw-medium text-dark">Classroom</span>
                </div>

                <div class="mb-4">
                    <h3 class="fw-medium mb-1">Sign in</h3>
                    <p class="text-muted small mb-0">Enter your credentials to continue to your classes</p>
                </div>

                <c:if test="${param.registered == 'true'}">
                    <div class="alert alert-success py-2 px-3 small rounded-3 d-flex align-items-center gap-2" role="alert">
                        <i class="bi bi-check-circle-fill"></i>
                        <span>Registration successful! Please sign in.</span>
                    </div>
                </c:if>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger py-2 px-3 small rounded-3 d-flex align-items-center gap-2" role="alert">
                        <i class="bi bi-exclamation-circle-fill"></i>
                        <span>${error}</span>
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/login" method="post">
                    <div class="mb-3">
                        <label class="form-label" for="loginEmail">Email address</label>
                        <div class="gc-input-group">
                            <i class="bi bi-envelope gc-input-icon"></i>
                            <input type="email" id="loginEmail" name="email" class="form-control gc-input"
                                   placeholder="name@example.com" required>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label" for="loginPassword">Password</label>
                        <div class="gc-input-group">
                            <i class="bi bi-lock gc-input-icon"></i>
                            <input type="password" id="loginPassword" name="password" class="form-control gc-input"
                                   placeholder="Enter your password" required>
                            <button type="button" class="gc-toggle-pw" onclick="togglePassword('loginPassword', this)"
                                    title="Show/Hide password">
                                <i class="bi bi-eye"></i>
                            </button>
                        </div>
                    </div>

                    <button type="submit" class="gc-btn-pill w-100">
                        Sign In <i class="bi bi-arrow-right ms-1"></i>
                    </button>
                </form>

                <div class="text-center mt-4 pt-2 border-top">
                    <span class="small text-muted">Don't have an account?</span>
                    <a href="${pageContext.request.contextPath}/register"
                       class="small fw-medium text-decoration-none ms-1" style="color: var(--gc-primary);">
                        Create one
                    </a>
                </div>
            </div>

        </div>
    </main>

    <!-- 3. Public Footer -->
    <jsp:include page="/WEB-INF/views/common/public_footer.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Password input ကို မြင်ရ/ဖျောက်ရ (text <-> password) ပြောင်းပေးပြီး မျက်လုံး icon ကိုပါ ပြောင်းပေးခြင်း
        function togglePassword(inputId, btn) {
            var input = document.getElementById(inputId);
            var icon = btn.querySelector('i');
            if (input.type === 'password') {
                input.type = 'text';
                icon.classList.remove('bi-eye');
                icon.classList.add('bi-eye-slash');
            } else {
                input.type = 'password';
                icon.classList.remove('bi-eye-slash');
                icon.classList.add('bi-eye');
            }
        }
    </script>
</body>
</html>