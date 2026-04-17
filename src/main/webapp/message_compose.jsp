<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    pageContext.setAttribute("pageTitle", "写消息");
    pageContext.setAttribute("activeNav", "message");
%>
<jsp:include page="/WEB-INF/jsp/header.jsp" />

<div class="row mb-4">
    <div class="col-md-12">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/dashboard">仪表盘</a></li>
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/message">站内消息</a></li>
                <li class="breadcrumb-item active">写消息</li>
            </ol>
        </nav>
    </div>
</div>

<div class="row justify-content-center">
    <div class="col-md-10">
        <div class="card">
            <div class="card-header bg-white">
                <h5 class="mb-0"><i class="bi bi-pencil-square me-2"></i>写消息</h5>
            </div>
            <div class="card-body">
                <c:if test="${requestScope.error != null}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        ${requestScope.error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>
                
                <form action="${pageContext.request.contextPath}/message" method="post">
                    <div class="mb-3">
                        <label for="receiverId" class="form-label">收件人 <span class="text-danger">*</span></label>
                        <select class="form-select" id="receiverId" name="receiverId" required>
                            <option value="" disabled selected>请选择收件人</option>
                            <c:if test="${user.isTeacher()}">
                                <optgroup label="学生">
                                    <c:forEach items="${recipients}" var="recipient">
                                        <c:if test="${recipient.isStudent()}">
                                            <option value="${recipient.id}" 
                                                <c:if test="${recipient.id == selectedReceiverId}">selected</c:if>>
                                                ${recipient.name}
                                            </option>
                                        </c:if>
                                    </c:forEach>
                                </optgroup>
                            </c:if>
                            <c:if test="${user.isStudent()}">
                                <optgroup label="教师">
                                    <c:forEach items="${recipients}" var="recipient">
                                        <c:if test="${recipient.isTeacher()}">
                                            <option value="${recipient.id}" 
                                                <c:if test="${recipient.id == selectedReceiverId}">selected</c:if>>
                                                ${recipient.name}
                                            </option>
                                        </c:if>
                                    </c:forEach>
                                </optgroup>
                                <optgroup label="其他学生">
                                    <c:forEach items="${recipients}" var="recipient">
                                        <c:if test="${recipient.isStudent()}">
                                            <option value="${recipient.id}" 
                                                <c:if test="${recipient.id == selectedReceiverId}">selected</c:if>>
                                                ${recipient.name}
                                            </option>
                                        </c:if>
                                    </c:forEach>
                                </optgroup>
                            </c:if>
                        </select>
                    </div>
                    
                    <div class="mb-3">
                        <label for="subject" class="form-label">主题 <span class="text-danger">*</span></label>
                        <input type="text" class="form-control" id="subject" name="subject" 
                               value="${param.subject != null ? param.subject : ''}"
                               placeholder="请输入消息主题" required>
                    </div>
                    
                    <div class="mb-4">
                        <label for="content" class="form-label">内容 <span class="text-danger">*</span></label>
                        <textarea class="form-control" id="content" name="content" rows="10"
                                  placeholder="请输入消息内容..." required>${param.content != null ? param.content : ''}</textarea>
                    </div>
                    
                    <div class="d-flex justify-content-end gap-2">
                        <a href="${pageContext.request.contextPath}/message" class="btn btn-secondary">
                            <i class="bi bi-x-circle me-1"></i>取消
                        </a>
                        <button type="submit" class="btn btn-primary">
                            <i class="bi bi-send me-1"></i>发送消息
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
