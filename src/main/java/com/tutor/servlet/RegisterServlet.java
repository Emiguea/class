package com.tutor.servlet;

import com.tutor.dao.UserDAO;
import com.tutor.model.User;
import com.tutor.util.PasswordUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    
    private UserDAO userDAO;
    
    @Override
    public void init() {
        userDAO = new UserDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String role = request.getParameter("role");
        
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            name == null || name.trim().isEmpty() ||
            role == null || role.trim().isEmpty()) {
            request.setAttribute("error", "请填写所有必填项");
            setFormAttributes(request, username, name, email, role);
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        
        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "两次输入的密码不一致");
            setFormAttributes(request, username, name, email, role);
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        
        if (password.length() < 6) {
            request.setAttribute("error", "密码长度不能少于6位");
            setFormAttributes(request, username, name, email, role);
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        
        User existingUser = userDAO.findByUsername(username);
        if (existingUser != null) {
            request.setAttribute("error", "用户名已存在，请选择其他用户名");
            setFormAttributes(request, username, name, email, role);
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }
        
        User user = new User();
        user.setUsername(username);
        user.setPassword(PasswordUtil.md5(password));
        user.setName(name);
        user.setEmail(email);
        user.setRole(role);
        user.setIsMuted(false);
        
        boolean success = userDAO.save(user);
        
        if (success) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            session.setMaxInactiveInterval(30 * 60);
            
            response.sendRedirect(request.getContextPath() + "/dashboard");
        } else {
            request.setAttribute("error", "注册失败，请稍后重试");
            setFormAttributes(request, username, name, email, role);
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }
    
    private void setFormAttributes(HttpServletRequest request, String username, 
                                     String name, String email, String role) {
        request.setAttribute("username", username);
        request.setAttribute("name", name);
        request.setAttribute("email", email);
        request.setAttribute("role", role);
    }
}
