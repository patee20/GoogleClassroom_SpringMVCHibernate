<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<style>
    /* Modern SaaS Sidebar Override (Applies to all pages automatically) */
    #gcSidebar.gc-sidebar {
        background-color: #ffffff;
        border-right: 1px solid #e5e7eb;
        padding: 14px 12px 24px 12px;
        scrollbar-width: thin;
        scrollbar-color: #d1d5db transparent;
    }
    #gcSidebar.gc-sidebar.collapsed {
        width: 0;
        padding: 0;
        border-right: none;
        overflow: hidden;
    }
    #gcSidebar .gc-nav-item {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 9px 14px;
        margin-bottom: 3px;
        border-radius: 10px;
        color: #4b5563;
        text-decoration: none;
        font-size: 0.875rem;
        font-weight: 500;
        position: relative;
        transition: background-color 0.15s ease, color 0.15s ease;
        border: none;
        background: transparent;
        width: 100%;
        text-align: left;
    }
    #gcSidebar .gc-nav-item:hover {
        background-color: #f3f4f6;
        color: #111827;
    }
    #gcSidebar .gc-nav-item.active {
        background-color: #eff6ff;
        color: #1d4ed8;
        font-weight: 600;
    }
    #gcSidebar .gc-nav-item.active::before {
        content: "";
        position: absolute;
        left: 0;
        top: 8px;
        bottom: 8px;
        width: 3.5px;
        border-radius: 0 4px 4px 0;
        background-color: #2563eb;
    }
    #gcSidebar .gc-nav-item i {
        font-size: 1.05rem;
        width: 20px;
        text-align: center;
        color: #6b7280;
        transition: color 0.15s ease;
    }
    #gcSidebar .gc-nav-item:hover i {
        color: #374151;
    }
    #gcSidebar .gc-nav-item.active i {
        color: #2563eb;
    }
    #gcSidebar .gc-section-toggle {
        font-size: 0.78rem;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.04em;
        color: #6b7280;
        padding: 8px 12px;
        margin-top: 2px;
    }
    #gcSidebar .gc-section-toggle:hover {
        background-color: #f9fafb;
        color: #374151;
    }
    #gcSidebar .gc-nav-item[aria-expanded="false"] .gc-chevron {
        transform: rotate(180deg);
    }
    #gcSidebar .gc-chevron {
        transition: transform 0.2s ease;
        font-size: 0.8rem;
    }
    #gcSidebar .gc-sidebar-divider {
        border-top: 1px solid #f1f5f9;
        margin: 10px 6px;
    }
    #gcSidebar .gc-nav-course {
        padding: 7px 12px;
    }
    #gcSidebar .gc-nav-course-text {
        display: flex;
        flex-direction: column;
        min-width: 0;
        line-height: 1.25;
    }
    #gcSidebar .gc-nav-course-name {
        font-size: 0.855rem;
        font-weight: 500;
        color: #1f2937;
    }
    #gcSidebar .gc-nav-item.active .gc-nav-course-name {
        color: #1d4ed8;
        font-weight: 600;
    }
    #gcSidebar .gc-nav-course-section {
        font-size: 0.73rem;
        font-weight: 400;
        color: #6b7280;
    }
    #gcSidebar .gc-mini-avatar {
        width: 30px;
        height: 30px;
        border-radius: 8px;
        font-size: 0.8rem;
        font-weight: 600;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        flex-shrink: 0;
        text-transform: uppercase;
    }
    #gcSidebar .gc-avatar-teaching {
        background-color: #ede9fe;
        color: #6d28d9;
    }
    #gcSidebar .gc-avatar-enrolled {
        background-color: #dcfce7;
        color: #15803d;
    }
</style>

<aside class="gc-sidebar" id="gcSidebar">
    <a href="${pageContext.request.contextPath}/course/list"
       class="gc-nav-item ${param.activePage == 'home' ? 'active' : ''}">
        <i class="bi bi-house-door-fill"></i>
        <span>Home</span>
    </a>

    <a href="${pageContext.request.contextPath}/calendar"
       class="gc-nav-item ${param.activePage == 'calendar' ? 'active' : ''}">
        <i class="bi bi-calendar3"></i>
        <span>Calendar</span>
    </a>

    <!-- Teaching Collapsible Section -->
    <c:if test="${not empty teachingCourses}">
        <div class="gc-sidebar-divider"></div>

        <button class="gc-nav-item gc-section-toggle justify-content-between" type="button"
                data-bs-toggle="collapse" data-bs-target="#teachingMenu" aria-expanded="true">
            <span class="d-flex align-items-center gap-2">
                <i class="bi bi-people"></i>
                <span>Teaching</span>
            </span>
            <i class="bi bi-chevron-up gc-chevron"></i>
        </button>

        <div class="collapse show" id="teachingMenu">
            <a href="${pageContext.request.contextPath}/to-review"
               class="gc-nav-item ${param.activePage == 'toreview' ? 'active' : ''}">
                <i class="bi bi-card-checklist"></i>
                <span>To review</span>
            </a>

            <c:forEach var="tc" items="${teachingCourses}">
                <form action="${pageContext.request.contextPath}/course/detail" method="post" class="m-0">
                    <input type="hidden" name="courseId" value="${tc.id}">
                    <button type="submit"
                            class="gc-nav-item gc-nav-course ${param.activeCourseId == tc.id ? 'active' : ''}">
                        <span class="gc-mini-avatar gc-avatar-teaching">
                            ${fn:substring(tc.name, 0, 1)}
                        </span>
                        <span class="gc-nav-course-text">
                            <span class="gc-nav-course-name text-truncate">${tc.name}</span>
                            <c:if test="${not empty tc.section}">
                                <span class="gc-nav-course-section text-truncate">${tc.section}</span>
                            </c:if>
                        </span>
                    </button>
                </form>
            </c:forEach>
        </div>
    </c:if>

    <!-- Enrolled Collapsible Section -->
    <c:if test="${not empty enrolledCourses}">
        <div class="gc-sidebar-divider"></div>

        <button class="gc-nav-item gc-section-toggle justify-content-between" type="button"
                data-bs-toggle="collapse" data-bs-target="#enrolledMenu" aria-expanded="true">
            <span class="d-flex align-items-center gap-2">
                <i class="bi bi-mortarboard"></i>
                <span>Enrolled</span>
            </span>
            <i class="bi bi-chevron-up gc-chevron"></i>
        </button>

        <div class="collapse show" id="enrolledMenu">
            <a href="${pageContext.request.contextPath}/todo"
               class="gc-nav-item ${param.activePage == 'todo' ? 'active' : ''}">
                <i class="bi bi-list-check"></i>
                <span>To-do</span>
            </a>

            <c:forEach var="ec" items="${enrolledCourses}">
                <form action="${pageContext.request.contextPath}/course/detail" method="post" class="m-0">
                    <input type="hidden" name="courseId" value="${ec.id}">
                    <button type="submit"
                            class="gc-nav-item gc-nav-course ${param.activeCourseId == ec.id ? 'active' : ''}">
                        <span class="gc-mini-avatar gc-avatar-enrolled">
                            ${fn:substring(ec.name, 0, 1)}
                        </span>
                        <span class="gc-nav-course-text">
                            <span class="gc-nav-course-name text-truncate">${ec.name}</span>
                            <c:if test="${not empty ec.section}">
                                <span class="gc-nav-course-section text-truncate">${ec.section}</span>
                            </c:if>
                        </span>
                    </button>
                </form>
            </c:forEach>
        </div>
    </c:if>

    <div class="gc-sidebar-divider"></div>

    <a href="${pageContext.request.contextPath}/course/archived"
       class="gc-nav-item ${param.activePage == 'archived' ? 'active' : ''}">
        <i class="bi bi-archive"></i>
        <span>Archived classes</span>
    </a>

    <a href="${pageContext.request.contextPath}/settings"
       class="gc-nav-item ${param.activePage == 'settings' ? 'active' : ''}">
        <i class="bi bi-gear"></i>
        <span>Settings</span>
    </a>
</aside>

<script>
    // Central sidebar toggle handler for all pages
    document.addEventListener('DOMContentLoaded', function () {
        var toggleBtn = document.getElementById('sidebarToggleBtn');
        var sidebar = document.getElementById('gcSidebar');
        var main = document.getElementById('gcMain');

        if (toggleBtn && sidebar && main) {
            toggleBtn.addEventListener('click', function () {
                sidebar.classList.toggle('collapsed');
                main.classList.toggle('expanded');
            });
        }
    });
</script>