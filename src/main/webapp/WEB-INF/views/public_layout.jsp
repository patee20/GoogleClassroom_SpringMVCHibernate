<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Classroom — Organize Teaching &amp; Learning</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <style>
        :root {
            --brand-blue: #1a73e8;
            --brand-dark: #1557b0;
            --soft-bg: #f8fafe;
        }
        body {
            font-family: 'Segoe UI', Roboto, Arial, sans-serif;
            color: #202124;
            background-color: #ffffff;
        }
        .navbar {
            background-color: #ffffff;
            border-bottom: 1px solid #e0e0e0;
        }
        .brand-logo {
            font-weight: 700;
            font-size: 1.3rem;
            color: #3c4043;
            text-decoration: none;
        }
        .brand-logo i {
            color: var(--brand-blue);
        }
        .hero-section {
            background: linear-gradient(135deg, #f8fafe 0%, #e8f0fe 100%);
            padding: 90px 0 80px;
        }
        .hero-title {
            font-size: 2.8rem;
            font-weight: 700;
            line-height: 1.2;
            color: #1b365d;
        }
        .hero-subtitle {
            font-size: 1.15rem;
            color: #5f6368;
            max-width: 540px;
        }
        .btn-brand {
            background-color: var(--brand-blue);
            color: #fff;
            border: none;
            padding: 12px 28px;
            font-weight: 600;
            border-radius: 8px;
        }
        .btn-brand:hover {
            background-color: var(--brand-dark);
            color: #fff;
        }
        .feature-card {
            border: 1px solid #e8eaed;
            border-radius: 14px;
            padding: 28px;
            height: 100%;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            background: #fff;
        }
        .feature-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 24px rgba(26, 115, 232, 0.10);
        }
        .feature-icon {
            width: 52px;
            height: 52px;
            border-radius: 12px;
            background-color: #e8f0fe;
            color: var(--brand-blue);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            margin-bottom: 18px;
        }
        .preview-card {
            background: #ffffff;
            border-radius: 16px;
            border: 1px solid #dadce0;
            box-shadow: 0 12px 32px rgba(0, 0, 0, 0.08);
            overflow: hidden;
        }
        .preview-banner {
            background: linear-gradient(120deg, #1a73e8, #1967d2);
            color: #fff;
            padding: 22px 24px;
        }
        footer {
            background-color: #f8f9fa;
            border-top: 1px solid #e0e0e0;
            color: #5f6368;
        }
    </style>
</head>
<body>

    <!-- Public Navbar -->
    <jsp:include page="/WEB-INF/views/common/public_header.jsp" />

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container">
            <div class="row align-items-center g-5">
                <div class="col-lg-6">
                    <span class="badge bg-primary-subtle text-primary px-3 py-2 rounded-pill mb-3 fw-semibold">
                        OJT23-GCR Learning Platform
                    </span>
                    <h1 class="hero-title mb-3">
                        Where teaching and learning come together
                    </h1>
                    <p class="hero-subtitle mb-4">
                        Create classes, share announcements and study materials, distribute assignments, and track student submissions and grades — all in one clean workspace.
                    </p>
                    <div class="d-flex flex-wrap gap-3">
                        <c:choose>
                            <c:when test="${not empty sessionScope.loginUser}">
                                <a href="${pageContext.request.contextPath}/course/list" class="btn btn-brand">
                                    Open My Dashboard <i class="bi bi-arrow-right ms-1"></i>
                                </a>
                            </c:when>
                            <c:otherwise>
                                <a href="${pageContext.request.contextPath}/register" class="btn btn-brand">
                                    Create Free Account <i class="bi bi-arrow-right ms-1"></i>
                                </a>
                                <a href="${pageContext.request.contextPath}/login" class="btn btn-outline-secondary px-4 py-2 fw-semibold d-flex align-items-center">
                                    Sign In to Class
                                </a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>

                <!-- Right Side Classroom Preview Card -->
                <div class="col-lg-6">
                    <div class="preview-card">
                        <div class="preview-banner">
                            <div class="d-flex justify-content-between align-items-start">
                                <div>
                                    <h5 class="mb-1 fw-bold">Java Web Development (OJT-23)</h5>
                                    <small class="opacity-75">Spring MVC &amp; Hibernate Class</small>
                                </div>
                                <span class="badge bg-light text-primary">Active</span>
                            </div>
                        </div>
                        <div class="p-4">
                            <div class="d-flex align-items-center gap-3 pb-3 mb-3 border-bottom">
                                <div class="feature-icon mb-0" style="width:40px;height:40px;font-size:1.1rem;">
                                    <i class="bi bi-megaphone"></i>
                                </div>
                                <div>
                                    <div class="fw-semibold">Stream Announcements</div>
                                    <small class="text-muted">Post updates, files, links &amp; YouTube videos instantly</small>
                                </div>
                            </div>
                            <div class="d-flex align-items-center gap-3 pb-3 mb-3 border-bottom">
                                <div class="feature-icon mb-0" style="width:40px;height:40px;font-size:1.1rem;">
                                    <i class="bi bi-journal-check"></i>
                                </div>
                                <div>
                                    <div class="fw-semibold">Assignments &amp; Due Dates</div>
                                    <small class="text-muted">Turn in work, review submissions &amp; return marks</small>
                                </div>
                            </div>
                            <div class="d-flex align-items-center gap-3">
                                <div class="feature-icon mb-0" style="width:40px;height:40px;font-size:1.1rem;">
                                    <i class="bi bi-people"></i>
                                </div>
                                <div>
                                    <div class="fw-semibold">Easy Class Code Join</div>
                                    <small class="text-muted">Invite co-teachers and let students join in seconds</small>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section id="features" class="py-5 my-4">
        <div class="container">
            <div class="text-center mb-5">
                <h2 class="fw-bold" style="color:#1b365d;">Everything you need for your classroom</h2>
                <p class="text-muted">Built for teachers, co-teachers, and students to stay organized.</p>
            </div>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon"><i class="bi bi-chat-left-text"></i></div>
                        <h5 class="fw-bold mb-2">Interactive Stream</h5>
                        <p class="text-muted mb-0">Share class announcements with attachments, links, and discussions so everyone stays up to date.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon"><i class="bi bi-folder2-open"></i></div>
                        <h5 class="fw-bold mb-2">Organized Classwork</h5>
                        <p class="text-muted mb-0">Group materials and assignments by topics, set due dates, and filter work effortlessly.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon"><i class="bi bi-award"></i></div>
                        <h5 class="fw-bold mb-2">Grading &amp; Calendar</h5>
                        <p class="text-muted mb-0">Track To-do, To-review, Marks tables, and upcoming deadlines on one clear calendar.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- How It Works -->
    <section id="how-it-works" class="py-5 bg-light">
        <div class="container">
            <div class="text-center mb-5">
                <h2 class="fw-bold" style="color:#1b365d;">Get started in 3 simple steps</h2>
            </div>
            <div class="row g-4 text-center">
                <div class="col-md-4">
                    <div class="p-3">
                        <div class="fw-bold fs-2 text-primary mb-2">01</div>
                        <h6 class="fw-bold">Create an Account</h6>
                        <p class="text-muted small mb-0">Sign up with your name and email in under a minute.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="p-3">
                        <div class="fw-bold fs-2 text-primary mb-2">02</div>
                        <h6 class="fw-bold">Create or Join a Class</h6>
                        <p class="text-muted small mb-0">Start a new course as a teacher or join using a class code.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="p-3">
                        <div class="fw-bold fs-2 text-primary mb-2">03</div>
                        <h6 class="fw-bold">Collaborate &amp; Track Progress</h6>
                        <p class="text-muted small mb-0">Upload materials, submit assignments, and view marks anytime.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <jsp:include page="/WEB-INF/views/common/public_footer.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>