<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="currentPage" value="add-course" scope="request"/>
<!DOCTYPE html>
<html>
<head>
    <title>Add Course</title>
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
        .form-container {
            width: 700px;
            margin: 30px auto;
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            margin-bottom: 30px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-label {
            display: block;
            font-weight: bold;
            margin-bottom: 5px;
        }
        .form-input, .form-select, .form-textarea {
            width: 100%;
            padding: 10px;
            font-size: 14px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }
        .form-textarea {
            resize: vertical;
            min-height: 100px;
            font-family: Arial, sans-serif;
        }
        .hint {
            font-size: 12px;
            color: #888;
            margin-top: 3px;
        }
        .error {
            color: red;
            font-size: 13px;
            margin-top: 5px;
        }
        .btn {
            width: 100%;
            padding: 12px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
        }
        .btn:hover {
            background-color: #218838;
        }
        .btn-secondary {
            background-color: #6c757d;
            display: block;
            text-align: center;
            text-decoration: none;
            margin-top: 10px;
            color: white;
        }
    </style>
</head>
<body>
    <!-- SMART NAVIGATION -->
    <div class="top-nav">
        <div class="user-info">
            <strong>Welcome, ${sessionScope.loggedInUser.firstName}!</strong>
        </div>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/" class="nav-link">🏠 Home</a>
            <a href="${pageContext.request.contextPath}/admin/pending-reviews.htm" class="nav-link">⏳ Pending Reviews</a>
            <a href="${pageContext.request.contextPath}/admin/manage-courses.htm" class="nav-link">📚 Manage Courses</a>
            <a href="${pageContext.request.contextPath}/logout.htm" class="nav-link nav-link-logout">Logout</a>
        </div>
    </div>

    <div class="form-container">
        <h2>Add New Course</h2>

        <form:form method="POST" action="add-course.htm" modelAttribute="course">
            <form:errors path="*" cssClass="error"/>

            <div class="form-group">
                <label class="form-label">Course Code *</label>
                <form:input path="courseCode" class="form-input" placeholder="INFO 6250"/>
                <div class="hint">Format: DEPT #### (e.g., INFO 6250)</div>
                <form:errors path="courseCode" cssClass="error"/>
            </div>

            <div class="form-group">
                <label class="form-label">Course Name *</label>
                <form:input path="courseName" class="form-input" placeholder="Web Development Tools"/>
                <form:errors path="courseName" cssClass="error"/>
            </div>

            <div class="form-group">
                <label class="form-label">Description *</label>
                <form:textarea path="description" class="form-textarea" 
                              placeholder="Course description (min 20 characters)"/>
                <form:errors path="description" cssClass="error"/>
            </div>

            <div class="form-group">
                <label class="form-label">Professor *</label>
                <form:input path="professor" class="form-input" placeholder="Prof. Yusuf Ozbek"/>
                <form:errors path="professor" cssClass="error"/>
            </div>

            <div class="form-group">
                <label class="form-label">Credits *</label>
                <form:select path="credits" class="form-select">
                    <form:option value="" label="-- Select --"/>
                    <form:option value="1"/>
                    <form:option value="2"/>
                    <form:option value="3"/>
                    <form:option value="4"/>
                </form:select>
                <form:errors path="credits" cssClass="error"/>
            </div>

            <div class="form-group">
                <label class="form-label">Semester *</label>
                <form:select path="semester" class="form-select">
                    <form:option value="" label="-- Select --"/>
                    <form:option value="Fall 2024"/>
                    <form:option value="Spring 2025"/>
                    <form:option value="Summer 2025"/>
                    <form:option value="Fall 2025"/>
                </form:select>
                <form:errors path="semester" cssClass="error"/>
            </div>

            <div class="form-group">
                <label class="form-label">Prerequisites *</label>
                <form:input path="prerequisites" class="form-input" placeholder="INFO 5100 or None"/>
                <div class="hint">Enter "None" if no prerequisites</div>
                <form:errors path="prerequisites" cssClass="error"/>
            </div>

            <button type="submit" class="btn">Add Course</button>
            <a href="${pageContext.request.contextPath}/admin/manage-courses.htm" class="btn btn-secondary">Cancel</a>
        </form:form>
    </div>
</body>
</html>