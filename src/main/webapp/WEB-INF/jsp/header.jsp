<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle != null ? pageTitle : '虚拟课程辅导系统'}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        :root {
            --primary-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        .sidebar {
            min-height: 100vh;
            background: var(--primary-gradient);
        }
        .sidebar .nav-link {
            color: rgba(255,255,255,0.8);
            padding: 12px 20px;
            border-radius: 8px;
            margin: 4px 12px;
            transition: all 0.3s;
        }
        .sidebar .nav-link:hover, .sidebar .nav-link.active {
            color: white;
            background: rgba(255,255,255,0.15);
        }
        .sidebar .nav-link i {
            width: 24px;
            text-align: center;
        }
        .navbar-brand {
            font-weight: bold;
        }
        .main-content {
            background-color: #f8f9fa;
            min-height: 100vh;
        }
        .card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
        }
        .btn-primary {
            background: var(--primary-gradient);
            border: none;
        }
        .btn-primary:hover {
            background: linear-gradient(135deg, #5a6fd6 0%, #6a4190 100%);
        }
        .badge-primary {
            background: var(--primary-gradient);
        }
        .table-hover tbody tr:hover {
            background-color: rgba(102, 126, 234, 0.05);
        }
    </style>
</head>
<body>
    <div class="container-fluid">
        <div class="row">
            <!-- Sidebar -->
            <div class="col-md-3 col-lg-2 d-md-block sidebar collapse p-0">
                <div class="position-sticky pt-4">
                    <div class="text-center mb-4 px-3">
                        <i class="bi bi-mortarboard-fill text-white" style="font-size: 2.5rem;"></i>
                        <h5 class="text-white mt-2">虚拟课程辅导系统</h5>
                    </div>
                    
                    <ul class="nav flex-column">
                        <li class="nav-item">
                            <a class="nav-link ${activeNav == 'dashboard' ? 'active' : ''}" 
                               href="${pageContext.request.contextPath}/dashboard">
                                <i class="bi bi-speedometer2 me-2"></i>仪表盘
                            </a>
                        </li>
                        
                        <c:if test="${user.isTeacher()}">
                            <li class="nav-item">
                                <a class="nav-link ${activeNav == 'course' ? 'active' : ''}" 
                                   href="${pageContext.request.contextPath}/dashboard">
                                    <i class="bi bi-book me-2"></i>课程管理
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link ${activeNav == 'resource' ? 'active' : ''}" 
                                   href="${pageContext.request.contextPath}/resource?action=upload">
                                    <i class="bi bi-file-earmark-arrow-up me-2"></i>资源上传
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link ${activeNav == 'post' ? 'active' : ''}" 
                                   href="${pageContext.request.contextPath}/post">
                                    <i class="bi bi-chat-square-text me-2"></i>讨论区管理
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link ${activeNav == 'student' ? 'active' : ''}" 
                                   href="${pageContext.request.contextPath}/student">
                                    <i class="bi bi-people me-2"></i>学生管理
                                </a>
                            </li>
                        </c:if>
                        
                        <c:if test="${user.isStudent()}">
                            <li class="nav-item">
                                <a class="nav-link ${activeNav == 'course' ? 'active' : ''}" 
                                   href="${pageContext.request.contextPath}/dashboard">
                                    <i class="bi bi-book me-2"></i>我的课程
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link ${activeNav == 'post' ? 'active' : ''}" 
                                   href="${pageContext.request.contextPath}/post">
                                    <i class="bi bi-chat-square-text me-2"></i>课程讨论
                                </a>
                            </li>
                        </c:if>
                        
                        <li class="nav-item">
                            <a class="nav-link ${activeNav == 'message' ? 'active' : ''}" 
                               href="${pageContext.request.contextPath}/message">
                                <i class="bi bi-envelope me-2"></i>站内消息
                                <c:if test="${unreadMessageCount != null && unreadMessageCount > 0}">
                                    <span class="badge bg-danger ms-2">${unreadMessageCount}</span>
                                </c:if>
                            </a>
                        </li>
                    </ul>
                </div>
            </div>
            
            <!-- Main Content -->
            <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 main-content">
                <!-- Top Navbar -->
                <nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom mb-4">
                    <div class="container-fluid">
                        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" 
                                data-bs-target="#sidebarMenu">
                            <span class="navbar-toggler-icon"></span>
                        </button>
                        
                        <div class="collapse navbar-collapse" id="navbarNav">
                            <ul class="navbar-nav ms-auto">
                                <li class="nav-item dropdown">
                                    <a class="nav-link dropdown-toggle d-flex align-items-center" href="#" 
                                       id="userDropdown" role="button" data-bs-toggle="dropdown">
                                        <div class="me-2">
                                            <i class="bi bi-person-circle" style="font-size: 1.5rem;"></i>
                                        </div>
                                        <div>
                                            <div class="fw-bold">${user.name}</div>
                                            <div class="text-muted small">
                                                <c:if test="${user.isTeacher()}">教师</c:if>
                                                <c:if test="${user.isStudent()}">学生</c:if>
                                            </div>
                                        </div>
                                    </a>
                                    <ul class="dropdown-menu dropdown-menu-end">
                                        <li>
                                            <span class="dropdown-item-text">
                                                <strong>${user.name}</strong><br>
                                                <small class="text-muted">@${user.username}</small>
                                            </span>
                                        </li>
                                        <li><hr class="dropdown-divider"></li>
                                        <li>
                                            <a class="dropdown-item" href="${pageContext.request.contextPath}/logout">
                                                <i class="bi bi-box-arrow-right me-2"></i>退出登录
                                            </a>
                                        </li>
                                    </ul>
                                </li>
                            </ul>
                        </div>
                    </div>
                </nav>
