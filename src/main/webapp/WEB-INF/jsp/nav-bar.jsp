<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<div class="top-nav">
    <div class="user-info">
        <c:if test="${not empty sessionScope.loggedInUser}">
            <strong>Welcome, ${sessionScope.loggedInUser.firstName}!</strong>
        </c:if>
    </div>
    
    <div class="nav-links">
        <c:choose>
            <c:when test="${not empty sessionScope.loggedInUser}">
              
                <c:if test="${currentPage != 'home'}">
                    <a href="${pageContext.request.contextPath}/" class="nav-link">🏠 Browse Courses</a>
                </c:if>
                <c:if test="${currentPage == 'home'}">
                    <span class="nav-link nav-active">🏠 Browse Courses</span>
                </c:if>
                
                <c:if test="${sessionScope.loggedInUser.role == 'STUDENT'}">
                    <!-- My Reviews - Don't show on my-reviews page -->
                    <c:if test="${currentPage != 'my-reviews'}">
                        <a href="${pageContext.request.contextPath}/student/my-reviews.htm" class="nav-link">📝 My Reviews</a>
                    </c:if>
                    <c:if test="${currentPage == 'my-reviews'}">
                        <span class="nav-link nav-active">📝 My Reviews</span>
                    </c:if>
                </c:if>
                
                <c:if test="${sessionScope.loggedInUser.role == 'ADMIN'}">
                    <!-- Pending Reviews - Don't show on pending-reviews page -->
                    <c:if test="${currentPage != 'pending-reviews'}">
                        <a href="${pageContext.request.contextPath}/admin/pending-reviews.htm" class="nav-link">⏳ Pending Reviews</a>
                    </c:if>
                    <c:if test="${currentPage == 'pending-reviews'}">
                        <span class="nav-link nav-active">⏳ Pending Reviews</span>
                    </c:if>
                    
                    <c:if test="${currentPage != 'manage-courses'}">
                        <a href="${pageContext.request.contextPath}/admin/manage-courses.htm" class="nav-link">📚 Manage Courses</a>
                    </c:if>
                    <c:if test="${currentPage == 'manage-courses'}">
                        <span class="nav-link nav-active">📚 Manage Courses</span>
                    </c:if>
                </c:if>
                
                <a href="${pageContext.request.contextPath}/logout.htm" class="nav-link nav-link-logout">Logout</a>
            </c:when>
            <c:otherwise>
                <a href="${pageContext.request.contextPath}/login.htm" class="nav-link">Login</a>
                <a href="${pageContext.request.contextPath}/register.htm" class="nav-link">Sign Up</a>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<style>
    .top-nav {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 30px;
        background-color: white;
        box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        margin-bottom: 20px;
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
        cursor: default;
        opacity: 0.7;
    }
    .nav-link-logout {
        background-color: #dc3545;
    }
    .nav-link-logout:hover {
        background-color: #c82333;
    }
</style>