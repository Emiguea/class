<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    pageContext.setAttribute("pageTitle", "学生管理");
    pageContext.setAttribute("activeNav", "student");
%>
<jsp:include page="/WEB-INF/jsp/header.jsp" />

<div class="row mb-4">
    <div class="col-md-12">
        <h2 class="mb-0">学生管理</h2>
        <p class="text-muted">管理学生账户，可以禁言或解禁学生</p>
    </div>
</div>

<div class="card">
    <div class="card-header bg-white">
        <h5 class="mb-0">
            <i class="bi bi-people me-2"></i>学生列表
        </h5>
    </div>
    <div class="card-body">
        <c:if test="${empty students}">
            <div class="text-center py-5">
                <i class="bi bi-people text-muted" style="font-size: 3rem;"></i>
                <h5 class="mt-3 text-muted">暂无学生</h5>
                <p class="text-muted">还没有学生注册账户</p>
            </div>
        </c:if>
        
        <c:if test="${not empty students}">
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                        <tr>
                            <th>用户名</th>
                            <th>姓名</th>
                            <th>邮箱</th>
                            <th>状态</th>
                            <th>注册时间</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${students}" var="student">
                            <tr>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <i class="bi bi-person-circle me-2 text-secondary" style="font-size: 1.5rem;"></i>
                                        <strong><c:out value="${student.username}" escapeXml="true" /></strong>
                                    </div>
                                </td>
                                <td><c:out value="${student.name}" escapeXml="true" /></td>
                                <td>
                                    <c:if test="${not empty student.email}">
                                        <c:out value="${student.email}" escapeXml="true" />
                                    </c:if>
                                    <c:if test="${empty student.email}">
                                        <span class="text-muted">-</span>
                                    </c:if>
                                </td>
                                <td>
                                    <c:if test="${student.isMuted}">
                                        <span class="badge bg-danger">已禁言</span>
                                    </c:if>
                                    <c:if test="${!student.isMuted}">
                                        <span class="badge bg-success">正常</span>
                                    </c:if>
                                </td>
                                <td class="text-muted small">
                                    <c:if test="${not empty student.createdAt}">
                                        <fmt:formatDate value="${student.createdAt}" pattern="yyyy-MM-dd HH:mm" />
                                    </c:if>
                                    <c:if test="${empty student.createdAt}">
                                        -
                                    </c:if>
                                </td>
                                <td>
                                    <c:if test="${student.isMuted}">
                                        <form action="${pageContext.request.contextPath}/student" method="post" class="d-inline">
                                            <input type="hidden" name="action" value="unmute">
                                            <input type="hidden" name="id" value="${student.id}">
                                            <button type="submit" class="btn btn-sm btn-outline-success"
                                                    onclick="return confirm('确定要解除此学生的禁言吗？');">
                                                <i class="bi bi-check-circle me-1"></i>解禁
                                            </button>
                                        </form>
                                    </c:if>
                                    <c:if test="${!student.isMuted}">
                                        <form action="${pageContext.request.contextPath}/student" method="post" class="d-inline">
                                            <input type="hidden" name="action" value="mute">
                                            <input type="hidden" name="id" value="${student.id}">
                                            <button type="submit" class="btn btn-sm btn-outline-danger"
                                                    onclick="return confirm('确定要禁言此学生吗？禁言后该学生将无法发布帖子和回复。');">
                                                <i class="bi bi-slash-circle me-1"></i>禁言
                                            </button>
                                        </form>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:if>
    </div>
</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
