<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>登录 - 虚拟课程辅导系统</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background-color: #f5f7fa;
            min-height: 100vh;
        }
        .login-wrapper {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .login-card {
            border: 1px solid #e9ecef;
            border-radius: 8px;
            background-color: white;
            width: 100%;
            max-width: 420px;
        }
        .login-header {
            padding: 30px 20px;
            text-align: center;
            border-bottom: 1px solid #e9ecef;
        }
        .login-header i {
            color: #0d6efd;
            font-size: 3rem;
        }
        .login-body {
            padding: 30px;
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
        .demo-accounts {
            background-color: #f8f9fa;
            border-radius: 6px;
            padding: 15px;
        }
    </style>
</head>
<body>
    <div class="login-wrapper">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-12 col-md-6 col-lg-4">
                    <div class="login-card">
                        <div class="login-header">
                            <i class="bi bi-mortarboard-fill"></i>
                            <h4 class="mt-3 mb-1">虚拟课程辅导系统</h4>
                            <p class="text-muted mb-0" style="font-size: 0.85rem;">Virtual Tutor System</p>
                        </div>
                        
                        <div class="login-body">
                            <% if (request.getAttribute("error") != null) { %>
                                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                                    <i class="bi bi-exclamation-triangle me-2"></i><%= request.getAttribute("error") %>
                                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                                </div>
                            <% } %>
                            
                            <form action="${pageContext.request.contextPath}/login" method="post">
                                <div class="mb-3">
                                    <label for="username" class="form-label">用户名</label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-white">
                                            <i class="bi bi-person text-muted"></i>
                                        </span>
                                        <input type="text" class="form-control" id="username" name="username" 
                                               value="<%= request.getAttribute("username") != null ? request.getAttribute("username") : "" %>"
                                               placeholder="请输入用户名" required>
                                    </div>
                                </div>
                                
                                <div class="mb-4">
                                    <label for="password" class="form-label">密码</label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-white">
                                            <i class="bi bi-lock text-muted"></i>
                                        </span>
                                        <input type="password" class="form-control" id="password" name="password" 
                                               placeholder="请输入密码" required>
                                    </div>
                                </div>
                                
                                <button type="submit" class="btn btn-primary w-100 py-2">
                                    <i class="bi bi-box-arrow-in-right me-2"></i>登录
                                </button>
                            </form>
                            
                            <div class="text-center mt-3">
                                <span class="text-muted">还没有账户？</span>
                                <a href="${pageContext.request.contextPath}/register" class="text-decoration-none">立即注册</a>
                            </div>
                        </div>
                        
                        <div class="px-4 pb-4">
                            <div class="demo-accounts">
                                <h6 class="mb-2 text-muted">
                                    <i class="bi bi-info-circle me-1"></i>演示账户
                                </h6>
                                <div class="row">
                                    <div class="col-6">
                                        <small class="text-muted">教师账户：</small>
                                        <div class="small">
                                            <code>teacher1</code> / <code>123456</code>
                                        </div>
                                    </div>
                                    <div class="col-6">
                                        <small class="text-muted">学生账户：</small>
                                        <div class="small">
                                            <code>student1</code> / <code>123456</code>
                                        </div>
                                    </div>
                                </div>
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
