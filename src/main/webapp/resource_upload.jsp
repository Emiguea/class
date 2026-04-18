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

<div class="alert alert-warning mb-4">
    <h6 class="alert-heading mb-2">
        <i class="bi bi-exclamation-triangle me-2"></i>安全提示
    </h6>
    <ul class="mb-0 small">
        <li>系统仅作为存储平台，不对文件内容进行病毒扫描，请确保上传文件来自可信来源</li>
        <li>禁止上传可执行文件（.exe, .bat, .sh, .cmd等）、脚本文件（.js, .vbs等）</li>
        <li>单个文件大小限制为 <strong>50MB</strong>，超出限制的文件将无法上传</li>
        <li>前端文件类型选择仅作提示用途，系统会在后端进行最终验证</li>
    </ul>
</div>

<div class="row">
    <div class="col-lg-8 mb-4">
        <form id="uploadForm" action="${pageContext.request.contextPath}/resource" method="post" enctype="multipart/form-data">
            
            <c:if test="${requestScope.error != null}">
                <div class="alert alert-danger alert-dismissible fade show mb-4" role="alert">
                    <i class="bi bi-exclamation-triangle me-2"></i><c:out value="${requestScope.error}" escapeXml="true" />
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
                                    <c:out value="${c.name}" escapeXml="true" />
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
                                   placeholder="例如：第一章 Java基础语法课件" required maxlength="200">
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
                            <textarea class="form-control" id="description" name="description" rows="4" maxlength="2000"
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
                        
                        <div class="file-upload-area" id="dropZone">
                            <i class="bi bi-cloud-arrow-up"></i>
                            <h5 class="mt-2 mb-1">点击选择文件</h5>
                            <p class="text-muted mb-0">或将文件拖拽到此区域</p>
                            <input type="file" class="form-control d-none" id="fileInput" name="file" 
                                   accept=".pdf,.doc,.docx,.ppt,.pptx,.xls,.xlsx,.zip,.rar,.7z,.jpg,.jpeg,.png,.gif,.bmp,.txt" required>
                        </div>
                        
                        <div class="mt-3">
                            <div class="d-flex align-items-center">
                                <i class="bi bi-info-circle text-muted me-2"></i>
                                <small class="text-muted">
                                    支持格式：PDF、Word、Excel、PowerPoint、图片、压缩包、文本文档
                                    &nbsp;|&nbsp;
                                    最大：50MB
                                </small>
                            </div>
                        </div>
                        
                        <div id="fileInfo" class="mt-3" style="display: none;">
                            <div class="alert alert-secondary mb-0">
                                <div class="d-flex align-items-center justify-content-between">
                                    <div class="d-flex align-items-center">
                                        <i class="bi bi-file-earmark me-2" id="fileIcon"></i>
                                        <div>
                                            <div class="fw-bold" id="fileName">-</div>
                                            <div class="small text-muted" id="fileSize">-</div>
                                        </div>
                                    </div>
                                    <button type="button" class="btn btn-sm btn-outline-danger" id="removeFileBtn">
                                        <i class="bi bi-x"></i>
                                    </button>
                                </div>
                            </div>
                        </div>
                        
                        <div id="fileError" class="alert alert-danger mt-3" style="display: none;">
                            <i class="bi bi-exclamation-circle me-2"></i>
                            <span id="fileErrorMsg">文件大小超出限制</span>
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
                        <button type="submit" id="submitBtn" class="btn btn-primary btn-lg px-5">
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
                            <p class="text-muted small mb-0">多个文件可打包成 ZIP、RAR 或 7z 压缩包</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="card border-danger">
            <div class="card-header bg-danger bg-opacity-10 text-danger">
                <h6 class="mb-0">
                    <i class="bi bi-slash-circle me-2"></i>禁止上传
                </h6>
            </div>
            <div class="card-body">
                <ul class="list-unstyled mb-0 small">
                    <li class="mb-2">
                        <i class="bi bi-x-circle text-danger me-2"></i>
                        可执行文件：.exe, .bat, .sh, .cmd, .com
                    </li>
                    <li class="mb-2">
                        <i class="bi bi-x-circle text-danger me-2"></i>
                        脚本文件：.js, .vbs, .ps1, .py
                    </li>
                    <li class="mb-2">
                        <i class="bi bi-x-circle text-danger me-2"></i>
                        动态链接库：.dll, .so, .dylib
                    </li>
                    <li>
                        <i class="bi bi-x-circle text-danger me-2"></i>
                        其他可执行或可能造成安全风险的文件
                    </li>
                </ul>
            </div>
        </div>
    </div>
</div>

<script>
    var MAX_FILE_SIZE = 50 * 1024 * 1024;
    var selectedFile = null;
    
    var fileInput = document.getElementById('fileInput');
    var dropZone = document.getElementById('dropZone');
    var fileInfo = document.getElementById('fileInfo');
    var fileError = document.getElementById('fileError');
    var submitBtn = document.getElementById('submitBtn');
    var uploadForm = document.getElementById('uploadForm');
    var removeFileBtn = document.getElementById('removeFileBtn');
    
    var allowedExtensions = {
        '.pdf': 'bi-file-pdf text-danger',
        '.doc': 'bi-file-word text-primary',
        '.docx': 'bi-file-word text-primary',
        '.ppt': 'bi-file-ppt text-warning',
        '.pptx': 'bi-file-ppt text-warning',
        '.xls': 'bi-file-excel text-success',
        '.xlsx': 'bi-file-excel text-success',
        '.zip': 'bi-file-zip text-secondary',
        '.rar': 'bi-file-zip text-secondary',
        '.7z': 'bi-file-zip text-secondary',
        '.jpg': 'bi-file-image text-info',
        '.jpeg': 'bi-file-image text-info',
        '.png': 'bi-file-image text-info',
        '.gif': 'bi-file-image text-info',
        '.bmp': 'bi-file-image text-info',
        '.txt': 'bi-file-text text-secondary'
    };
    
    var forbiddenExtensions = ['.exe', '.bat', '.sh', '.cmd', '.com', '.js', '.vbs', '.ps1', '.py', '.dll', '.so', '.dylib', '.app'];
    
    function getFileExtension(fileName) {
        var lastDot = fileName.lastIndexOf('.');
        return lastDot !== -1 ? fileName.substring(lastDot).toLowerCase() : '';
    }
    
    function getFileIconClass(extension) {
        return allowedExtensions[extension] || 'bi-file-earmark text-secondary';
    }
    
    function formatFileSize(bytes) {
        if (bytes === 0) return '0 Bytes';
        var k = 1024;
        var sizes = ['Bytes', 'KB', 'MB', 'GB'];
        var i = Math.floor(Math.log(bytes) / Math.log(k));
        return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i];
    }
    
    function validateFile(file) {
        fileError.style.display = 'none';
        
        if (file.size > MAX_FILE_SIZE) {
            showError('文件大小超出限制，最大支持 50MB');
            return false;
        }
        
        if (file.size === 0) {
            showError('文件为空，请选择有效的文件');
            return false;
        }
        
        var extension = getFileExtension(file.name);
        
        for (var i = 0; i < forbiddenExtensions.length; i++) {
            if (extension === forbiddenExtensions[i]) {
                showError('禁止上传此类型的文件：' + extension);
                return false;
            }
        }
        
        return true;
    }
    
    function showError(message) {
        document.getElementById('fileErrorMsg').textContent = message;
        fileError.style.display = 'block';
        clearFileSelection();
    }
    
    function clearFileSelection() {
        selectedFile = null;
        fileInfo.style.display = 'none';
        submitBtn.disabled = false;
        
        try {
            fileInput.value = '';
        } catch(e) {}
    }
    
    function handleFileSelect(file) {
        if (!validateFile(file)) {
            return;
        }
        
        selectedFile = file;
        
        var extension = getFileExtension(file.name);
        var iconClass = getFileIconClass(extension);
        
        document.getElementById('fileIcon').className = iconClass + ' me-2';
        document.getElementById('fileIcon').style.fontSize = '1.5rem';
        document.getElementById('fileName').textContent = file.name;
        document.getElementById('fileSize').textContent = formatFileSize(file.size);
        
        fileInfo.style.display = 'block';
        fileError.style.display = 'none';
    }
    
    function setFileInputFiles(files) {
        if (files.length === 0) {
            return;
        }
        
        try {
            if (typeof DataTransfer !== 'undefined') {
                var dataTransfer = new DataTransfer();
                for (var i = 0; i < files.length; i++) {
                    dataTransfer.items.add(files[i]);
                }
                fileInput.files = dataTransfer.files;
            } else {
                console.warn('DataTransfer not supported in this browser');
            }
        } catch (e) {
            console.warn('Could not set file input files:', e);
        }
    }
    
    fileInput.addEventListener('change', function(e) {
        var files = e.target.files;
        if (files && files.length > 0) {
            handleFileSelect(files[0]);
        }
    });
    
    dropZone.addEventListener('click', function() {
        fileInput.click();
    });
    
    removeFileBtn.addEventListener('click', function(e) {
        e.preventDefault();
        clearFileSelection();
    });
    
    ['dragenter', 'dragover', 'dragleave', 'drop'].forEach(function(eventName) {
        dropZone.addEventListener(eventName, function(e) {
            e.preventDefault();
            e.stopPropagation();
        }, false);
    });
    
    ['dragenter', 'dragover'].forEach(function(eventName) {
        dropZone.addEventListener(eventName, function() {
            dropZone.style.borderColor = '#0d6efd';
            dropZone.style.backgroundColor = 'rgba(13, 110, 253, 0.05)';
        }, false);
    });
    
    ['dragleave', 'drop'].forEach(function(eventName) {
        dropZone.addEventListener(eventName, function() {
            dropZone.style.borderColor = '#dee2e6';
            dropZone.style.backgroundColor = 'transparent';
        }, false);
    });
    
    dropZone.addEventListener('drop', function(e) {
        var dt = e.dataTransfer;
        var files = dt.files;
        
        if (files && files.length > 0) {
            handleFileSelect(files[0]);
            setFileInputFiles(files);
        }
    }, false);
    
    uploadForm.addEventListener('submit', function(e) {
        if (!fileInput.files || fileInput.files.length === 0) {
            e.preventDefault();
            showError('请选择要上传的文件');
            return;
        }
        
        var file = fileInput.files[0];
        if (!validateFile(file)) {
            e.preventDefault();
            return;
        }
        
        submitBtn.disabled = true;
        submitBtn.innerHTML = '<i class="bi bi-hourglass-split me-2"></i>上传中...';
    });
</script>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
