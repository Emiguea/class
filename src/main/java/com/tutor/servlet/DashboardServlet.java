package com.tutor.servlet;

import com.tutor.dao.CourseDAO;
import com.tutor.dao.MessageDAO;
import com.tutor.dao.UserDAO;
import com.tutor.model.Course;
import com.tutor.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    
    private CourseDAO courseDAO;
    private MessageDAO messageDAO;
    
    @Override
    public void init() {
        courseDAO = new CourseDAO();
        messageDAO = new MessageDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        
        int unreadCount = messageDAO.getUnreadCount(user.getId());
        request.setAttribute("unreadMessageCount", unreadCount);
        
        List<Course> courses;
        if (user.isTeacher()) {
            courses = courseDAO.findByTeacherId(user.getId());
            request.setAttribute("courses", courses);
            request.getRequestDispatcher("/dashboard_teacher.jsp").forward(request, response);
        } else {
            courses = courseDAO.findByStudentId(user.getId());
            List<Course> availableCourses = courseDAO.findAvailableForStudent(user.getId());
            request.setAttribute("courses", courses);
            request.setAttribute("availableCourses", availableCourses);
            request.getRequestDispatcher("/dashboard_student.jsp").forward(request, response);
        }
    }
}
