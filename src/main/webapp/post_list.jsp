<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    pageContext.setAttribute("pageTitle", "课程讨论");
    pageContext.setAttribute("activeNav", "post");
%>
<jsp:include page="/WEB-INF/jsp/header.jsp" />

<div class="row mb-4">
    <div class="col-md-12 d-flex justify-content-between align-items-center">
        <div>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/dashboard">仪表盘</a></li>
                    <li class="breadcrumb-item active">
                        <c:if test="${not empty course}">
                            <c:out value="${course.name}" escapeXml="true" /> - 
                        </c:if>
                        讨论区
                    </li>
                </ol>
            </nav>
        </div>
        <c:if test="${!user.isMuted}">
            <a href="${pageContext.request.contextPath}/post?action=create" 
               class="btn btn-primary">
                <i class="bi bi-plus-circle me-2"></i>发起讨论
            </a>
        </c:if>
        <c:if test="${user.isMuted}">
            <span class="badge bg-danger">您已被禁言</span>
        </c:if>
    </div>
</div>

<c:if test="${requestScope.error != null}">
    <div class="alert alert-danger alert-dismissible fade show" role="alert">
        <c:out value="${requestScope.error}" escapeXml="true" />
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>

<div class="card">
    <div class="card-header bg-white">
        <h5 class="mb-0">
            <i class="bi bi-chat-square-text me-2"></i>
            <c:if test="${not empty course}">
                <c:out value="${course.name}" escapeXml="true" /> - 
            </c:if>
            讨论帖列表
        </h5>
    </div>
    <div class="card-body">
        <c:if test="${empty posts}">
            <div class="text-center py-5">
                <i class="bi bi-chat-square-text text-muted" style="font-size: 3rem;"></i>
                <h5 class="mt-3 text-muted">暂无讨论帖</h5>
                <c:if test="${!user.isMuted}">
                    <p class="text-muted">成为第一个发起讨论的人吧！</p>
                    <a href="${pageContext.request.contextPath}/post?action=create" class="btn btn-primary">
                        <i class="bi bi-plus-circle me-2"></i>发起讨论
                    </a>
                </c:if>
                <c:if test="${user.isMuted}">
                    <p class="text-muted">您已被禁言，无法发起新讨论</p>
                </c:if>
            </div>
        </c:if>
        
        <c:if test="${not empty posts}">
            <div class="list-group list-group-flush">
                <c:forEach items="${posts}" var="post">
                    <div class="list-group-item py-3">
                        <div class="d-flex justify-content-between align-items-start">
                            <div class="flex-grow-1">
                                <div class="d-flex align-items-center mb-2">
                                    <h5 class="mb-0 me-2">
                                        <a href="${pageContext.request.contextPath}/post?action=view&id=${post.id}" 
                                           class="text-decoration-none">
                                            <c:out value="${post.title}" escapeXml="true" />
                                        </a>
                                    </h5>
                                    <c:if test="${post.isBlocked}">
                                        <span class="badge bg-danger">已屏蔽</span>
                                    </c:if>
                                </div>
                                <div class="text-muted small mb-2">
                                    <i class="bi bi-person me-1"></i>
                                    <c:out value="${post.authorName}" escapeXml="true" />
                                    <c:if test="${not empty post.courseName}">
                                        &nbsp;&middot;&nbsp;
                                        <i class="bi bi-book me-1"></i>
                                        <c:out value="${post.courseName}" escapeXml="true" />
                                    </c:if>
                                    &nbsp;&middot;&nbsp;
                                    <i class="bi bi-clock me-1"></i>
                                    <c:if test="${not empty post.createdAt}">
                                        <fmt:formatDate value="${post.createdAt}" pattern="yyyy-MM-dd HH:mm" />
                                    </c:if>
                                </div>
                                <p class="mb-2 text-truncate" style="max-height: 3em;">
                                    <c:if test="${post.isBlocked}">
                                        <span class="text-muted">该帖子已被屏蔽</span>
                                    </c:if>
                                    <c:if test="${!post.isBlocked}">
                                        <c:out value="${post.content}" escapeXml="true" />
                                    </c:if>
                                </p>
                                <div class="d-flex align-items-center">
                                    <span class="badge bg-secondary me-2">
                                        <i class="bi bi-reply me-1"></i>${post.replyCount != null ? post.replyCount : 0} 回复
                                    </span>
                                </div>
                            </div>
                            <div class="ms-3">
                                <c:if test="${user.isTeacher()}">
                                    <c:if test="${!post.isBlocked}">
                                        <form action="${pageContext.request.contextPath}/post" method="post" class="d-inline">
                                            <input type="hidden" name="action" value="block">
                                            <input type="hidden" name="id" value="${post.id}">
                                            <button type="submit" class="btn btn-sm btn-outline-danger"
                                                    onclick="return confirm('确定要屏蔽这个帖子吗？');">
                                                <i class="bi bi-slash-circle me-1"></i>屏蔽
                                            </button>
                                        </form>
                                    </c:if>
                                    <c:if test="${post.isBlocked}">
                                        <form action="${pageContext.request.contextPath}/post" method="post" class="d-inline">
                                            <input type="hidden" name="action" value="unblock">
                                            <input type="hidden" name="id" value="${post.id}">
                                            <button type="submit" class="btn btn-sm btn-outline-success"
                                                    onclick="return confirm('确定要取消屏蔽这个帖子吗？');">
                                                <i class="bi bi-check-circle me-1"></i>取消屏蔽
                                            </button>
                                        </form>
                                    </c:if>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:if>
    </div>
</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
