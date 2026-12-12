<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>404 - Page Not Found | Classroom</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            font-family: 'Roboto', -apple-system, BlinkMacSystemFont, sans-serif;
            background: radial-gradient(circle at top left, #e8f0fe 0%, #f0f4f9 55%, #e3edf9 100%);
            color: #1f1f1f;
            margin: 0;
        }
        .error-wrapper {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 48px 16px;
        }
        .error-card {
            max-width: 540px;
            width: 100%;
            background: #ffffff;
            border-radius: 24px;
            padding: 44px 36px;
            text-align: center;
            box-shadow: 0 14px 40px rgba(11, 87, 208, 0.10);
            border: 1px solid rgba(218, 220, 224, 0.7);
        }
        .error-icon-box {
            width: 76px;
            height: 76px;
            border-radius: 20px;
            background: #e8f0fe;
            color: #1a73e8;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 2.2rem;
            margin-bottom: 18px;
        }
        .error-code {
            font-size: 4rem;
            font-weight: 700;
            line-height: 1;
            background: linear-gradient(135deg, #1a73e8 0%, #0b57d0 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 10px;
        }
        .btn-gc-primary {
            background-color: #0b57d0;
            color: #ffffff;
            border: none;
            padding: 10px 24px;
            border-radius: 24px;
            font-weight: 500;
            font-size: 0.92rem;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
        .btn-gc-primary:hover {
            background-color: #0842a0;
            color: #ffffff;
        }
        .btn-gc-outline {
            background-color: #ffffff;
            color: #3c4043;
            border: 1.5px solid #dadce0;
            padding: 10px 22px;
            border-radius: 24px;
            font-weight: 500;
            font-size: 0.92rem;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
        .btn-gc-outline:hover {
            background-color: #f1f3f4;
            color: #1f1f1f;
        }
    </style>
</head>
<body class="d-flex flex-column min-vh-100">

    <jsp:include page="/WEB-INF/views/common/public_header.jsp" />

    <main class="error-wrapper">
        <div class="error-card">
            <div class="error-icon-box">
                <i class="bi bi-compass"></i>
            </div>
            <div class="error-code">404</div>
            <h4 class="fw-semibold mb-2">Page Not Found</h4>
            <p class="text-muted small mb-4">
                The page you are looking for might have been moved, deleted, or the URL may be incorrect.
            </p>

            <div class="d-flex flex-wrap justify-content-center gap-2">
                <button type="button" onclick="history.back()" class="btn-gc-outline">
                    <i class="bi bi-arrow-left"></i> Go Back
                </button>
                <c:choose>
                    <c:when test="${not empty sessionScope.loginUser}">
                        <a href="${pageContext.request.contextPath}/course/list" class="btn-gc-primary">
                            <i class="bi bi-grid-fill"></i> Go to Classes
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/" class="btn-gc-primary">
                            <i class="bi bi-house-door-fill"></i> Back to Home
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </main>

    <jsp:include page="/WEB-INF/views/common/public_footer.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>