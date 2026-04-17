package com.tutor.servlet;

import com.tutor.dao.CourseDAO;
import com.tutor.model.Course;
import com.tutor.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/course")
public class CourseServlet extends HttpServlet {
    
    private CourseDAO courseDAO;
    
    @Override
    public void init() {
        courseDAO = new CourseDAO();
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
            case "view":
                viewCourse(request, response);
                break;
            case "create":
                showCreateForm(request, response);
                break;
            case "enroll":
                enrollCourse(request, response);
                break;
            default:
                listCourses(request, response);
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
        
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        
        if (name == null || name.trim().isEmpty()) {
            request.setAttribute("error", "课程名称不能为空");
            request.getRequestDispatcher("/course_create.jsp").forward(request, response);
            return;
        }
        
        Course course = new Course();
        course.setName(name);
        course.setDescription(description);
        course.setTeacherId(user.getId());
        
        boolean success = courseDAO.save(course);
        
        if (success) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
        } else {
            request.setAttribute("error", "创建课程失败，请稍后重试");
            request.setAttribute("name", name);
            request.setAttribute("description", description);
            request.getRequestDispatcher("/course_create.jsp").forward(request, response);
        }
    }
    
    private void listCourses(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        List<Course> courses;
        
        if (user.isTeacher()) {
            courses = courseDAO.findByTeacherId(user.getId());
        } else {
            courses = courseDAO.findByStudentId(user.getId());
        }
        
        request.setAttribute("courses", courses);
        request.getRequestDispatcher("/dashboard").forward(request, response);
    }
    
    private void viewCourse(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }
        
        try {
            Integer courseId = Integer.parseInt(idParam);
            Course course = courseDAO.findById(courseId);
            
            if (course == null) {
                response.sendRedirect(request.getContextPath() + "/dashboard");
                return;
            }
            
            User user = (User) request.getSession().getAttribute("user");
            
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
            
            request.setAttribute("course", course);
            request.getRequestDispatcher("/course_view.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
        }
    }
    
    private void showCreateForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        if (!user.isTeacher()) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }
        request.getRequestDispatcher("/course_create.jsp").forward(request, response);
    }
    
    private void enrollCourse(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        if (!user.isStudent()) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }
        
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }
        
        try {
            Integer courseId = Integer.parseInt(idParam);
            
            if (courseDAO.isStudentEnrolled(user.getId(), courseId)) {
                response.sendRedirect(request.getContextPath() + "/dashboard");
                return;
            }
            
            courseDAO.enrollStudent(user.getId(), courseId);
            response.sendRedirect(request.getContextPath() + "/dashboard");
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
        }
    }
}
