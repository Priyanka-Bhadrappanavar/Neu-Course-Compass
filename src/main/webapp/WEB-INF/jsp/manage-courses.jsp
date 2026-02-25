<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="currentPage" value="manage-courses" scope="request"/>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Courses</title>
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
            width: 1100px;
            margin: 30px auto;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        .add-btn {
            display: inline-block;
            padding: 10px 30px;
            background-color: #28a745;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            margin-bottom: 20px;
            font-weight: bold;
            float: right;
        }
        .add-btn:hover {
            background-color: #218838;
        }
        .success-message {
            background-color: #d4edda;
            color: #155724;
            padding: 15px;
            border-radius: 8px;
            text-align: center;
            margin-bottom: 20px;
            clear: both;
        }
        .error-message {
            background-color: #f8d7da;
            color: #721c24;
            padding: 15px;
            border-radius: 8px;
            text-align: center;
            margin-bottom: 20px;
            clear: both;
        }
        .category-header {
            background-color: #007bff;
            color: white;
            padding: 10px 15px;
            border-radius: 6px;
            margin: 25px 0 15px 0;
            font-size: 18px;
            font-weight: bold;
            clear: both;
        }
        table {
            width: 100%;
            background-color: white;
            border-collapse: collapse;
            margin-bottom: 30px;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        th {
            background-color: #007bff;
            color: white;
            padding: 12px;
            text-align: left;
            font-weight: bold;
        }
        td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
        }
        tr:last-child td {
            border-bottom: none;
        }
        tbody tr:hover {
            background-color: #f8f9fa;
        }
        .btn-edit {
            padding: 6px 15px;
            background-color: #ffc107;
            color: #333;
            text-decoration: none;
            border-radius: 4px;
            font-size: 13px;
            margin-right: 5px;
            font-weight: bold;
        }
        .btn-edit:hover {
            background-color: #e0a800;
        }
        .btn-delete {
            padding: 6px 15px;
            background-color: #dc3545;
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 13px;
            cursor: pointer;
            font-weight: bold;
        }
        .btn-delete:hover {
            background-color: #c82333;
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
            <a href="${pageContext.request.contextPath}/admin/pending-reviews.htm" class="nav-link">⏳ Pending Reviews</a>
            <span class="nav-link nav-active">📚 Manage Courses</span>
            <a href="${pageContext.request.contextPath}/logout.htm" class="nav-link nav-link-logout">Logout</a>
        </div>
    </div>
	
	<div style="width: 1100px; margin: 30px auto 0 auto;">
	    <div style="display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; margin-bottom: 30px; max-width: 800px; margin-left: auto; margin-right: auto;">
	        <div style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); padding: 25px; border-radius: 8px; text-align: center; color: white; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
	            <div style="font-size: 36px; font-weight: bold;">${totalCourses}</div>
	            <div style="font-size: 14px; opacity: 0.9;">Total Courses</div>
	        </div>
	        
	        <div style="background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%); padding: 25px; border-radius: 8px; text-align: center; color: white; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
	            <div style="font-size: 36px; font-weight: bold;">${totalReviews}</div>
	            <div style="font-size: 14px; opacity: 0.9;">Total Reviews</div>
	        </div>
	        
	        <div style="background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%); padding: 25px; border-radius: 8px; text-align: center; color: white; box-shadow: 0 4px 6px rgba(0,0,0,0.1);">
	            <div style="font-size: 36px; font-weight: bold;">${approvedReviews}</div>
	            <div style="font-size: 14px; opacity: 0.9;">Approved</div>
	        </div>
	    </div>
	</div>

    <div class="container">
        <a href="${pageContext.request.contextPath}/admin/add-course.htm" class="add-btn"> Add New Course</a>
        
        <c:if test="${not empty message}">
            <div class="success-message"> ${message}</div>
        </c:if>
        
        <c:if test="${not empty error}">
            <div class="error-message"> ${error}</div>
        </c:if>

        <h2>Manage Courses (${courses.size()})</h2>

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
                
                <table>
                    <thead>
                        <tr>
                            <th style="width: 12%;">Code</th>
                            <th style="width: 30%;">Name</th>
                            <th style="width: 20%;">Professor</th>
                            <th style="width: 8%;">Credits</th>
                            <th style="width: 15%;">Semester</th>
                            <th style="width: 15%; text-align: center;">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="course" items="${courses}">
                            <c:if test="${course.courseCode.startsWith(dept)}">
                                <tr>
                                    <td><strong>${course.courseCode}</strong></td>
                                    <td>${course.courseName}</td>
                                    <td>${course.professor}</td>
                                    <td>${course.credits}</td>
                                    <td>${course.semester}</td>
                                    <td style="text-align: center;">
                                        <a href="${pageContext.request.contextPath}/admin/edit-course/${course.id}" class="btn-edit">Edit</a>
                                        <form action="${pageContext.request.contextPath}/admin/delete-course/${course.id}" 
                                              method="POST" style="display: inline;"
                                              onsubmit="return confirm('Delete ${course.courseCode}?\n\nThis will also delete all reviews for this course!');">
                                            <button type="submit" class="btn-delete">Delete</button>
                                        </form>
                                    </td>
                                </tr>
                            </c:if>
                        </c:forEach>
                    </tbody>
                </table>
            </c:if>
        </c:forEach>
    </div>
</body>
</html>