<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="currentPage" value="home" scope="request"/>
<!DOCTYPE html>
<html>
<head>
    <title>NEU Course Compass</title>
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
        .nav-link-logout:hover {
            background-color: #c82333;
        }
        .header {
            text-align: center;
            padding: 40px 30px 20px 30px;
        }
        h1 {
            color: #333;
            font-size: 36px;
            margin-bottom: 10px;
        }
        .subtitle {
            font-size: 16px;
            color: #666;
            margin-bottom: 30px;
        }
        .search-container {
            width: 1000px;
            margin: 0 auto 30px auto;
            background-color: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .search-section {
            background-color: #f8f9fa;
            padding: 20px;
            border-radius: 6px;
            margin-bottom: 30px;
        }
        .search-row {
            display: flex;
            gap: 10px;
            align-items: flex-end;
        }
        .search-field {
            flex: 1;
        }
        .search-label {
            display: block;
            font-weight: bold;
            margin-bottom: 5px;
            color: #555;
            font-size: 14px;
        }
        .search-input, .search-select {
            width: 100%;
            padding: 10px;
            font-size: 15px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }
        .btn {
            padding: 10px 25px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 15px;
            cursor: pointer;
            text-decoration: none;
        }
        .btn:hover {
            background-color: #0056b3;
        }
        .btn-clear {
            background-color: #6c757d;
        }
        .results-header {
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #007bff;
        }
        .category-header {
            background-color: #007bff;
            color: white;
            padding: 10px 15px;
            border-radius: 6px;
            margin: 25px 0 15px 0;
            font-size: 18px;
            font-weight: bold;
        }
        .course-card {
            border: 1px solid #ddd;
            padding: 20px;
            margin-bottom: 15px;
            border-radius: 8px;
            background-color: #fafafa;
        }
        .course-card h3 {
            margin: 0 0 10px 0;
            color: #007bff;
        }
        .course-meta {
            display: flex;
            gap: 20px;
            margin: 8px 0;
            font-size: 14px;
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
                    <!-- Browse Courses (current page - grayed out) -->
                    <span class="nav-link nav-active">🏠 Browse Courses</span>
                    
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
                    <a href="login.htm" class="nav-link">Login</a>
                    <a href="register.htm" class="nav-link">Sign Up</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <div class="header">
        <h1>NEU Course Compass</h1>
        <p class="subtitle">Browse courses and read student reviews</p>
    </div>

    <div class="search-container">
        <div class="search-section">
            <form action="/" method="GET">
                <div class="search-row">
                    <div class="search-field">
                        <label class="search-label">Search Courses</label>
                        <input type="text" name="keyword" class="search-input" 
                               placeholder="Course code, name, or professor" 
                               value="${param.keyword}"/>
                    </div>
                    
                    <div class="search-field" style="flex: 0.5;">
                        <label class="search-label">Semester</label>
                        <select name="semester" class="search-select">
                            <option value="All" ${param.semester == 'All' || empty param.semester ? 'selected' : ''}>All</option>
                            <option value="Fall 2024" ${param.semester == 'Fall 2024' ? 'selected' : ''}>Fall 2024</option>
                            <option value="Spring 2025" ${param.semester == 'Spring 2025' ? 'selected' : ''}>Spring 2025</option>
                        </select>
                    </div>
                    
                    <button type="submit" class="btn">Search</button>
                    <a href="/" class="btn btn-clear">Clear</a>
                </div>
            </form>
        </div>
		
	
		<div style="text-align: right; margin-bottom: 15px;">
		    <a href="${pageContext.request.contextPath}/download-courses-pdf" 
		       style="display: inline-block; padding: 10px 25px; background-color: #dc3545; color: white; text-decoration: none; border-radius: 4px; font-size: 14px; font-weight: bold;">
		       📄 Download Full Catalog (PDF)
		    </a>
		</div>
		
        <div class="results-header">
            <c:choose>
                <c:when test="${not empty param.keyword || (not empty param.semester && param.semester != 'All')}">
                    <h3 style="margin: 0 0 5px 0;">Search Results</h3>
                    <p style="color: #666; font-size: 14px;">Found ${courses.size()} course(s)</p>
                </c:when>
                <c:otherwise>
                    <h3 style="margin: 0 0 5px 0;">All Courses</h3>
                    <p style="color: #666; font-size: 14px;">${courses.size()} courses available</p>
                </c:otherwise>
            </c:choose>
        </div>

        <c:set var="departments" value="${['INFO', 'CSYE', 'DAMG', 'TELE']}" />
        
        <c:forEach var="dept" items="${departments}">
            <c:set var="hasCourses" value="false" />
            <c:forEach var="course" items="${courses}">
                <c:if test="${course.courseCode.startsWith(dept)}">
                    <c:set var="hasCourses" value="true" />
                </c:if>
            </c:forEach>
            
            <c:if test="${hasCourses}">
                <div class="category-header">${dept} Courses</div>
                
                <c:forEach var="course" items="${courses}">
                    <c:if test="${course.courseCode.startsWith(dept)}">
                        <div class="course-card">
                            <h3>${course.courseCode} - ${course.courseName}</h3>
											    
							    <!-- RATING DISPLAY - ADD THIS -->
							    <div style="background-color: #f0f8ff; padding: 8px 12px; border-radius: 4px; margin: 10px 0; display: inline-block; border: 1px solid #d0e8ff;">
							        <c:set var="courseRating" value="${ratingMap[course.id]}"/>
							        <c:set var="courseReviewCount" value="${countMap[course.id]}"/>
							        <c:choose>
							            <c:when test="${courseReviewCount > 0}">
							                ⭐ <strong style="color: #007bff; font-size: 16px;">${String.format("%.1f", courseRating)}/5</strong>
							                <span style="color: #666; font-size: 13px;">(${courseReviewCount} reviews)</span>
							            </c:when>
							            <c:otherwise>
							                <span style="color: #999; font-size: 14px;">No reviews yet</span>
							            </c:otherwise>
							        </c:choose>
							    </div>
				
                            <div class="course-meta">
                                <span><strong>Professor:</strong> ${course.professor}</span>
                                <span><strong>Credits:</strong> ${course.credits}</span>
                                <span><strong>Semester:</strong> ${course.semester}</span>
                            </div>
                            <p><strong>Prerequisites:</strong> ${course.prerequisites}</p>
                            <p style="margin-top: 10px;">${course.description}</p>
                            <a href="course/${course.id}" 
                               class="btn" style="display: inline-block; margin-top: 12px; padding: 10px 20px; font-size: 14px;">
                               View Details & Reviews →
                            </a>
                        </div>
                    </c:if>
                </c:forEach>
            </c:if>
        </c:forEach>
    </div>
</body>
</html>