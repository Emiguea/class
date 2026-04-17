<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    pageContext.setAttribute("pageTitle", "学生仪表盘");
    pageContext.setAttribute("activeNav", "dashboard");
%>
<jsp:include page="/WEB-INF/jsp/header.jsp" />

<div class="row mb-4">
    <div class="col-md-12">
        <h2 class="mb-0">学生仪表盘</h2>
    </div>
</div>

<div class="row mb-4">
    <div class="col-md-6 col-lg-3 mb-3">
        <div class="card">
            <div class="card-body">
                <div class="d-flex align-items-center">
                    <div class="bg-primary bg-opacity-10 rounded-circle p-3 me-3">
                        <i class="bi bi-book text-primary" style="font-size: 1.5rem;"></i>
                    </div>
                    <div>
                        <h5 class="card-title mb-0">${courses.size()}</h5>
                        <small class="text-muted">已选课程</small>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-6 col-lg-3 mb-3">
        <div class="card">
            <div class="card-body">
                <div class="d-flex align-items-center">
                    <div class="bg-warning bg-opacity-10 rounded-circle p-3 me-3">
                        <i class="bi bi-file-earmark-arrow-down text-warning" style="font-size: 1.5rem;"></i>
                    </div>
                    <div>
                        <h5 class="card-title mb-0">-</h5>
                        <small class="text-muted">可下载资源</small>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-6 col-lg-3 mb-3">
        <div class="card">
            <div class="card-body">
                <div class="d-flex align-items-center">
                    <div class="bg-info bg-opacity-10 rounded-circle p-3 me-3">
                        <i class="bi bi-chat-square-text text-info" style="font-size: 1.5rem;"></i>
                    </div>
                    <div>
                        <h5 class="card-title mb-0">-</h5>
                        <small class="text-muted">讨论帖</small>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-6 col-lg-3 mb-3">
        <div class="card">
            <div class="card-body">
                <div class="d-flex align-items-center">
                    <div class="bg-success bg-opacity-10 rounded-circle p-3 me-3">
                        <i class="bi bi-pencil-square text-success" style="font-size: 1.5rem;"></i>
                    </div>
                    <div>
                        <h5 class="card-title mb-0">-</h5>
                        <small class="text-muted">我的发帖</small>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- 已选课程 -->
<div class="card mb-4">
    <div class="card-header bg-white">
        <h5 class="mb-0">我的课程</h5>
    </div>
    <div class="card-body">
        <c:if test="${empty courses}">
            <div class="text-center py-5">
                <i class="bi bi-book text-muted" style="font-size: 3rem;"></i>
                <h5 class="mt-3 text-muted">还没有选择课程</h5>
                <p class="text-muted">请从下方可选课程中选择您感兴趣的课程</p>
            </div>
        </c:if>
        
        <c:if test="${not empty courses}">
            <div class="row">
                <c:forEach items="${courses}" var="course">
                    <div class="col-md-6 col-lg-4 mb-4">
                        <div class="card h-100">
                            <div class="card-body">
                                <h5 class="card-title"><c:out value="${course.name}" escapeXml="true" /></h5>
                                <p class="card-text text-muted small mb-2">
                                    <i class="bi bi-person me-1"></i>授课教师：<c:out value="${course.teacherName}" escapeXml="true" />
                                </p>
                                <p class="card-text text-muted small">
                                    <c:if test="${not empty course.description}">
                                        <c:out value="${course.description}" escapeXml="true" />
                                    </c:if>
                                    <c:if test="${empty course.description}">
                                        暂无描述
                                    </c:if>
                                </p>
                                <div class="d-flex align-items-center text-muted small mb-3">
                                    <i class="bi bi-people me-1"></i>
                                    <span>${course.studentCount != null ? course.studentCount : 0} 名同学</span>
                                </div>
                                <a href="${pageContext.request.contextPath}/course?action=view&id=${course.id}" 
                                   class="btn btn-outline-primary btn-sm w-100">
                                    <i class="bi bi-eye me-1"></i>进入课程
                                </a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:if>
    </div>
</div>

<!-- 可选课程 -->
<c:if test="${not empty availableCourses}">
<div class="card">
    <div class="card-header bg-white">
        <h5 class="mb-0">可选课程</h5>
    </div>
    <div class="card-body">
        <div class="row">
            <c:forEach items="${availableCourses}" var="course">
                <div class="col-md-6 col-lg-4 mb-4">
                    <div class="card h-100 border-primary border-opacity-25">
                        <div class="card-body">
                            <span class="badge bg-primary mb-2">可选</span>
                            <h5 class="card-title"><c:out value="${course.name}" escapeXml="true" /></h5>
                            <p class="card-text text-muted small mb-2">
                                <i class="bi bi-person me-1"></i>授课教师：<c:out value="${course.teacherName}" escapeXml="true" />
                            </p>
                            <p class="card-text text-muted small">
                                <c:if test="${not empty course.description}">
                                    <c:out value="${course.description}" escapeXml="true" />
                                </c:if>
                                <c:if test="${empty course.description}">
                                    暂无描述
                                </c:if>
                            </p>
                            <a href="${pageContext.request.contextPath}/course?action=enroll&id=${course.id}" 
                               class="btn btn-primary btn-sm w-100 mt-2">
                                <i class="bi bi-plus-circle me-1"></i>选择课程
                            </a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</div>
</c:if>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
