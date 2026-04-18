package com.tutor.servlet;

import com.tutor.dao.UserDAO;
import com.tutor.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/student")
public class StudentManageServlet extends HttpServlet {
    
    private UserDAO userDAO;
    
    @Override
    public void init() {
        userDAO = new UserDAO();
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
        if (!user.isTeacher()) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }
        
        listStudents(request, response);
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
        
        String action = request.getParameter("action");
        
        if ("mute".equals(action)) {
            toggleMute(request, response, true);
        } else if ("unmute".equals(action)) {
            toggleMute(request, response, false);
        } else {
            listStudents(request, response);
        }
    }
    
    private void listStudents(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<User> students = userDAO.findAllStudents();
        request.setAttribute("students", students);
        request.getRequestDispatcher("/student_list.jsp").forward(request, response);
    }
    
    private void toggleMute(HttpServletRequest request, HttpServletResponse response, boolean isMuted) 
            throws ServletException, IOException {
        String studentIdParam = request.getParameter("id");
        if (studentIdParam == null || studentIdParam.trim().isEmpty()) {
            listStudents(request, response);
            return;
        }
        
        try {
            Integer studentId = Integer.parseInt(studentIdParam);
            User student = userDAO.findById(studentId);
            
            if (student != null && student.isStudent()) {
                userDAO.setMuted(studentId, isMuted);
            }
            response.sendRedirect(request.getContextPath() + "/student");
            
        } catch (NumberFormatException e) {
            listStudents(request, response);
        }
    }
}
