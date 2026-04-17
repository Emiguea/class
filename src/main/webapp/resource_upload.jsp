<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    pageContext.setAttribute("pageTitle", "上传课程资源");
    pageContext.setAttribute("activeNav", "resource");
%>
<jsp:include page="/WEB-INF/jsp/header.jsp" />

<nav aria-label="breadcrumb">
    <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/dashboard">仪表盘</a></li>
        <li class="breadcrumb-item active">上传课程资源</li>
    </ol>
</nav>

<div class="row">
    <div class="col-lg-8 mb-4">
        <form action="${pageContext.request.contextPath}/resource" method="post" enctype="multipart/form-data">
            
            <c:if test="${requestScope.error != null}">
                <div class="alert alert-danger alert-dismissible fade show mb-4" role="alert">
                    <i class="bi bi-exclamation-triangle me-2"></i>${requestScope.error}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            
            <div class="card mb-4">
                <div class="card-header">
                    <h6 class="mb-0">
                        <i class="bi bi-book me-2"></i>选择课程
                    </h6>
                </div>
                <div class="card-body">
                    <div class="form-section">
                        <label for="courseId" class="form-label">
                            请选择要上传资源的课程 <span class="text-danger">*</span>
                        </label>
                        <select class="form-select form-select-lg" id="courseId" name="courseId" required>
                            <option value="" disabled selected>请从下拉列表中选择课程</option>
                            <c:forEach items="${courses}" var="c">
                                <option value="${c.id}" 
                                    <c:if test="${c.id == selectedCourseId}">selected</c:if>>
                                    ${c.name}
                                </option>
                            </c:forEach>
                        </select>
                        <div class="form-text text-muted">
                            资源将上传到所选课程下，学生只有选择该课程后才能下载资源。
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="card mb-4">
                <div class="card-header">
                    <h6 class="mb-0">
                        <i class="bi bi-file-earmark-text me-2"></i>资源信息
                    </h6>
                </div>
                <div class="card-body">
                    <div class="row mb-4">
                        <div class="col-md-12">
                            <label for="title" class="form-label">
                                资源标题 <span class="text-danger">*</span>
                            </label>
                            <input type="text" class="form-control form-control-lg" id="title" name="title" 
                                   value="${param.title != null ? param.title : ''}"
                                   placeholder="例如：第一章 Java基础语法课件" required>
                            <div class="form-text text-muted">
                                给资源起一个清晰的标题，方便学生识别和查找。
                            </div>
                        </div>
                    </div>
                    
                    <div class="row">
                        <div class="col-md-12">
                            <label for="description" class="form-label">
                                资源描述
                            </label>
                            <textarea class="form-control" id="description" name="description" rows="4"
                                      placeholder="请详细描述这个资源的内容、用途或注意事项...">${param.description != null ? param.description : ''}</textarea>
                            <div class="form-text text-muted">
                                可选：描述资源的具体内容，如包含哪些章节、适合什么学习阶段等。
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="card mb-4">
                <div class="card-header">
                    <h6 class="mb-0">
                        <i class="bi bi-cloud-upload me-2"></i>上传文件
                    </h6>
                </div>
                <div class="card-body">
                    <div class="form-section">
                        <label class="form-label">
                            选择要上传的文件 <span class="text-danger">*</span>
                        </label>
                        
                        <div class="file-upload-area" onclick="document.getElementById('fileInput').click();">
                            <i class="bi bi-cloud-arrow-up"></i>
                            <h5 class="mt-2 mb-1">点击选择文件</h5>
                            <p class="text-muted mb-0">或将文件拖拽到此区域</p>
                            <input type="file" class="form-control d-none" id="fileInput" name="file" 
                                   accept=".pdf,.doc,.docx,.ppt,.pptx,.xls,.xlsx,.zip,.rar,.jpg,.png,.gif" required>
                        </div>
                        
                        <div class="mt-3">
                            <div class="d-flex align-items-center">
                                <i class="bi bi-info-circle text-muted me-2"></i>
                                <small class="text-muted">
                                    支持格式：PDF、Word、Excel、PowerPoint、图片、压缩包等
                                    &nbsp;|&nbsp;
                                    单个文件最大 50MB
                                </small>
                            </div>
                        </div>
                        
                        <div class="mt-3" id="selectedFileInfo" style="display: none;">
                            <div class="alert alert-secondary mb-0">
                                <div class="d-flex align-items-center">
                                    <i class="bi bi-file-earmark me-2"></i>
                                    <span id="selectedFileName"></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="card">
                <div class="card-body">
                    <div class="d-flex flex-column flex-sm-row justify-content-end gap-3">
                        <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-secondary btn-lg px-4">
                            <i class="bi bi-x-circle me-2"></i>取消
                        </a>
                        <button type="submit" class="btn btn-primary btn-lg px-5">
                            <i class="bi bi-upload me-2"></i>上传资源
                        </button>
                    </div>
                </div>
            </div>
            
        </form>
    </div>
    
    <div class="col-lg-4">
        <div class="card mb-4">
            <div class="card-header">
                <h6 class="mb-0">
                    <i class="bi bi-lightbulb me-2"></i>上传提示
                </h6>
            </div>
            <div class="card-body">
                <div class="mb-3">
                    <div class="d-flex">
                        <i class="bi bi-check-circle text-success mt-1 me-2"></i>
                        <div>
                            <strong>课件资源</strong>
                            <p class="text-muted small mb-0">PPT、PDF、Word文档等教学课件</p>
                        </div>
                    </div>
                </div>
                <div class="mb-3">
                    <div class="d-flex">
                        <i class="bi bi-check-circle text-success mt-1 me-2"></i>
                        <div>
                            <strong>习题资料</strong>
                            <p class="text-muted small mb-0">课后练习、测验题、作业题等</p>
                        </div>
                    </div>
                </div>
                <div class="mb-3">
                    <div class="d-flex">
                        <i class="bi bi-check-circle text-success mt-1 me-2"></i>
                        <div>
                            <strong>参考资料</strong>
                            <p class="text-muted small mb-0">扩展阅读、学习指南、参考文档等</p>
                        </div>
                    </div>
                </div>
                <div>
                    <div class="d-flex">
                        <i class="bi bi-check-circle text-success mt-1 me-2"></i>
                        <div>
                            <strong>压缩包</strong>
                            <p class="text-muted small mb-0">多个文件可打包成 ZIP 或 RAR 压缩包</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="card">
            <div class="card-header bg-warning bg-opacity-10">
                <h6 class="mb-0 text-warning">
                    <i class="bi bi-exclamation-triangle me-2"></i>注意事项
                </h6>
            </div>
            <div class="card-body">
                <ul class="list-unstyled mb-0">
                    <li class="mb-2">
                        <small class="text-muted">
                            <i class="bi bi-dot me-1"></i>
                            上传前请确保文件不包含病毒或恶意内容
                        </small>
                    </li>
                    <li class="mb-2">
                        <small class="text-muted">
                            <i class="bi bi-dot me-1"></i>
                            文件名建议使用中文或英文，避免特殊字符
                        </small>
                    </li>
                    <li class="mb-2">
                        <small class="text-muted">
                            <i class="bi bi-dot me-1"></i>
                            大文件建议压缩后再上传，节省下载时间
                        </small>
                    </li>
                    <li>
                        <small class="text-muted">
                            <i class="bi bi-dot me-1"></i>
                            上传后学生需要选择该课程才能查看和下载资源
                        </small>
                    </li>
                </ul>
            </div>
        </div>
    </div>
</div>

<script>
    document.getElementById('fileInput').addEventListener('change', function(e) {
        var file = e.target.files[0];
        if (file) {
            var fileSize = (file.size / 1024 / 1024).toFixed(2);
            document.getElementById('selectedFileName').textContent = 
                file.name + ' (' + fileSize + ' MB)';
            document.getElementById('selectedFileInfo').style.display = 'block';
        }
    });
    
    var dropArea = document.querySelector('.file-upload-area');
    
    ['dragenter', 'dragover', 'dragleave', 'drop'].forEach(eventName => {
        dropArea.addEventListener(eventName, preventDefaults, false);
    });
    
    function preventDefaults(e) {
        e.preventDefault();
        e.stopPropagation();
    }
    
    ['dragenter', 'dragover'].forEach(eventName => {
        dropArea.addEventListener(eventName, highlight, false);
    });
    
    ['dragleave', 'drop'].forEach(eventName => {
        dropArea.addEventListener(eventName, unhighlight, false);
    });
    
    function highlight() {
        dropArea.style.borderColor = '#0d6efd';
        dropArea.style.backgroundColor = 'rgba(13, 110, 253, 0.05)';
    }
    
    function unhighlight() {
        dropArea.style.borderColor = '#dee2e6';
        dropArea.style.backgroundColor = 'transparent';
    }
    
    dropArea.addEventListener('drop', handleDrop, false);
    
    function handleDrop(e) {
        var dt = e.dataTransfer;
        var files = dt.files;
        
        if (files.length > 0) {
            var fileInput = document.getElementById('fileInput');
            var dataTransfer = new DataTransfer();
            dataTransfer.items.add(files[0]);
            fileInput.files = dataTransfer.files;
            
            var event = new Event('change');
            fileInput.dispatchEvent(event);
        }
    }
</script>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
