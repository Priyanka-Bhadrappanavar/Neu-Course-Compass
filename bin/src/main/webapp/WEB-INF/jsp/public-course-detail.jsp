<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>${course.courseCode} - Details</title>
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
        .nav-link-logout {
            background-color: #dc3545;
        }
        .nav-link-logout:hover {
            background-color: #c82333;
        }
        .container {
            width: 900px;
            margin: 30px auto;
        }
        .course-info {
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }
        .course-info h2 {
            color: #007bff;
            margin-bottom: 20px;
        }
        .course-info p {
            margin: 10px 0;
            color: #555;
            line-height: 1.6;
        }
        .login-prompt {
            background-color: #fff3cd;
            border: 1px solid #ffc107;
            padding: 20px;
            border-radius: 6px;
            margin-top: 20px;
            text-align: center;
        }
        .login-prompt a {
            color: #007bff;
            font-weight: bold;
            text-decoration: none;
        }
        .login-prompt a:hover {
            text-decoration: underline;
        }
        .btn-submit {
            display: inline-block;
            margin-top: 10px;
            padding: 12px 35px;
            background-color: #28a745;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            font-size: 16px;
            font-weight: bold;
        }
        .btn-submit:hover {
            background-color: #218838;
        }
        .reviews-section {
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .reviews-section h3 {
            color: #333;
            margin-bottom: 20px;
        }
        .review-card {
            border: 1px solid #ddd;
            padding: 20px;
            margin-bottom: 15px;
            border-radius: 8px;
            background-color: #fafafa;
        }
        .review-header {
            display: flex;
            justify-content: space-between;
            padding-bottom: 10px;
            border-bottom: 1px solid #e0e0e0;
            margin-bottom: 10px;
        }
        .review-author {
            font-weight: bold;
            color: #007bff;
            font-size: 16px;
        }
        .ratings {
            display: flex;
            gap: 20px;
            margin: 15px 0;
            padding: 10px;
            background-color: #f0f8ff;
            border-radius: 4px;
        }
        .rating-value {
            font-weight: bold;
            color: #007bff;
            font-size: 16px;
        }
        .review-text {
            margin-top: 15px;
            padding: 15px;
            background-color: #f9f9f9;
            border-radius: 4px;
            line-height: 1.6;
            color: #555;
        }
        .no-reviews {
            text-align: center;
            padding: 40px;
            color: #666;
            background-color: #f9f9f9;
            border-radius: 8px;
        }
    </style>
</head>
<body>
   
    <div class="top-nav">
        <div class="user-info">
            <c:if test="${not empty sessionScope.loggedInUser}">
                <strong>Welcome, ${sessionScope.loggedInUser.firstName}!</strong>
            </c:if>
        </div>
        
        <div class="nav-links">
            <c:choose>
                <c:when test="${not empty sessionScope.loggedInUser}">
                    <a href="${pageContext.request.contextPath}/" class="nav-link">🏠 Browse Courses</a>
                    
                    <c:if test="${sessionScope.loggedInUser.role == 'STUDENT'}">
                        <a href="${pageContext.request.contextPath}/student/my-reviews.htm" class="nav-link">📝 My Reviews</a>
                    </c:if>
                    
                    <c:if test="${sessionScope.loggedInUser.role == 'ADMIN'}">
                        <a href="${pageContext.request.contextPath}/admin/pending-reviews.htm" class="nav-link">⏳ Pending Reviews</a>
                        <a href="${pageContext.request.contextPath}/admin/manage-courses.htm" class="nav-link">📚 Manage Courses</a>
                    </c:if>
                    
                    <a href="${pageContext.request.contextPath}/logout.htm" class="nav-link nav-link-logout">Logout</a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/" class="nav-link">Home</a>
                    <a href="${pageContext.request.contextPath}/login.htm" class="nav-link">Login</a>
                    <a href="${pageContext.request.contextPath}/register.htm" class="nav-link">Sign Up</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
	
	

    <div class="container">
        <div class="course-info">
            <h2>${course.courseCode} - ${course.courseName}</h2>
            <p><strong>Professor:</strong> ${course.professor}</p>
            <p><strong>Credits:</strong> ${course.credits}</p>
            <p><strong>Semester:</strong> ${course.semester}</p>
            <p><strong>Prerequisites:</strong> ${course.prerequisites}</p>
            <p><strong>Description:</strong> ${course.description}</p>
			
			<div style="margin-top: 20px; text-align: center; padding-top: 20px; border-top: 2px solid #f0f0f0;">
			    <a href="${pageContext.request.contextPath}/download-course-pdf/${course.id}" 
			       style="display: inline-block; padding: 12px 30px; background-color: #dc3545; color: white; text-decoration: none; border-radius: 4px; font-size: 15px; font-weight: bold; box-shadow: 0 2px 5px rgba(0,0,0,0.2);">
			       📄 Download Course Details (PDF)
			    </a>
			    <div style="font-size: 12px; color: #666; margin-top: 8px;">
			        Includes course info, statistics, and all ${reviewCount} reviews
			    </div>
			</div>

            <div class="login-prompt">
                <c:choose>
                    <c:when test="${not empty sessionScope.loggedInUser && sessionScope.loggedInUser.role == 'STUDENT'}">
                        <strong>📝 Share your experience!</strong><br/>
                        <a href="${pageContext.request.contextPath}/student/submit-review/${course.id}" class="btn-submit">
                           Submit Your Review
                        </a>
                    </c:when>
                    <c:when test="${not empty sessionScope.loggedInUser && sessionScope.loggedInUser.role == 'ADMIN'}">
                        <strong>👤 Logged in as Admin</strong><br/>
                        <span style="font-size: 14px;">Only students can submit reviews</span>
                    </c:when>
                    <c:otherwise>
                        💡 <strong>Want to share your experience?</strong><br/>
                        <a href="${pageContext.request.contextPath}/login.htm?redirect=/course/${course.id}">Login</a> or 
                        <a href="${pageContext.request.contextPath}/register.htm">Sign Up</a> to submit
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
		
		<c:if test="${reviewCount > 0}">
		    <div style="background-color: white; padding: 25px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); margin-bottom: 30px;">
		        <h3 style="margin-bottom: 20px; color: #333; text-align: center;">Course Statistics from ${reviewCount} Reviews</h3>
		        
		        <div style="display: grid; grid-template-columns: repeat(4, 1fr); gap: 15px;">
		            <div style="text-align: center; padding: 20px; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border-radius: 8px; color: white; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
		                <div style="font-size: 32px; font-weight: bold;">
		                    ${String.format("%.1f", avgRating)}
		                </div>
		                <div style="font-size: 13px; opacity: 0.9; margin-top: 5px;">Average Rating</div>
		            </div>
		            
		            <div style="text-align: center; padding: 20px; background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%); border-radius: 8px; color: white; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
		                <div style="font-size: 32px; font-weight: bold;">
		                    ${String.format("%.1f", avgDifficulty)}
		                </div>
		                <div style="font-size: 13px; opacity: 0.9; margin-top: 5px;">Difficulty</div>
		                <div style="font-size: 11px; opacity: 0.7;">(1=Easy, 5=Hard)</div>
		            </div>
		            
		            <div style="text-align: center; padding: 20px; background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%); border-radius: 8px; color: white; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
		                <div style="font-size: 32px; font-weight: bold;">
		                    ${String.format("%.1f", avgWorkload)}
		                </div>
		                <div style="font-size: 13px; opacity: 0.9; margin-top: 5px;">Workload</div>
		                <div style="font-size: 11px; opacity: 0.7;">(1=Light, 5=Heavy)</div>
		            </div>
		            
		            <div style="text-align: center; padding: 20px; background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%); border-radius: 8px; color: white; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
		                <div style="font-size: 32px; font-weight: bold;">
		                    ${String.format("%.0f", wouldRetakePercent)}%
		                </div>
		                <div style="font-size: 13px; opacity: 0.9; margin-top: 5px;">Would Retake</div>
		            </div>
		        </div>
		    </div>
		</c:if>

        <div class="reviews-section">
            <h3>Student Reviews (${reviews.size()})</h3>

            <c:if test="${empty reviews}">
                <div class="no-reviews">
                    <p><strong>No reviews yet for this course.</strong></p>
                    <p>Be the first to share your experience!</p>
                </div>
            </c:if>

            <c:forEach var="review" items="${reviews}">
                <div class="review-card">
                    <div class="review-header">
                        <span class="review-author">
                            ${review.user.firstName} ${review.user.lastName}
                        </span>
                        <span style="color: #888; font-size: 14px;">
                            ${review.createdAt.toString().substring(0, 10)}
                        </span>
                    </div>

                    <div class="ratings">
                        <div>
                            <strong>Overall:</strong> <span class="rating-value">${review.rating}/5</span>
                        </div>
                        <div>
                            <strong>Difficulty:</strong> <span class="rating-value">${review.difficulty}/5</span>
                        </div>
                        <div>
                            <strong>Workload:</strong> <span class="rating-value">${review.workload}/5</span>
                        </div>
                    </div>

                    <p><strong>Semester Taken:</strong> ${review.semesterTaken}</p>
                    <p><strong>Would Take Again:</strong> 
                        <c:choose>
                            <c:when test="${review.wouldTakeAgain}">
                                <span style="color: #28a745; font-weight: bold;">Yes ✓</span>
                            </c:when>
                            <c:otherwise>
                                <span style="color: #dc3545; font-weight: bold;">No ✗</span>
                            </c:otherwise>
                        </c:choose>
                    </p>

                    <div class="review-text">
                        ${review.reviewText}
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</body>
</html>