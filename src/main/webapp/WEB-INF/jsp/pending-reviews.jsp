<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="currentPage" value="pending-reviews" scope="request"/>
<!DOCTYPE html>
<html>
<head>
    <title>Pending Reviews</title>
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
            width: 1000px;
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
            padding: 25px;
            margin-bottom: 20px;
            border-radius: 8px;
        }
        .review-header {
            border-bottom: 2px solid #f0f0f0;
            padding-bottom: 15px;
            margin-bottom: 15px;
        }
        .course-name {
            font-size: 20px;
            font-weight: bold;
            color: #007bff;
            margin-bottom: 5px;
        }
        .student-name {
            color: #666;
            font-size: 14px;
        }
        .ratings {
            display: flex;
            gap: 20px;
            margin-bottom: 15px;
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
        .action-buttons {
            display: flex;
            gap: 10px;
            margin-top: 15px;
        }
        .btn {
            padding: 10px 25px;
            border: none;
            border-radius: 4px;
            font-size: 14px;
            cursor: pointer;
        }
        .btn-approve {
            background-color: #28a745;
            color: white;
        }
        .btn-approve:hover {
            background-color: #218838;
        }
        .btn-reject {
            background-color: #dc3545;
            color: white;
        }
        .btn-reject:hover {
            background-color: #c82333;
        }
        .no-reviews {
            text-align: center;
            padding: 60px;
            background-color: white;
            border-radius: 8px;
        }
    </style>
</head>
<body>
    <div class="top-nav">
        <div class="user-info">
            <strong>Welcome, ${sessionScope.loggedInUser.firstName}!</strong>
        </div>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/" class="nav-link">🏠 Home</a>
            <span class="nav-link nav-active">⏳ Pending Reviews</span>
            <a href="${pageContext.request.contextPath}/admin/manage-courses.htm" class="nav-link">📚 Manage Courses</a>
            <a href="${pageContext.request.contextPath}/logout.htm" class="nav-link nav-link-logout">Logout</a>
        </div>
    </div>
	
	<div style="width: 1000px; margin: 30px auto 0 auto;">
	    <div style="display: grid; grid-template-columns: repeat(5, 1fr); gap: 15px; margin-bottom: 30px;">
	        <div style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 20px; border-radius: 8px; text-align: center; color: white; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
	            <div style="font-size: 32px; font-weight: bold;">${totalCourses}</div>
	            <div style="font-size: 13px; opacity: 0.9;">Courses</div>
	        </div>
	        
	        <div style="background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%); padding: 20px; border-radius: 8px; text-align: center; color: white; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
	            <div style="font-size: 32px; font-weight: bold;">${totalReviews}</div>
	            <div style="font-size: 13px; opacity: 0.9;">Total Reviews</div>
	        </div>
	        
	        <div style="background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%); padding: 20px; border-radius: 8px; text-align: center; color: white; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
	            <div style="font-size: 32px; font-weight: bold;">${pendingCount}</div>
	            <div style="font-size: 13px; opacity: 0.9;">Pending</div>
	        </div>
	        
	        <div style="background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%); padding: 20px; border-radius: 8px; text-align: center; color: white; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
	            <div style="font-size: 32px; font-weight: bold;">${approvedCount}</div>
	            <div style="font-size: 13px; opacity: 0.9;">Approved</div>
	        </div>
	        
	        <div style="background: linear-gradient(135deg, #fa709a 0%, #fee140 100%); padding: 20px; border-radius: 8px; text-align: center; color: white; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
	            <div style="font-size: 32px; font-weight: bold;">${rejectedCount}</div>
	            <div style="font-size: 13px; opacity: 0.9;">Rejected</div>
	        </div>
	    </div>
	</div>

    <div class="container">
        <c:if test="${not empty message}">
            <div class="success-message"> ${message}</div>
        </c:if>

        <h2>Pending Reviews (${reviews.size()})</h2>

        <c:if test="${empty reviews}">
            <div class="no-reviews">
                <p>No pending reviews.</p>
            </div>
        </c:if>

        <c:forEach var="review" items="${reviews}">
            <div class="review-card">
                <div class="review-header">
                    <div class="course-name">
                        ${review.course.courseCode} - ${review.course.courseName}
                    </div>
                    <div class="student-name">
                        By: ${review.user.firstName} ${review.user.lastName} (${review.user.email})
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
                <p><strong>Submitted:</strong> ${review.createdAt}</p>

                <div class="review-text">${review.reviewText}</div>

                <div class="action-buttons">
                    <form action="${pageContext.request.contextPath}/admin/approve-review/${review.id}" method="POST" style="display: inline;">
                        <button type="submit" class="btn btn-approve"> Approve</button>
                    </form>
                    <form action="${pageContext.request.contextPath}/admin/reject-review/${review.id}" method="POST" style="display: inline;">
                        <button type="submit" class="btn btn-reject"> Reject</button>
                    </form>
                </div>
            </div>
        </c:forEach>
    </div>
</body>
</html>