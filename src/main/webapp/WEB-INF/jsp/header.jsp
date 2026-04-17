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
            --primary-color: #0d6efd;
            --primary-dark: #0a58ca;
            --sidebar-bg: #212529;
            --sidebar-hover: #343a40;
            --sidebar-active: #495057;
            --text-light: #e9ecef;
            --text-muted: #adb5bd;
        }
        
        html, body {
            height: 100%;
            overflow-x: hidden;
        }
        
        .sidebar {
            min-height: 100vh;
            background-color: var(--sidebar-bg);
            position: fixed;
            top: 0;
            left: 0;
            bottom: 0;
            z-index: 100;
            padding: 0;
            transition: transform 0.3s ease-in-out;
            width: 250px;
        }
        
        @media (max-width: 767.98px) {
            .sidebar {
                transform: translateX(-100%);
                width: 280px;
            }
            .sidebar.show {
                transform: translateX(0);
            }
        }
        
        .sidebar-overlay {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background-color: rgba(0, 0, 0, 0.5);
            z-index: 99;
            display: none;
        }
        
        .sidebar-overlay.show {
            display: block;
        }
        
        .sidebar-header {
            padding: 20px 15px;
            border-bottom: 1px solid #343a40;
        }
        
        .sidebar .nav-link {
            color: var(--text-light);
            padding: 12px 20px;
            margin: 2px 10px;
            border-radius: 6px;
            display: flex;
            align-items: center;
            transition: all 0.2s ease;
        }
        
        .sidebar .nav-link:hover {
            color: white;
            background-color: var(--sidebar-hover);
        }
        
        .sidebar .nav-link.active {
            color: white;
            background-color: var(--primary-color);
        }
        
        .sidebar .nav-link i {
            width: 24px;
            text-align: center;
            margin-right: 10px;
            font-size: 1.1rem;
        }
        
        .main-wrapper {
            margin-left: 250px;
            min-height: 100vh;
            background-color: #f5f7fa;
            transition: margin-left 0.3s ease-in-out;
        }
        
        @media (max-width: 767.98px) {
            .main-wrapper {
                margin-left: 0;
            }
            .main-wrapper.sidebar-open {
                margin-left: 0;
            }
        }
        
        .top-nav {
            background-color: white;
            border-bottom: 1px solid #e9ecef;
            padding: 10px 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            position: sticky;
            top: 0;
            z-index: 50;
        }
        
        .menu-toggle {
            background: none;
            border: none;
            font-size: 1.5rem;
            color: #495057;
            padding: 5px 10px;
            cursor: pointer;
            display: none;
        }
        
        @media (max-width: 767.98px) {
            .menu-toggle {
                display: block;
            }
        }
        
        .menu-toggle:hover {
            color: var(--primary-color);
        }
        
        .content-area {
            padding: 20px;
        }
        
        @media (min-width: 768px) {
            .content-area {
                padding: 25px 30px;
            }
        }
        
        .card {
            border: 1px solid #e9ecef;
            border-radius: 8px;
            box-shadow: none;
            background-color: white;
        }
        
        .card-header {
            background-color: #f8f9fa;
            border-bottom: 1px solid #e9ecef;
            padding: 12px 16px;
        }
        
        .btn-primary {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
        }
        
        .btn-primary:hover {
            background-color: var(--primary-dark);
            border-color: var(--primary-dark);
        }
        
        .btn-outline-primary {
            color: var(--primary-color);
            border-color: var(--primary-color);
        }
        
        .btn-outline-primary:hover {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
        }
        
        .table {
            margin-bottom: 0;
        }
        
        .table-hover tbody tr:hover {
            background-color: #f8f9fa;
        }
        
        .form-control, .form-select {
            border-radius: 6px;
            border: 1px solid #ced4da;
        }
        
        .form-control:focus, .form-select:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.2rem rgba(13, 110, 253, 0.25);
        }
        
        .badge {
            font-weight: 500;
        }
        
        .page-title {
            font-size: 1.25rem;
            font-weight: 600;
            color: #212529;
            margin: 0;
        }
        
        .user-dropdown {
            display: flex;
            align-items: center;
            cursor: pointer;
        }
        
        .user-avatar {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background-color: #e9ecef;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 10px;
        }
        
        .user-avatar i {
            font-size: 1.2rem;
            color: #6c757d;
        }
        
        .user-info {
            text-align: right;
        }
        
        .user-name {
            font-weight: 500;
            font-size: 0.9rem;
            color: #212529;
            margin: 0;
        }
        
        .user-role {
            font-size: 0.75rem;
            color: #6c757d;
            margin: 0;
        }
        
        .breadcrumb {
            background-color: transparent;
            padding: 0;
            margin-bottom: 15px;
        }
        
        .breadcrumb-item a {
            color: var(--primary-color);
            text-decoration: none;
        }
        
        .breadcrumb-item a:hover {
            text-decoration: underline;
        }
        
        .stat-card {
            background-color: white;
            border: 1px solid #e9ecef;
            border-radius: 8px;
            padding: 20px;
        }
        
        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
        }
        
        .stat-icon-primary {
            background-color: rgba(13, 110, 253, 0.1);
        }
        
        .stat-icon-primary i {
            color: var(--primary-color);
            font-size: 1.5rem;
        }
        
        .stat-icon-success {
            background-color: rgba(25, 135, 84, 0.1);
        }
        
        .stat-icon-success i {
            color: #198754;
            font-size: 1.5rem;
        }
        
        .stat-icon-warning {
            background-color: rgba(255, 193, 7, 0.1);
        }
        
        .stat-icon-warning i {
            color: #ffc107;
            font-size: 1.5rem;
        }
        
        .stat-icon-info {
            background-color: rgba(13, 202, 240, 0.1);
        }
        
        .stat-icon-info i {
            color: #0dcaf0;
            font-size: 1.5rem;
        }
        
        .form-section {
            margin-bottom: 25px;
        }
        
        .form-section-title {
            font-size: 1rem;
            font-weight: 600;
            color: #212529;
            margin-bottom: 15px;
            padding-bottom: 8px;
            border-bottom: 1px solid #e9ecef;
        }
        
        .form-actions {
            padding-top: 15px;
            border-top: 1px solid #e9ecef;
            margin-top: 20px;
        }
        
        .file-upload-area {
            border: 2px dashed #dee2e6;
            border-radius: 8px;
            padding: 40px 20px;
            text-align: center;
            transition: all 0.3s ease;
            cursor: pointer;
        }
        
        .file-upload-area:hover {
            border-color: var(--primary-color);
            background-color: rgba(13, 110, 253, 0.02);
        }
        
        .file-upload-area i {
            font-size: 3rem;
            color: #adb5bd;
            margin-bottom: 15px;
        }
        
        .dropdown-menu {
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            border: 1px solid #e9ecef;
        }
        
        .list-group-item {
            border-left: none;
            border-right: none;
        }
        
        .list-group-item:last-child {
            border-bottom: none;
        }
    </style>
</head>
<body>
    <div class="sidebar-overlay" id="sidebarOverlay" onclick="toggleSidebar()"></div>
    
    <div class="sidebar" id="sidebar">
        <div class="sidebar-header">
            <div class="d-flex align-items-center justify-content-center">
                <i class="bi bi-mortarboard-fill" style="font-size: 2rem; color: #adb5bd; margin-right: 12px;"></i>
                <div>
                    <h6 class="text-white mb-0" style="font-size: 1.05rem;">虚拟课程辅导系统</h6>
                    <small class="text-muted" style="font-size: 0.7rem;">Virtual Tutor System</small>
                </div>
            </div>
        </div>
        
        <div class="mt-3">
            <ul class="nav flex-column">
                <li class="nav-item">
                    <a class="nav-link ${activeNav == 'dashboard' ? 'active' : ''}" 
                       href="${pageContext.request.contextPath}/dashboard">
                        <i class="bi bi-speedometer2"></i>
                        <span>仪表盘</span>
                    </a>
                </li>
                
                <c:if test="${user.isTeacher()}">
                    <li class="nav-item mt-3">
                        <small class="text-muted px-4" style="font-size: 0.7rem;">课程管理</small>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link ${activeNav == 'course' ? 'active' : ''}" 
                           href="${pageContext.request.contextPath}/dashboard">
                            <i class="bi bi-book"></i>
                            <span>课程管理</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link ${activeNav == 'resource' ? 'active' : ''}" 
                           href="${pageContext.request.contextPath}/resource?action=upload">
                            <i class="bi bi-file-earmark-arrow-up"></i>
                            <span>资源上传</span>
                        </a>
                    </li>
                    
                    <li class="nav-item mt-3">
                        <small class="text-muted px-4" style="font-size: 0.7rem;">交流管理</small>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link ${activeNav == 'post' ? 'active' : ''}" 
                           href="${pageContext.request.contextPath}/post">
                            <i class="bi bi-chat-square-text"></i>
                            <span>讨论区管理</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link ${activeNav == 'student' ? 'active' : ''}" 
                           href="${pageContext.request.contextPath}/student">
                            <i class="bi bi-people"></i>
                            <span>学生管理</span>
                        </a>
                    </li>
                </c:if>
                
                <c:if test="${user.isStudent()}">
                    <li class="nav-item mt-3">
                        <small class="text-muted px-4" style="font-size: 0.7rem;">学习中心</small>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link ${activeNav == 'course' ? 'active' : ''}" 
                           href="${pageContext.request.contextPath}/dashboard">
                            <i class="bi bi-book"></i>
                            <span>我的课程</span>
                        </a>
                    </li>
                    
                    <li class="nav-item mt-3">
                        <small class="text-muted px-4" style="font-size: 0.7rem;">交流中心</small>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link ${activeNav == 'post' ? 'active' : ''}" 
                           href="${pageContext.request.contextPath}/post">
                            <i class="bi bi-chat-square-text"></i>
                            <span>课程讨论</span>
                        </a>
                    </li>
                </c:if>
                
                <li class="nav-item mt-3">
                    <small class="text-muted px-4" style="font-size: 0.7rem;">消息中心</small>
                </li>
                <li class="nav-item">
                    <a class="nav-link ${activeNav == 'message' ? 'active' : ''}" 
                       href="${pageContext.request.contextPath}/message">
                        <i class="bi bi-envelope"></i>
                        <span>站内消息</span>
                        <c:if test="${unreadMessageCount != null && unreadMessageCount > 0}">
                            <span class="badge bg-danger ms-auto">${unreadMessageCount}</span>
                        </c:if>
                    </a>
                </li>
            </ul>
        </div>
    </div>
    
    <div class="main-wrapper" id="mainWrapper">
        <nav class="top-nav">
            <div class="d-flex align-items-center">
                <button class="menu-toggle" onclick="toggleSidebar()">
                    <i class="bi bi-list"></i>
                </button>
                <h1 class="page-title">${pageTitle != null ? pageTitle : '仪表盘'}</h1>
            </div>
            
            <div class="user-dropdown">
                <div class="dropdown">
                    <a class="d-flex align-items-center text-decoration-none dropdown-toggle" href="#" 
                       id="userDropdown" role="button" data-bs-toggle="dropdown">
                        <div class="user-avatar">
                            <i class="bi bi-person"></i>
                        </div>
                        <div class="user-info d-none d-sm-block">
                            <p class="user-name">${user.name}</p>
                            <p class="user-role">
                                <c:if test="${user.isTeacher()}">教师</c:if>
                                <c:if test="${user.isStudent()}">学生</c:if>
                            </p>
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
                </div>
            </div>
        </nav>
        
        <div class="content-area">
