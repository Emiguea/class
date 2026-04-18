<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    pageContext.setAttribute("pageTitle", "教师仪表盘");
    pageContext.setAttribute("activeNav", "dashboard");
%>
<jsp:include page="/WEB-INF/jsp/header.jsp" />

<div class="row mb-4">
    <div class="col-md-12 d-flex justify-content-between align-items-center">
        <h2 class="mb-0">教师仪表盘</h2>
        <a href="${pageContext.request.contextPath}/course?action=create" class="btn btn-primary">
            <i class="bi bi-plus-circle me-2"></i>创建新课程
        </a>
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
                        <small class="text-muted">教授课程</small>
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
                        <i class="bi bi-people text-success" style="font-size: 1.5rem;"></i>
                    </div>
                    <div>
                        <h5 class="card-title mb-0">
                            <c:set var="totalStudents" value="0" />
                            <c:forEach items="${courses}" var="course">
                                <c:set var="totalStudents" value="${totalStudents + (course.studentCount != null ? course.studentCount : 0)}" />
                            </c:forEach>
                            ${totalStudents}
                        </h5>
                        <small class="text-muted">学生总数</small>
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
                        <i class="bi bi-file-earmark-text text-warning" style="font-size: 1.5rem;"></i>
                    </div>
                    <div>
                        <h5 class="card-title mb-0">-</h5>
                        <small class="text-muted">课程资源</small>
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
</div>

<div class="card">
    <div class="card-header bg-white d-flex justify-content-between align-items-center">
        <h5 class="mb-0">我的课程</h5>
    </div>
    <div class="card-body">
        <c:if test="${empty courses}">
            <div class="text-center py-5">
                <i class="bi bi-book text-muted" style="font-size: 3rem;"></i>
                <h5 class="mt-3 text-muted">还没有创建课程</h5>
                <p class="text-muted">点击上方按钮创建您的第一门课程</p>
                <a href="${pageContext.request.contextPath}/course?action=create" class="btn btn-primary">
                    <i class="bi bi-plus-circle me-2"></i>创建课程
                </a>
            </div>
        </c:if>
        
        <c:if test="${not empty courses}">
            <div class="row">
                <c:forEach items="${courses}" var="course">
                    <div class="col-md-6 col-lg-4 mb-4">
                        <div class="card h-100">
                            <div class="card-body">
                                <h5 class="card-title"><c:out value="${course.name}" escapeXml="true" /></h5>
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
                                    <span>${course.studentCount != null ? course.studentCount : 0} 名学生</span>
                                </div>
                                <div class="d-flex gap-2">
                                    <a href="${pageContext.request.contextPath}/course?action=view&id=${course.id}" 
                                       class="btn btn-outline-primary btn-sm flex-grow-1">
                                        <i class="bi bi-eye me-1"></i>查看详情
                                    </a>
                                    <a href="${pageContext.request.contextPath}/resource?action=upload&courseId=${course.id}" 
                                       class="btn btn-outline-secondary btn-sm flex-grow-1">
                                        <i class="bi bi-upload me-1"></i>上传资源
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:if>
    </div>
</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
