package com.tutor.servlet;

import com.tutor.dao.CourseDAO;
import com.tutor.dao.ResourceDAO;
import com.tutor.model.Course;
import com.tutor.model.Resource;
import com.tutor.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;
import java.nio.file.*;
import java.util.List;
import java.util.UUID;

@WebServlet("/resource")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize = 1024 * 1024 * 50,
    maxRequestSize = 1024 * 1024 * 100
)
public class ResourceServlet extends HttpServlet {
    
    private ResourceDAO resourceDAO;
    private CourseDAO courseDAO;
    private String uploadPath;
    
    @Override
    public void init() {
        resourceDAO = new ResourceDAO();
        courseDAO = new CourseDAO();
        uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }
        
        switch (action) {
            case "download":
                downloadResource(request, response);
                break;
            case "delete":
                deleteResource(request, response);
                break;
            case "upload":
                showUploadForm(request, response);
                break;
            default:
                listResources(request, response);
                break;
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        if (!user.isTeacher()) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }
        
        Part filePart = request.getPart("file");
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String courseIdParam = request.getParameter("courseId");
        
        if (title == null || title.trim().isEmpty() || 
            filePart == null || filePart.getSize() == 0 ||
            courseIdParam == null || courseIdParam.trim().isEmpty()) {
            request.setAttribute("error", "请填写标题并选择文件");
            showUploadForm(request, response);
            return;
        }
        
        try {
            Integer courseId = Integer.parseInt(courseIdParam);
            Course course = courseDAO.findById(courseId);
            
            if (course == null || !course.getTeacherId().equals(user.getId())) {
                response.sendRedirect(request.getContextPath() + "/dashboard");
                return;
            }
            
            String originalFileName = getFileName(filePart);
            String fileExtension = "";
            int lastDotIndex = originalFileName.lastIndexOf('.');
            if (lastDotIndex > 0) {
                fileExtension = originalFileName.substring(lastDotIndex);
            }
            String storedFileName = UUID.randomUUID().toString() + fileExtension;
            
            String filePath = uploadPath + File.separator + storedFileName;
            filePart.write(filePath);
            
            Resource resource = new Resource();
            resource.setTitle(title);
            resource.setDescription(description);
            resource.setFileName(originalFileName);
            resource.setFilePath(storedFileName);
            resource.setFileSize(filePart.getSize());
            resource.setCourseId(courseId);
            resource.setTeacherId(user.getId());
            
            boolean success = resourceDAO.save(resource);
            
            if (success) {
                response.sendRedirect(request.getContextPath() + "/course?action=view&id=" + courseId);
            } else {
                Files.deleteIfExists(Paths.get(filePath));
                request.setAttribute("error", "上传失败，请稍后重试");
                showUploadForm(request, response);
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
        }
    }
    
    private void listResources(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        String courseIdParam = request.getParameter("courseId");
        
        if (courseIdParam == null || courseIdParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }
        
        try {
            Integer courseId = Integer.parseInt(courseIdParam);
            Course course = courseDAO.findById(courseId);
            
            if (course == null) {
                response.sendRedirect(request.getContextPath() + "/dashboard");
                return;
            }
            
            boolean hasAccess = false;
            if (user.isTeacher()) {
                hasAccess = course.getTeacherId().equals(user.getId());
            } else {
                hasAccess = courseDAO.isStudentEnrolled(user.getId(), courseId);
            }
            
            if (!hasAccess) {
                response.sendRedirect(request.getContextPath() + "/dashboard");
                return;
            }
            
            List<Resource> resources = resourceDAO.findByCourseId(courseId);
            request.setAttribute("resources", resources);
            request.setAttribute("course", course);
            request.getRequestDispatcher("/resource_list.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
        }
    }
    
    private void showUploadForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        if (!user.isTeacher()) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }
        
        String courseIdParam = request.getParameter("courseId");
        if (courseIdParam == null || courseIdParam.trim().isEmpty()) {
            List<Course> courses = courseDAO.findByTeacherId(user.getId());
            request.setAttribute("courses", courses);
            request.getRequestDispatcher("/resource_upload.jsp").forward(request, response);
            return;
        }
        
        try {
            Integer courseId = Integer.parseInt(courseIdParam);
            Course course = courseDAO.findById(courseId);
            
            if (course == null || !course.getTeacherId().equals(user.getId())) {
                response.sendRedirect(request.getContextPath() + "/dashboard");
                return;
            }
            
            request.setAttribute("selectedCourseId", courseId);
            request.setAttribute("course", course);
            request.getRequestDispatcher("/resource_upload.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
        }
    }
    
    private void downloadResource(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        String idParam = request.getParameter("id");
        
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }
        
        try {
            Integer resourceId = Integer.parseInt(idParam);
            Resource resource = resourceDAO.findById(resourceId);
            
            if (resource == null) {
                response.sendRedirect(request.getContextPath() + "/dashboard");
                return;
            }
            
            boolean hasAccess = false;
            if (user.isTeacher()) {
                hasAccess = resource.getTeacherId().equals(user.getId());
            } else {
                hasAccess = courseDAO.isStudentEnrolled(user.getId(), resource.getCourseId());
            }
            
            if (!hasAccess) {
                response.sendRedirect(request.getContextPath() + "/dashboard");
                return;
            }
            
            String filePath = uploadPath + File.separator + resource.getFilePath();
            File file = new File(filePath);
            
            if (!file.exists()) {
                response.sendRedirect(request.getContextPath() + "/dashboard");
                return;
            }
            
            response.setContentType("application/octet-stream");
            response.setContentLength((int) file.length());
            response.setHeader("Content-Disposition", 
                "attachment; filename=\"" + new String(resource.getFileName().getBytes("UTF-8"), "ISO-8859-1") + "\"");
            
            try (FileInputStream in = new FileInputStream(file);
                 OutputStream out = response.getOutputStream()) {
                byte[] buffer = new byte[4096];
                int bytesRead;
                while ((bytesRead = in.read(buffer)) != -1) {
                    out.write(buffer, 0, bytesRead);
                }
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
        }
    }
    
    private void deleteResource(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        if (!user.isTeacher()) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }
        
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }
        
        try {
            Integer resourceId = Integer.parseInt(idParam);
            Resource resource = resourceDAO.findById(resourceId);
            
            if (resource == null || !resource.getTeacherId().equals(user.getId())) {
                response.sendRedirect(request.getContextPath() + "/dashboard");
                return;
            }
            
            Integer courseId = resource.getCourseId();
            
            String filePath = uploadPath + File.separator + resource.getFilePath();
            Files.deleteIfExists(Paths.get(filePath));
            
            resourceDAO.delete(resourceId);
            response.sendRedirect(request.getContextPath() + "/course?action=view&id=" + courseId);
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
        }
    }
    
    private String getFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        String[] parts = contentDisposition.split(";");
        for (String partStr : parts) {
            if (partStr.trim().startsWith("filename")) {
                return partStr.substring(partStr.indexOf('=') + 1).trim().replace("\"", "");
            }
        }
        return "unknown";
    }
}
