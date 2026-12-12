<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<style>
    /* Enable position: sticky for course tabs bar */
    body {
        overflow-x: clip !important;
    }
    .gc-detail-shell {
        overflow: visible !important;
    }
    .gc-tabs-bar {
        position: sticky;
        top: 64px;
        z-index: 1020;
        background-color: #ffffff;
        border-radius: 20px 20px 0 0;
    }
</style>

<div class="gc-tabs-bar">
    <ul class="nav nav-tabs border-0">
        <li class="nav-item">
            <a class="nav-link ${param.activeTab == 'stream' ? 'active' : ''}"
               href="${pageContext.request.contextPath}/course/stream">
                Stream
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link ${param.activeTab == 'classwork' ? 'active' : ''}"
               href="${pageContext.request.contextPath}/course/classwork">
                Classwork
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link ${param.activeTab == 'people' ? 'active' : ''}"
               href="${pageContext.request.contextPath}/course/people">
                People
            </a>
        </li>
        <c:if test="${isTeacher}">
            <li class="nav-item">
                <a class="nav-link ${param.activeTab == 'marks' ? 'active' : ''}"
                   href="${pageContext.request.contextPath}/course/marks">
                    Marks
                </a>
            </li>
        </c:if>
    </ul>
</div>