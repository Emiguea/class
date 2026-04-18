<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    pageContext.setAttribute("pageTitle", "帖子详情");
    pageContext.setAttribute("activeNav", "post");
%>
<jsp:include page="/WEB-INF/jsp/header.jsp" />

<div class="row mb-4">
    <div class="col-md-12">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/dashboard">仪表盘</a></li>
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/post">讨论区</a></li>
                <li class="breadcrumb-item active">帖子详情</li>
            </ol>
        </nav>
    </div>
</div>

<c:if test="${requestScope.error != null}">
    <div class="alert alert-danger alert-dismissible fade show" role="alert">
        <c:out value="${requestScope.error}" escapeXml="true" />
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>

<div class="row">
    <div class="col-md-12">
        <div class="card mb-4">
            <div class="card-header bg-white d-flex justify-content-between align-items-center">
                <div>
                    <h4 class="mb-1">
                        <c:out value="${post.title}" escapeXml="true" />
                    </h4>
                    <div class="text-muted small">
                        <i class="bi bi-person me-1"></i><c:out value="${post.authorName}" escapeXml="true" />
                        &nbsp;&middot;&nbsp;
                        <i class="bi bi-clock me-1"></i>
                        <c:if test="${not empty post.createdAt}">
                            <fmt:formatDate value="${post.createdAt}" pattern="yyyy-MM-dd HH:mm" />
                        </c:if>
                        <c:if test="${not empty course}">
                            &nbsp;&middot;&nbsp;
                            <i class="bi bi-book me-1"></i><c:out value="${course.name}" escapeXml="true" />
                        </c:if>
                    </div>
                </div>
                <div>
                    <c:if test="${post.isBlocked}">
                        <span class="badge bg-danger me-2">已屏蔽</span>
                    </c:if>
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
            <div class="card-body">
                <c:if test="${post.isBlocked}">
                    <div class="alert alert-warning mb-0">
                        <i class="bi bi-exclamation-triangle me-2"></i>
                        该帖子已被屏蔽，内容不可见
                    </div>
                </c:if>
                <c:if test="${!post.isBlocked}">
                    <p class="card-text">
                        <c:out value="${post.content}" escapeXml="true" />
                    </p>
                </c:if>
            </div>
        </div>
        
        <!-- 回复列表 -->
        <div class="card">
            <div class="card-header bg-white">
                <h5 class="mb-0">
                    <i class="bi bi-reply me-2"></i>回复 (${replies.size()})
                </h5>
            </div>
            <div class="card-body">
                <c:if test="${empty replies}">
                    <div class="text-center py-4">
                        <i class="bi bi-chat-dots text-muted" style="font-size: 2rem;"></i>
                        <p class="mt-2 mb-0 text-muted">暂无回复</p>
                    </div>
                </c:if>
                
                <c:if test="${not empty replies}">
                    <div class="list-group list-group-flush">
                        <c:forEach items="${replies}" var="reply">
                            <div class="list-group-item py-3">
                                <div class="d-flex justify-content-between align-items-start">
                                    <div class="flex-grow-1">
                                        <div class="d-flex align-items-center mb-2">
                                            <strong>
                                                <c:out value="${reply.authorName}" escapeXml="true" />
                                            </strong>
                                            <span class="text-muted small ms-2">
                                                <c:if test="${not empty reply.createdAt}">
                                                    <fmt:formatDate value="${reply.createdAt}" pattern="yyyy-MM-dd HH:mm" />
                                                </c:if>
                                            </span>
                                            <c:if test="${reply.isBlocked}">
                                                <span class="badge bg-danger ms-2">已屏蔽</span>
                                            </c:if>
                                        </div>
                                        <c:if test="${reply.isBlocked}">
                                            <p class="text-muted mb-0">该回复已被屏蔽</p>
                                        </c:if>
                                        <c:if test="${!reply.isBlocked}">
                                            <p class="mb-0">
                                                <c:out value="${reply.content}" escapeXml="true" />
                                            </p>
                                        </c:if>
                                    </div>
                                    <c:if test="${user.isTeacher()}">
                                        <div class="ms-3">
                                            <c:if test="${!reply.isBlocked}">
                                                <form action="${pageContext.request.contextPath}/post" method="post" class="d-inline">
                                                    <input type="hidden" name="action" value="blockReply">
                                                    <input type="hidden" name="postId" value="${post.id}">
                                                    <input type="hidden" name="replyId" value="${reply.id}">
                                                    <button type="submit" class="btn btn-sm btn-outline-danger"
                                                            onclick="return confirm('确定要屏蔽这个回复吗？');">
                                                        <i class="bi bi-slash-circle me-1"></i>屏蔽
                                                    </button>
                                                </form>
                                            </c:if>
                                            <c:if test="${reply.isBlocked}">
                                                <form action="${pageContext.request.contextPath}/post" method="post" class="d-inline">
                                                    <input type="hidden" name="action" value="unblockReply">
                                                    <input type="hidden" name="postId" value="${post.id}">
                                                    <input type="hidden" name="replyId" value="${reply.id}">
                                                    <button type="submit" class="btn btn-sm btn-outline-success"
                                                            onclick="return confirm('确定要取消屏蔽这个回复吗？');">
                                                        <i class="bi bi-check-circle me-1"></i>取消屏蔽
                                                    </button>
                                                </form>
                                            </c:if>
                                        </div>
                                    </c:if>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:if>
            </div>
        </div>
        
        <!-- 回复表单 -->
        <c:if test="${!user.isMuted}">
            <div class="card mt-4">
                <div class="card-header bg-white">
                    <h5 class="mb-0"><i class="bi bi-pencil me-2"></i>发表回复</h5>
                </div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/post" method="post">
                        <input type="hidden" name="action" value="reply">
                        <input type="hidden" name="postId" value="${post.id}">
                        <div class="mb-3">
                            <textarea class="form-control" name="content" rows="3" 
                                      placeholder="请输入您的回复内容..." required maxlength="2000"></textarea>
                        </div>
                        <div class="d-flex justify-content-end">
                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-send me-2"></i>发表回复
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </c:if>
        <c:if test="${user.isMuted}">
            <div class="alert alert-danger mt-4">
                <i class="bi bi-exclamation-circle me-2"></i>
                您已被禁言，无法发表回复
            </div>
        </c:if>
    </div>
</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
