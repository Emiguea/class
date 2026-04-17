<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    pageContext.setAttribute("pageTitle", "发起讨论");
    pageContext.setAttribute("activeNav", "post");
%>
<jsp:include page="/WEB-INF/jsp/header.jsp" />

<div class="row mb-4">
    <div class="col-md-12">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/dashboard">仪表盘</a></li>
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/post">讨论区</a></li>
                <li class="breadcrumb-item active">发起讨论</li>
            </ol>
        </nav>
    </div>
</div>

<c:if test="${user.isMuted}">
    <div class="alert alert-danger">
        <i class="bi bi-exclamation-circle me-2"></i>
        您已被禁言，无法发起新讨论
    </div>
</c:if>

<c:if test="${!user.isMuted}">
<div class="row justify-content-center">
    <div class="col-md-8">
        <div class="card">
            <div class="card-header bg-white">
                <h5 class="mb-0">发起新讨论</h5>
            </div>
            <div class="card-body">
                <c:if test="${requestScope.error != null}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        ${requestScope.error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>
                
                <form action="${pageContext.request.contextPath}/post" method="post">
                    <div class="mb-3">
                        <label for="courseId" class="form-label">选择课程 <span class="text-danger">*</span></label>
                        <select class="form-select" id="courseId" name="courseId" required>
                            <option value="" disabled selected>请选择课程</option>
                            <c:forEach items="${courses}" var="c">
                                <option value="${c.id}" 
                                    <c:if test="${c.id == selectedCourseId}">selected</c:if>>
                                    ${c.name}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    
                    <div class="mb-3">
                        <label for="title" class="form-label">帖子标题 <span class="text-danger">*</span></label>
                        <input type="text" class="form-control" id="title" name="title" 
                               value="${param.title != null ? param.title : ''}"
                               placeholder="请输入帖子标题" required>
                    </div>
                    
                    <div class="mb-4">
                        <label for="content" class="form-label">帖子内容 <span class="text-danger">*</span></label>
                        <textarea class="form-control" id="content" name="content" rows="8"
                                  placeholder="请输入帖子内容..." required>${param.content != null ? param.content : ''}</textarea>
                    </div>
                    
                    <div class="d-flex justify-content-end gap-2">
                        <a href="${pageContext.request.contextPath}/post" class="btn btn-secondary">
                            <i class="bi bi-x-circle me-1"></i>取消
                        </a>
                        <button type="submit" class="btn btn-primary">
                            <i class="bi bi-send me-1"></i>发布帖子
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
</c:if>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
