<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    pageContext.setAttribute("pageTitle", "上传资源");
    pageContext.setAttribute("activeNav", "resource");
%>
<jsp:include page="/WEB-INF/jsp/header.jsp" />

<div class="row mb-4">
    <div class="col-md-12">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/dashboard">仪表盘</a></li>
                <li class="breadcrumb-item active">上传资源</li>
            </ol>
        </nav>
    </div>
</div>

<div class="row justify-content-center">
    <div class="col-md-8">
        <div class="card">
            <div class="card-header bg-white">
                <h5 class="mb-0">上传课程资源</h5>
            </div>
            <div class="card-body">
                <c:if test="${requestScope.error != null}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        ${requestScope.error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>
                
                <form action="${pageContext.request.contextPath}/resource" method="post" enctype="multipart/form-data">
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
                        <label for="title" class="form-label">资源标题 <span class="text-danger">*</span></label>
                        <input type="text" class="form-control" id="title" name="title" 
                               value="${param.title != null ? param.title : ''}"
                               placeholder="请输入资源标题" required>
                    </div>
                    
                    <div class="mb-3">
                        <label for="description" class="form-label">资源描述</label>
                        <textarea class="form-control" id="description" name="description" rows="3"
                                  placeholder="请输入资源描述（可选）">${param.description != null ? param.description : ''}</textarea>
                    </div>
                    
                    <div class="mb-4">
                        <label for="file" class="form-label">选择文件 <span class="text-danger">*</span></label>
                        <input type="file" class="form-control" id="file" name="file" required>
                        <div class="form-text text-muted">
                            支持上传课件、习题、文档等文件，单个文件最大 50MB
                        </div>
                    </div>
                    
                    <div class="d-flex justify-content-end gap-2">
                        <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-secondary">
                            <i class="bi bi-x-circle me-1"></i>取消
                        </a>
                        <button type="submit" class="btn btn-primary">
                            <i class="bi bi-upload me-1"></i>上传资源
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
