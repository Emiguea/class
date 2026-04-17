package com.tutor.servlet;

import com.tutor.dao.CourseDAO;
import com.tutor.dao.MessageDAO;
import com.tutor.dao.UserDAO;
import com.tutor.model.Course;
import com.tutor.model.Message;
import com.tutor.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/message")
public class MessageServlet extends HttpServlet {
    
    private MessageDAO messageDAO;
    private UserDAO userDAO;
    private CourseDAO courseDAO;
    
    @Override
    public void init() {
        messageDAO = new MessageDAO();
        userDAO = new UserDAO();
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
            action = "inbox";
        }
        
        switch (action) {
            case "view":
                viewMessage(request, response);
                break;
            case "compose":
                showComposeForm(request, response);
                break;
            case "sent":
                listSentMessages(request, response);
                break;
            default:
                listInboxMessages(request, response);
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
        
        String receiverIdParam = request.getParameter("receiverId");
        String subject = request.getParameter("subject");
        String content = request.getParameter("content");
        
        if (receiverIdParam == null || receiverIdParam.trim().isEmpty() ||
            subject == null || subject.trim().isEmpty() ||
            content == null || content.trim().isEmpty()) {
            request.setAttribute("error", "请填写所有必填项");
            request.setAttribute("subject", subject);
            request.setAttribute("content", content);
            showComposeForm(request, response);
            return;
        }
        
        try {
            Integer receiverId = Integer.parseInt(receiverIdParam);
            User receiver = userDAO.findById(receiverId);
            
            if (receiver == null) {
                request.setAttribute("error", "收件人不存在");
                showComposeForm(request, response);
                return;
            }
            
            Message message = new Message();
            message.setSubject(subject);
            message.setContent(content);
            message.setSenderId(user.getId());
            message.setReceiverId(receiverId);
            message.setIsRead(false);
            
            boolean success = messageDAO.save(message);
            
            if (success) {
                response.sendRedirect(request.getContextPath() + "/message?action=sent");
            } else {
                request.setAttribute("error", "发送失败，请稍后重试");
                request.setAttribute("subject", subject);
                request.setAttribute("content", content);
                request.setAttribute("selectedReceiverId", receiverId);
                showComposeForm(request, response);
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "收件人无效");
            showComposeForm(request, response);
        }
    }
    
    private void listInboxMessages(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        List<Message> messages = messageDAO.findByReceiverId(user.getId());
        int unreadCount = messageDAO.getUnreadCount(user.getId());
        
        request.setAttribute("messages", messages);
        request.setAttribute("unreadCount", unreadCount);
        request.setAttribute("currentFolder", "inbox");
        request.getRequestDispatcher("/message_list.jsp").forward(request, response);
    }
    
    private void listSentMessages(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        List<Message> messages = messageDAO.findBySenderId(user.getId());
        
        request.setAttribute("messages", messages);
        request.setAttribute("currentFolder", "sent");
        request.getRequestDispatcher("/message_list.jsp").forward(request, response);
    }
    
    private void viewMessage(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        String idParam = request.getParameter("id");
        
        if (idParam == null || idParam.trim().isEmpty()) {
            listInboxMessages(request, response);
            return;
        }
        
        try {
            Integer messageId = Integer.parseInt(idParam);
            Message message = messageDAO.findById(messageId);
            
            if (message == null) {
                listInboxMessages(request, response);
                return;
            }
            
            if (!message.getSenderId().equals(user.getId()) && 
                !message.getReceiverId().equals(user.getId())) {
                listInboxMessages(request, response);
                return;
            }
            
            if (message.getReceiverId().equals(user.getId()) && !message.getIsRead()) {
                messageDAO.markAsRead(messageId);
                message.setIsRead(true);
            }
            
            request.setAttribute("message", message);
            request.getRequestDispatcher("/message_view.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            listInboxMessages(request, response);
        }
    }
    
    private void showComposeForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        String replyToIdParam = request.getParameter("replyTo");
        if (replyToIdParam != null && !replyToIdParam.trim().isEmpty()) {
            try {
                Integer replyToId = Integer.parseInt(replyToIdParam);
                Message originalMessage = messageDAO.findById(replyToId);
                
                if (originalMessage != null) {
                    if (originalMessage.getSenderId().equals(user.getId())) {
                        request.setAttribute("selectedReceiverId", originalMessage.getReceiverId());
                    } else {
                        request.setAttribute("selectedReceiverId", originalMessage.getSenderId());
                    }
                    
                    String subject = originalMessage.getSubject();
                    if (!subject.startsWith("Re: ")) {
                        subject = "Re: " + subject;
                    }
                    request.setAttribute("subject", subject);
                    
                    String replyContent = "\n\n--- 原消息 ---\n" + 
                        "发件人: " + originalMessage.getSenderName() + "\n" +
                        "时间: " + originalMessage.getCreatedAt() + "\n" +
                        "主题: " + originalMessage.getSubject() + "\n\n" +
                        originalMessage.getContent();
                    request.setAttribute("content", replyContent);
                }
            } catch (NumberFormatException ignored) {
            }
        }
        
        List<User> recipients;
        if (user.isTeacher()) {
            recipients = userDAO.findAllStudents();
            List<Course> courses = courseDAO.findByTeacherId(user.getId());
            request.setAttribute("courses", courses);
        } else {
            List<Course> enrolledCourses = courseDAO.findByStudentId(user.getId());
            recipients = java.util.stream.Stream.concat(
                enrolledCourses.stream()
                    .map(c -> {
                        User u = new User();
                        u.setId(c.getTeacherId());
                        u.setName(c.getTeacherName());
                        u.setRole("teacher");
                        return u;
                    })
                    .distinct(),
                userDAO.findAllStudents().stream()
                    .filter(s -> !s.getId().equals(user.getId()))
            ).distinct().collect(java.util.stream.Collectors.toList());
        }
        
        request.setAttribute("recipients", recipients);
        request.getRequestDispatcher("/message_compose.jsp").forward(request, response);
    }
}
