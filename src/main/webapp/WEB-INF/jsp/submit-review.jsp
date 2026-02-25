<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="currentPage" value="submit-review" scope="request"/>
<!DOCTYPE html>
<html>
<head>
    <title>Submit Review</title>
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
            margin-bottom: 10px;
        }
        .course-title {
            text-align: center;
            color: #007bff;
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
            min-height: 150px;
            font-family: Arial, sans-serif;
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
        .radio-group {
            display: flex;
            gap: 20px;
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
            <a href="${pageContext.request.contextPath}/student/my-reviews.htm" class="nav-link">📝 My Reviews</a>
            <a href="${pageContext.request.contextPath}/logout.htm" class="nav-link nav-link-logout">Logout</a>
        </div>
    </div>

    <div class="form-container">
        <h2>Submit Course Review</h2>
        <p class="course-title">${course.courseCode} - ${course.courseName}</p>

        <form:form method="POST" modelAttribute="review">
            <form:errors path="*" cssClass="error"/>

            <div class="form-group">
                <label class="form-label">Overall Rating (1-5)</label>
                <form:select path="rating" class="form-select">
                    <form:option value="" label="-- Select --"/>
                    <form:option value="5" label="5 - Excellent"/>
                    <form:option value="4" label="4 - Good"/>
                    <form:option value="3" label="3 - Average"/>
                    <form:option value="2" label="2 - Below Average"/>
                    <form:option value="1" label="1 - Poor"/>
                </form:select>
                <form:errors path="rating" cssClass="error"/>
            </div>

            <div class="form-group">
                <label class="form-label">Difficulty (1-5)</label>
                <form:select path="difficulty" class="form-select">
                    <form:option value="" label="-- Select --"/>
                    <form:option value="5" label="5 - Very Difficult"/>
                    <form:option value="4" label="4 - Difficult"/>
                    <form:option value="3" label="3 - Moderate"/>
                    <form:option value="2" label="2 - Easy"/>
                    <form:option value="1" label="1 - Very Easy"/>
                </form:select>
                <form:errors path="difficulty" cssClass="error"/>
            </div>

            <div class="form-group">
                <label class="form-label">Workload (1-5)</label>
                <form:select path="workload" class="form-select">
                    <form:option value="" label="-- Select --"/>
                    <form:option value="5" label="5 - Very Heavy"/>
                    <form:option value="4" label="4 - Heavy"/>
                    <form:option value="3" label="3 - Moderate"/>
                    <form:option value="2" label="2 - Light"/>
                    <form:option value="1" label="1 - Very Light"/>
                </form:select>
                <form:errors path="workload" cssClass="error"/>
            </div>

            <div class="form-group">
                <label class="form-label">Semester Taken</label>
                <form:select path="semesterTaken" class="form-select">
                    <form:option value="" label="-- Select --"/>
                    <form:option value="Fall 2024"/>
                    <form:option value="Summer 2024"/>
                    <form:option value="Spring 2024"/>
                    <form:option value="Fall 2023"/>
                </form:select>
                <form:errors path="semesterTaken" cssClass="error"/>
            </div>

            <div class="form-group">
                <label class="form-label">Would you take this course again?</label>
                <div class="radio-group">
                    <label><form:radiobutton path="wouldTakeAgain" value="true"/> Yes</label>
                    <label><form:radiobutton path="wouldTakeAgain" value="false"/> No</label>
                </div>
                <form:errors path="wouldTakeAgain" cssClass="error"/>
            </div>

            <div class="form-group">
                <label class="form-label">Your Review (min 25 characters)</label>
                <form:textarea path="reviewText" class="form-textarea" 
                              placeholder="Share your experience..."/>
                <form:errors path="reviewText" cssClass="error"/>
            </div>

            <button type="submit" class="btn">Submit Review</button>
            <a href="${pageContext.request.contextPath}/course/${course.id}" class="btn btn-secondary">Cancel</a>
        </form:form>
    </div>
</body>
</html>