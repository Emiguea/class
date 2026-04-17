<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    pageContext.setAttribute("pageTitle", "站内消息");
    pageContext.setAttribute("activeNav", "message");
%>
<jsp:include page="/WEB-INF/jsp/header.jsp" />

<div class="row mb-4">
    <div class="col-md-12 d-flex justify-content-between align-items-center">
        <h2 class="mb-0">站内消息</h2>
        <a href="${pageContext.request.contextPath}/message?action=compose" class="btn btn-primary">
            <i class="bi bi-pencil-square me-2"></i>写消息
        </a>
    </div>
</div>

<div class="row">
    <div class="col-md-3">
        <div class="card">
            <div class="card-header bg-white">
                <h6 class="mb-0">消息文件夹</h6>
            </div>
            <div class="list-group list-group-flush">
                <a href="${pageContext.request.contextPath}/message?action=inbox" 
                   class="list-group-item list-group-item-action ${currentFolder == 'inbox' ? 'active' : ''}">
                    <i class="bi bi-inbox me-2"></i>收件箱
                    <c:if test="${unreadCount != null && unreadCount > 0}">
                        <span class="badge bg-danger float-end">${unreadCount}</span>
                    </c:if>
                </a>
                <a href="${pageContext.request.contextPath}/message?action=sent" 
                   class="list-group-item list-group-item-action ${currentFolder == 'sent' ? 'active' : ''}">
                    <i class="bi bi-send me-2"></i>已发送
                </a>
            </div>
        </div>
    </div>
    
    <div class="col-md-9">
        <div class="card">
            <div class="card-header bg-white">
                <h5 class="mb-0">
                    <c:if test="${currentFolder == 'inbox'}">
                        <i class="bi bi-inbox me-2"></i>收件箱
                    </c:if>
                    <c:if test="${currentFolder == 'sent'}">
                        <i class="bi bi-send me-2"></i>已发送
                    </c:if>
                </h5>
            </div>
            <div class="card-body">
                <c:if test="${empty messages}">
                    <div class="text-center py-5">
                        <i class="bi bi-envelope text-muted" style="font-size: 3rem;"></i>
                        <h5 class="mt-3 text-muted">
                            <c:if test="${currentFolder == 'inbox'}">暂无消息</c:if>
                            <c:if test="${currentFolder == 'sent'}">暂无已发送消息</c:if>
                        </h5>
                        <p class="text-muted">
                            <c:if test="${currentFolder == 'inbox'}">您还没有收到任何消息</c:if>
                            <c:if test="${currentFolder == 'sent'}">您还没有发送过任何消息</c:if>
                        </p>
                    </div>
                </c:if>
                
                <c:if test="${not empty messages}">
                    <div class="list-group list-group-flush">
                        <c:forEach items="${messages}" var="message">
                            <a href="${pageContext.request.contextPath}/message?action=view&id=${message.id}" 
                               class="list-group-item list-group-item-action p-3 ${!message.isRead && currentFolder == 'inbox' ? 'bg-light fw-bold' : ''}">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div class="flex-grow-1">
                                        <div class="d-flex align-items-center mb-1">
                                            <c:if test="${!message.isRead && currentFolder == 'inbox'}">
                                                <i class="bi bi-circle-fill text-primary me-2" style="font-size: 0.5rem;"></i>
                                            </c:if>
                                            <c:if test="${currentFolder == 'inbox'}">
                                                <span>
                                                    <i class="bi bi-person me-1"></i>
                                                    <c:out value="${message.senderName}" escapeXml="true" />
                                                </span>
                                            </c:if>
                                            <c:if test="${currentFolder == 'sent'}">
                                                <span>
                                                    <i class="bi bi-person me-1"></i>
                                                    收件人：<c:out value="${message.receiverName}" escapeXml="true" />
                                                </span>
                                            </c:if>
                                        </div>
                                        <div class="mb-1"><c:out value="${message.subject}" escapeXml="true" /></div>
                                        <div class="text-muted small text-truncate" style="max-width: 500px;">
                                            <c:out value="${message.content}" escapeXml="true" />
                                        </div>
                                    </div>
                                    <div class="ms-3 text-end">
                                        <div class="text-muted small">
                                            <c:if test="${not empty message.createdAt}">
                                                <fmt:formatDate value="${message.createdAt}" pattern="yyyy-MM-dd HH:mm" />
                                            </c:if>
                                        </div>
                                    </div>
                                </div>
                            </a>
                        </c:forEach>
                    </div>
                </c:if>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
