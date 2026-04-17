<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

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
                    <c:set var="lowerFileName" value="${fn:toLowerCase(resource.fileName)}" />
                    <tr>
                        <td>
                            <div class="d-flex align-items-center">
                                <c:choose>
                                    <c:when test="${fn:endsWith(lowerFileName, '.pdf')}">
                                        <i class="bi bi-file-pdf text-danger me-2" style="font-size: 1.25rem;"></i>
                                    </c:when>
                                    <c:when test="${fn:endsWith(lowerFileName, '.doc') || fn:endsWith(lowerFileName, '.docx')}">
                                        <i class="bi bi-file-word text-primary me-2" style="font-size: 1.25rem;"></i>
                                    </c:when>
                                    <c:when test="${fn:endsWith(lowerFileName, '.xls') || fn:endsWith(lowerFileName, '.xlsx')}">
                                        <i class="bi bi-file-excel text-success me-2" style="font-size: 1.25rem;"></i>
                                    </c:when>
                                    <c:when test="${fn:endsWith(lowerFileName, '.ppt') || fn:endsWith(lowerFileName, '.pptx')}">
                                        <i class="bi bi-file-ppt text-warning me-2" style="font-size: 1.25rem;"></i>
                                    </c:when>
                                    <c:when test="${fn:endsWith(lowerFileName, '.zip') || fn:endsWith(lowerFileName, '.rar') || fn:endsWith(lowerFileName, '.7z')}">
                                        <i class="bi bi-file-zip text-secondary me-2" style="font-size: 1.25rem;"></i>
                                    </c:when>
                                    <c:when test="${fn:endsWith(lowerFileName, '.jpg') || fn:endsWith(lowerFileName, '.jpeg') || fn:endsWith(lowerFileName, '.png') || fn:endsWith(lowerFileName, '.gif') || fn:endsWith(lowerFileName, '.bmp')}">
                                        <i class="bi bi-file-image text-info me-2" style="font-size: 1.25rem;"></i>
                                    </c:when>
                                    <c:when test="${fn:endsWith(lowerFileName, '.txt')}">
                                        <i class="bi bi-file-text text-secondary me-2" style="font-size: 1.25rem;"></i>
                                    </c:when>
                                    <c:otherwise>
                                        <i class="bi bi-file-earmark text-secondary me-2" style="font-size: 1.25rem;"></i>
                                    </c:otherwise>
                                </c:choose>
                                <div>
                                    <div class="fw-bold">
                                        <c:out value="${resource.title}" escapeXml="true" />
                                    </div>
                                    <div class="text-muted small">
                                        <c:out value="${resource.fileName}" escapeXml="true" />
                                    </div>
                                </div>
                            </div>
                        </td>
                        <td>
                            <c:if test="${not empty resource.description}">
                                <c:out value="${resource.description}" escapeXml="true" />
                            </c:if>
                            <c:if test="${empty resource.description}">
                                <span class="text-muted">-</span>
                            </c:if>
                        </td>
                        <td>
                            <span class="badge bg-secondary">
                                <c:out value="${resource.fileSizeFormatted}" escapeXml="true" />
                            </span>
                        </td>
                        <td class="text-muted small">
                            <c:if test="${not empty resource.createdAt}">
                                <fmt:formatDate value="${resource.createdAt}" pattern="yyyy-MM-dd HH:mm" />
                            </c:if>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/resource?action=download&id=${resource.id}" 
                               class="btn btn-sm btn-outline-primary">
                                <i class="bi bi-download me-1"></i>下载
                            </a>
                            <c:if test="${user.isTeacher() && resource.teacherId == user.id}">
                                <a href="${pageContext.request.contextPath}/resource?action=delete&id=${resource.id}" 
                                   class="btn btn-sm btn-outline-danger ms-1"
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
