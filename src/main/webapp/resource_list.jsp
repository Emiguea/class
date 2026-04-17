<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:if test="${empty resources}">
    <div class="text-center py-4">
        <i class="bi bi-file-earmark text-muted" style="font-size: 2.5rem;"></i>
        <p class="mt-2 mb-0 text-muted">暂无课程资源</p>
    </div>
</c:if>

<c:if test="${not empty resources}">
    <div class="table-responsive">
        <table class="table table-hover align-middle">
            <thead class="table-light">
                <tr>
                    <th>资源名称</th>
                    <th>描述</th>
                    <th>文件大小</th>
                    <th>上传时间</th>
                    <th>操作</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${resources}" var="resource">
                    <tr>
                        <td>
                            <div class="d-flex align-items-center">
                                <i class="bi 
                                    <c:choose>
                                        <c:when test="${resource.fileName.endsWith('.pdf')}">bi-file-pdf text-danger</c:when>
                                        <c:when test="${resource.fileName.endsWith('.doc') || resource.fileName.endsWith('.docx')}">bi-file-word text-primary</c:when>
                                        <c:when test="${resource.fileName.endsWith('.xls') || resource.fileName.endsWith('.xlsx')}">bi-file-excel text-success</c:when>
                                        <c:when test="${resource.fileName.endsWith('.ppt') || resource.fileName.endsWith('.pptx')}">bi-file-ppt text-warning</c:when>
                                        <c:when test="${resource.fileName.endsWith('.zip') || resource.fileName.endsWith('.rar')}">bi-file-zip text-secondary</c:when>
                                        <c:when test="${resource.fileName.endsWith('.jpg') || resource.fileName.endsWith('.png') || resource.fileName.endsWith('.gif')}">bi-file-image text-info</c:when>
                                        <c:otherwise>bi-file-earmark text-secondary</c:otherwise>
                                    </c:choose>
                                me-2" style="font-size: 1.25rem;"></i>
                                <div>
                                    <div class="fw-bold">${resource.title}</div>
                                    <div class="text-muted small">${resource.fileName}</div>
                                </div>
                            </div>
                        </td>
                        <td>
                            <c:if test="${not empty resource.description}">
                                ${resource.description}
                            </c:if>
                            <c:if test="${empty resource.description}">
                                <span class="text-muted">-</span>
                            </c:if>
                        </td>
                        <td>
                            <span class="badge bg-secondary">${resource.fileSizeFormatted}</span>
                        </td>
                        <td class="text-muted small">
                            <c:if test="${not empty resource.createdAt}">
                                ${resource.createdAt}
                            </c:if>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/resource?action=download&id=${resource.id}" 
                               class="btn btn-sm btn-outline-primary">
                                <i class="bi bi-download me-1"></i>下载
                            </a>
                            <c:if test="${user.isTeacher() && resource.teacherId == user.id}">
                                <a href="${pageContext.request.contextPath}/resource?action=delete&id=${resource.id}" 
                                   class="btn btn-sm btn-outline-danger"
                                   onclick="return confirm('确定要删除这个资源吗？');">
                                    <i class="bi bi-trash me-1"></i>删除
                                </a>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</c:if>
