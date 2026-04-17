<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>注册 - 虚拟课程辅导系统</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background-color: #f5f7fa;
            min-height: 100vh;
        }
        .register-wrapper {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px 0;
        }
        .register-card {
            border: 1px solid #e9ecef;
            border-radius: 8px;
            background-color: white;
            width: 100%;
            max-width: 480px;
        }
        .register-header {
            padding: 25px 20px;
            text-align: center;
            border-bottom: 1px solid #e9ecef;
        }
        .register-header i {
            color: #0d6efd;
            font-size: 2.5rem;
        }
        .register-body {
            padding: 25px 30px;
        }
        .form-control:focus, .form-select:focus {
            border-color: #0d6efd;
            box-shadow: 0 0 0 0.2rem rgba(13, 110, 253, 0.25);
        }
        .btn-primary {
            background-color: #0d6efd;
            border-color: #0d6efd;
        }
        .btn-primary:hover {
            background-color: #0a58ca;
            border-color: #0a58ca;
        }
        .form-section-title {
            font-size: 0.9rem;
            font-weight: 600;
            color: #495057;
            padding-bottom: 8px;
            border-bottom: 1px solid #e9ecef;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
    <div class="register-wrapper">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-12 col-md-7 col-lg-5">
                    <div class="register-card">
                        <div class="register-header">
                            <i class="bi bi-person-plus-fill"></i>
                            <h4 class="mt-2 mb-1">注册新账户</h4>
                            <p class="text-muted mb-0" style="font-size: 0.85rem;">加入虚拟课程辅导系统</p>
                        </div>
                        
                        <div class="register-body">
                            <% if (request.getAttribute("error") != null) { %>
                                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                    <i class="bi bi-exclamation-triangle me-2"></i><%= request.getAttribute("error") %>
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            <% } %>
                            
                            <form action="${pageContext.request.contextPath}/register" method="post">
                                
                                <div class="mb-4">
                                    <h6 class="form-section-title">
                                        <i class="bi bi-person me-1"></i>基本信息
                                    </h6>
                                    
                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label for="username" class="form-label">
                                                用户名 <span class="text-danger">*</span>
                                            </label>
                                            <div class="input-group">
                                                <span class="input-group-text bg-white">
                                                    <i class="bi bi-person text-muted"></i>
                                                </span>
                                                <input type="text" class="form-control" id="username" name="username" 
                                                       value="<%= request.getAttribute("username") != null ? request.getAttribute("username") : "" %>"
                                                       placeholder="请输入用户名" required>
                                            </div>
                                        </div>
                                        <div class="col-md-6 mb-3">
                                            <label for="name" class="form-label">
                                                姓名 <span class="text-danger">*</span>
                                            </label>
                                            <div class="input-group">
                                                <span class="input-group-text bg-white">
                                                    <i class="bi bi-person-badge text-muted"></i>
                                                </span>
                                                <input type="text" class="form-control" id="name" name="name" 
                                                       value="<%= request.getAttribute("name") != null ? request.getAttribute("name") : "" %>"
                                                       placeholder="请输入真实姓名" required>
                                            </div>
                                        </div>
                                    </div>
                                    
                                    <div class="mb-3">
                                        <label for="email" class="form-label">邮箱</label>
                                        <div class="input-group">
                                            <span class="input-group-text bg-white">
                                                <i class="bi bi-envelope text-muted"></i>
                                            </span>
                                            <input type="email" class="form-control" id="email" name="email" 
                                                   value="<%= request.getAttribute("email") != null ? request.getAttribute("email") : "" %>"
                                                   placeholder="请输入邮箱地址（可选）">
                                        </div>
                                    </div>
                                    
                                    <div class="mb-3">
                                        <label for="role" class="form-label">
                                            角色 <span class="text-danger">*</span>
                                        </label>
                                        <div class="input-group">
                                            <span class="input-group-text bg-white">
                                                <i class="bi bi-person-check text-muted"></i>
                                            </span>
                                            <select class="form-select" id="role" name="role" required>
                                                <option value="" disabled selected>请选择您的角色</option>
                                                <option value="student" <%= "student".equals(request.getAttribute("role")) ? "selected" : "" %>>学生</option>
                                                <option value="teacher" <%= "teacher".equals(request.getAttribute("role")) ? "selected" : "" %>>教师</option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="mb-4">
                                    <h6 class="form-section-title">
                                        <i class="bi bi-lock me-1"></i>账户安全
                                    </h6>
                                    
                                    <div class="mb-3">
                                        <label for="password" class="form-label">
                                            密码 <span class="text-danger">*</span>
                                        </label>
                                        <div class="input-group">
                                            <span class="input-group-text bg-white">
                                                <i class="bi bi-lock text-muted"></i>
                                            </span>
                                            <input type="password" class="form-control" id="password" name="password" 
                                                   placeholder="请输入密码（至少6位）" required>
                                        </div>
                                        <div class="form-text text-muted">
                                            密码长度至少6位
                                        </div>
                                    </div>
                                    
                                    <div class="mb-3">
                                        <label for="confirmPassword" class="form-label">
                                            确认密码 <span class="text-danger">*</span>
                                        </label>
                                        <div class="input-group">
                                            <span class="input-group-text bg-white">
                                                <i class="bi bi-lock-fill text-muted"></i>
                                            </span>
                                            <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" 
                                                   placeholder="请再次输入密码" required>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="d-flex flex-column flex-sm-row gap-2">
                                    <a href="${pageContext.request.contextPath}/login" class="btn btn-secondary flex-grow-1">
                                        <i class="bi bi-arrow-left me-2"></i>返回登录
                                    </a>
                                    <button type="submit" class="btn btn-primary flex-grow-1">
                                        <i class="bi bi-person-plus me-2"></i>注册
                                    </button>
                                </div>
                            </form>
                            
                            <div class="text-center mt-4 pt-3 border-top">
                                <span class="text-muted">已有账户？</span>
                                <a href="${pageContext.request.contextPath}/login" class="text-decoration-none">立即登录</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
