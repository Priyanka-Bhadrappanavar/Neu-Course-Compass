<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            padding-top: 50px;
            background-color: #f5f5f5;
        }
        .form-container {
            width: 500px;
            margin: 0 auto;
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
        .form-input, .form-select {
            width: 100%;
            padding: 10px;
            font-size: 14px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }
        .error {
            color: red;
            font-size: 13px;
            margin-top: 5px;
        }
        .btn {
            width: 100%;
            padding: 12px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
        }
        .btn:hover {
            background-color: #0056b3;
        }
        .btn-secondary {
            background-color: #6c757d;
            display: block;
            text-align: center;
            text-decoration: none;
            margin-top: 10px;
        }
        .hint {
            font-size: 12px;
            color: #888;
        }
    </style>
</head>
<body>
<div class="form-container">
    <h2>Create Account</h2>
    <form:form method="POST" action="register.htm" modelAttribute="user">
        <form:errors path="*" cssClass="error"/>
        
        <div class="form-group">
            <label class="form-label">First Name</label>
            <form:input path="firstName" class="form-input"/>
            <div class="hint">Must start with capital (e.g., John)</div>
            <form:errors path="firstName" cssClass="error"/>
        </div>

        <div class="form-group">
            <label class="form-label">Last Name</label>
            <form:input path="lastName" class="form-input"/>
            <div class="hint">Must start with capital (e.g., Doe)</div>
            <form:errors path="lastName" cssClass="error"/>
        </div>

        <div class="form-group">
            <label class="form-label">Email</label>
            <form:input path="email" class="form-input"/>
            <div class="hint">Format: doe.j@northeastern.edu</div>
            <form:errors path="email" cssClass="error"/>
        </div>

        <div class="form-group">
            <label class="form-label">Password</label>
            <form:password path="password" class="form-input"/>
            <div class="hint">Minimum 6 characters</div>
            <form:errors path="password" cssClass="error"/>
        </div>

        <div class="form-group">
            <label class="form-label">Confirm Password</label>
            <form:password path="confirmPassword" class="form-input"/>
            <form:errors path="confirmPassword" cssClass="error"/>
        </div>

        <div class="form-group">
            <label class="form-label">Role</label>
            <form:select path="role" class="form-select">
                <form:option value="" label="-- Select Role --"/>
                <form:option value="STUDENT"/>
                <form:option value="ADMIN"/>
            </form:select>
            <form:errors path="role" cssClass="error"/>
        </div>

        <button type="submit" class="btn">Register</button>
        <a href="/" class="btn btn-secondary">Back to Home</a>
    </form:form>
</div>
</body>
</html>