<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<style>
    .public-navbar {
        background-color: #ffffff;
        border-bottom: 1px solid #e0e0e0;
    }
    .public-brand-logo {
        font-weight: 700;
        font-size: 1.3rem;
        color: #3c4043;
        text-decoration: none;
    }
    .public-brand-logo i {
        color: #1a73e8;
    }
    .btn-public-brand {
        background-color: #1a73e8;
        color: #ffffff;
        border: none;
        font-weight: 600;
        border-radius: 8px;
    }
    .btn-public-brand:hover {
        background-color: #1557b0;
        color: #ffffff;
    }
</style>

<nav class="navbar navbar-expand-lg public-navbar sticky-top py-3">
    <div class="container">
        <a class="public-brand-logo d-flex align-items-center gap-2" href="${pageContext.request.contextPath}/">
            <i class="bi bi-mortarboard-fill fs-3"></i>
            <span>Classroom</span>
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#publicNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="publicNav">
            <ul class="navbar-nav mx-auto mb-2 mb-lg-0 gap-lg-3">
                <li class="nav-item">
                    <a class="nav-link fw-medium" href="${pageContext.request.contextPath}/#features">Features</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link fw-medium" href="${pageContext.request.contextPath}/#how-it-works">How It Works</a>
                </li>
            </ul>

            <div class="d-flex gap-2">
                <c:choose>
                    <c:when test="${not empty sessionScope.loginUser}">
                        <a href="${pageContext.request.contextPath}/course/list" class="btn btn-public-brand py-2 px-4">
                            <i class="bi bi-grid-fill me-1"></i> Go to Classes
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/login" class="btn btn-outline-primary px-4 fw-semibold">
                            Sign In
                        </a>
                        <a href="${pageContext.request.contextPath}/register" class="btn btn-public-brand py-2 px-4">
                            Get Started
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</nav>