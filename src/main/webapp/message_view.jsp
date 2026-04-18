<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    pageContext.setAttribute("pageTitle", "消息详情");
    pageContext.setAttribute("activeNav", "message");
%>
<jsp:include page="/WEB-INF/jsp/header.jsp" />

<div class="row mb-4">
    <div class="col-md-12">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/dashboard">仪表盘</a></li>
                <li class="breadcrumb-item">
                    <a href="${pageContext.request.contextPath}/message">站内消息</a>
                </li>
                <li class="breadcrumb-item active">消息详情</li>
            </ol>
        </nav>
    </div>
</div>

<div class="row justify-content-center">
    <div class="col-md-10">
        <div class="card">
            <div class="card-header bg-white d-flex justify-content-between align-items-center">
                <h5 class="mb-0"><c:out value="${message.subject}" escapeXml="true" /></h5>
                <div>
                    <a href="${pageContext.request.contextPath}/message?action=compose&replyTo=${message.id}" 
                       class="btn btn-sm btn-outline-primary">
                        <i class="bi bi-reply me-1"></i>回复
                    </a>
                </div>
            </div>
            <div class="card-body">
                <div class="row mb-4 pb-3 border-bottom">
                    <div class="col-md-6">
                        <div class="text-muted small mb-1">发件人</div>
                        <div class="fw-bold">
                            <i class="bi bi-person me-1"></i><c:out value="${message.senderName}" escapeXml="true" />
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="text-muted small mb-1">收件人</div>
                        <div class="fw-bold">
                            <i class="bi bi-person me-1"></i><c:out value="${message.receiverName}" escapeXml="true" />
                        </div>
                    </div>
                </div>
                <div class="row mb-4 pb-3 border-bottom">
                    <div class="col-md-12">
                        <div class="text-muted small mb-1">发送时间</div>
                        <div class="fw-bold">
                            <i class="bi bi-clock me-1"></i>
                            <c:if test="${not empty message.createdAt}">
                                <fmt:formatDate value="${message.createdAt}" pattern="yyyy-MM-dd HH:mm" />
                            </c:if>
                        </div>
                    </div>
                </div>
                <div>
                    <div class="text-muted small mb-2">消息内容</div>
                    <div class="p-3 bg-light rounded">
                        <c:out value="${message.content}" escapeXml="true" />
                    </div>
                </div>
            </div>
            <div class="card-footer bg-white d-flex justify-content-between">
                <a href="${pageContext.request.contextPath}/message" class="btn btn-secondary">
                    <i class="bi bi-arrow-left me-1"></i>返回
                </a>
                <a href="${pageContext.request.contextPath}/message?action=compose&replyTo=${message.id}" 
                   class="btn btn-primary">
                    <i class="bi bi-reply me-2"></i>回复此消息
                </a>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
