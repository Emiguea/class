<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    pageContext.setAttribute("pageTitle", "课程详情");
    pageContext.setAttribute("activeNav", "course");
%>
<jsp:include page="/WEB-INF/jsp/header.jsp" />

<div class="row mb-4">
    <div class="col-md-12">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/dashboard">仪表盘</a></li>
                <li class="breadcrumb-item active"><c:out value="${course.name}" escapeXml="true" /></li>
            </ol>
        </nav>
    </div>
</div>

<div class="row mb-4">
    <div class="col-md-12">
        <div class="card bg-primary text-white">
            <div class="card-body">
                <h3 class="card-title"><c:out value="${course.name}" escapeXml="true" /></h3>
                <p class="card-text mb-2">
                    <i class="bi bi-person me-2"></i>授课教师：<c:out value="${course.teacherName}" escapeXml="true" />
                </p>
                <p class="card-text mb-0">
                    <c:if test="${not empty course.description}">
                        <c:out value="${course.description}" escapeXml="true" />
                    </c:if>
                    <c:if test="${empty course.description}">
                        暂无课程描述
                    </c:if>
                </p>
            </div>
        </div>
    </div>
</div>

<div class="row">
    <!-- 课程资源 -->
    <div class="col-md-12 mb-4">
        <div class="card">
            <div class="card-header bg-white d-flex justify-content-between align-items-center">
                <h5 class="mb-0">
                    <i class="bi bi-file-earmark-text me-2"></i>课程资源
                </h5>
                <c:if test="${user.isTeacher()}">
                    <a href="${pageContext.request.contextPath}/resource?action=upload&courseId=${course.id}" 
                       class="btn btn-sm btn-primary">
                        <i class="bi bi-plus-circle me-1"></i>上传资源
                    </a>
                </c:if>
            </div>
            <div class="card-body">
                <jsp:include page="resource_list.jsp" />
            </div>
        </div>
    </div>
    
    <!-- 课程讨论 -->
    <div class="col-md-12">
        <div class="card">
            <div class="card-header bg-white d-flex justify-content-between align-items-center">
                <h5 class="mb-0">
                    <i class="bi bi-chat-square-text me-2"></i>课程讨论
                </h5>
                <c:if test="${!user.isMuted}">
                    <a href="${pageContext.request.contextPath}/post?action=create" 
                       class="btn btn-sm btn-primary">
                        <i class="bi bi-plus-circle me-1"></i>发起讨论
                    </a>
                </c:if>
                <c:if test="${user.isMuted}">
                    <span class="badge bg-danger">您已被禁言</span>
                </c:if>
            </div>
            <div class="card-body">
                <a href="${pageContext.request.contextPath}/post?courseId=${course.id}" 
                   class="btn btn-outline-primary w-100">
                    查看所有讨论帖
                </a>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
