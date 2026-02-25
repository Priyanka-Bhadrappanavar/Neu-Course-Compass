<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="currentPage" value="my-reviews" scope="request"/>
<!DOCTYPE html>
<html>
<head>
    <title>My Reviews</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f5f5;
        }
        .top-nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 30px;
            background-color: white;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .user-info {
            color: #333;
            font-size: 14px;
        }
        .nav-links {
            display: flex;
            gap: 10px;
        }
        .nav-link {
            padding: 8px 20px;
            background-color: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            font-size: 14px;
        }
        .nav-link:hover {
            background-color: #0056b3;
        }
        .nav-active {
            background-color: #0056b3;
            opacity: 0.7;
            cursor: default;
        }
        .nav-link-logout {
            background-color: #dc3545;
        }
        .container {
            width: 900px;
            margin: 30px auto;
        }
        h2 {
            text-align: center;
            margin-bottom: 30px;
        }
        .success-message {
            background-color: #d4edda;
            color: #155724;
            padding: 15px;
            border-radius: 8px;
            text-align: center;
            margin-bottom: 20px;
        }
        .review-card {
            background-color: white;
            border: 1px solid #ddd;
            padding: 20px;
            margin-bottom: 15px;
            border-radius: 8px;
        }
        .review-header {
            display: flex;
            justify-content: space-between;
            padding-bottom: 15px;
            border-bottom: 2px solid #f0f0f0;
            margin-bottom: 15px;
        }
        .course-name {
            font-size: 18px;
            font-weight: bold;
            color: #007bff;
        }
        .status {
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: bold;
        }
        .status-pending {
            background-color: #fff3cd;
            color: #856404;
        }
        .status-approved {
            background-color: #d4edda;
            color: #155724;
        }
        .status-rejected {
            background-color: #f8d7da;
            color: #721c24;
        }
        .ratings {
            display: flex;
            gap: 20px;
            margin-bottom: 10px;
        }
        .rating-value {
            font-weight: bold;
            color: #007bff;
        }
        .review-text {
            margin: 15px 0;
            padding: 15px;
            background-color: #f9f9f9;
            border-radius: 4px;
            line-height: 1.6;
        }
        .no-reviews {
            text-align: center;
            padding: 60px;
            background-color: white;
            border-radius: 8px;
        }
        .no-reviews a {
            display: inline-block;
            margin-top: 20px;
            padding: 12px 30px;
            background-color: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 4px;
        }
    </style>
</head>
<body>
    <div class="top-nav">
        <div class="user-info">
            <strong>Welcome, ${sessionScope.loggedInUser.firstName}!</strong>
        </div>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/" class="nav-link">🏠 Browse Courses</a>
            <span class="nav-link nav-active">📝 My Reviews</span>
            <a href="${pageContext.request.contextPath}/logout.htm" class="nav-link nav-link-logout">Logout</a>
        </div>
    </div>

    <div class="container">
        <c:if test="${not empty message}">
            <div class="success-message">✓ ${message}</div>
        </c:if>

        <h2>My Submitted Reviews</h2>

        <c:if test="${empty reviews}">
            <div class="no-reviews">
                <p>You haven't submitted any reviews yet.</p>
                <a href="${pageContext.request.contextPath}/">Browse Courses to Submit Your First Review</a>
            </div>
        </c:if>

        <c:forEach var="review" items="${reviews}">
            <div class="review-card">
                <div class="review-header">
                    <div class="course-name">
                        ${review.course.courseCode} - ${review.course.courseName}
                    </div>
                    <div class="status status-${review.status.toLowerCase()}">
                        ${review.status}
                    </div>
                </div>

                <div class="ratings">
                    <div><strong>Overall:</strong> <span class="rating-value">${review.rating}/5</span></div>
                    <div><strong>Difficulty:</strong> <span class="rating-value">${review.difficulty}/5</span></div>
                    <div><strong>Workload:</strong> <span class="rating-value">${review.workload}/5</span></div>
                </div>

                <p><strong>Semester:</strong> ${review.semesterTaken}</p>
                <p><strong>Would Take Again:</strong> 
                    <c:choose>
                        <c:when test="${review.wouldTakeAgain}">Yes </c:when>
                        <c:otherwise>No </c:otherwise>
                    </c:choose>
                </p>

                <div class="review-text">${review.reviewText}</div>

                <p style="color: #888; font-size: 14px; margin-top: 10px;">
                    Submitted: ${review.createdAt}
                </p>
            </div>
        </c:forEach>
    </div>
</body>
</html>