package com.tutor.servlet;

import com.tutor.dao.CourseDAO;
import com.tutor.dao.PostDAO;
import com.tutor.dao.ReplyDAO;
import com.tutor.model.Course;
import com.tutor.model.Post;
import com.tutor.model.Reply;
import com.tutor.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/post")
public class PostServlet extends HttpServlet {
    
    private PostDAO postDAO;
    private ReplyDAO replyDAO;
    private CourseDAO courseDAO;
    
    @Override
    public void init() {
        postDAO = new PostDAO();
        replyDAO = new ReplyDAO();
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
                viewPost(request, response);
                break;
            case "create":
                showCreateForm(request, response);
                break;
            default:
                listPosts(request, response);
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
        String action = request.getParameter("action");
        
        if ("reply".equals(action)) {
            addReply(request, response);
            return;
        }
        
        if ("blockReply".equals(action)) {
            blockReply(request, response);
            return;
        }
        
        if ("unblockReply".equals(action)) {
            unblockReply(request, response);
            return;
        }
        
        if ("block".equals(action)) {
            blockPost(request, response);
            return;
        }
        
        if ("unblock".equals(action)) {
            unblockPost(request, response);
            return;
        }
        
        if (user.getIsMuted()) {
            request.setAttribute("error", "您已被禁言，无法发布新帖子");
            listPosts(request, response);
            return;
        }
        
        String title = request.getParameter("title");
        String content = request.getParameter("content");
        String courseIdParam = request.getParameter("courseId");
        
        if (title == null || title.trim().isEmpty() || 
            content == null || content.trim().isEmpty() ||
            courseIdParam == null || courseIdParam.trim().isEmpty()) {
            request.setAttribute("error", "请填写标题和内容");
            showCreateForm(request, response);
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
            
            Post post = new Post();
            post.setTitle(title);
            post.setContent(content);
            post.setCourseId(courseId);
            post.setAuthorId(user.getId());
            post.setIsBlocked(false);
            
            boolean success = postDAO.save(post);
            
            if (success) {
                response.sendRedirect(request.getContextPath() + "/post?action=view&id=" + post.getId());
            } else {
                request.setAttribute("error", "发布失败，请稍后重试");
                request.setAttribute("title", title);
                request.setAttribute("content", content);
                request.setAttribute("selectedCourseId", courseId);
                showCreateForm(request, response);
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
        }
    }
    
    private void listPosts(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        String courseIdParam = request.getParameter("courseId");
        
        if (courseIdParam != null && !courseIdParam.trim().isEmpty()) {
            try {
                Integer courseId = Integer.parseInt(courseIdParam);
                Course course = courseDAO.findById(courseId);
                
                if (course != null) {
                    boolean hasAccess = false;
                    if (user.isTeacher()) {
                        hasAccess = course.getTeacherId().equals(user.getId());
                    } else {
                        hasAccess = courseDAO.isStudentEnrolled(user.getId(), courseId);
                    }
                    
                    if (hasAccess) {
                        List<Post> posts = postDAO.findByCourseId(courseId);
                        request.setAttribute("posts", posts);
                        request.setAttribute("course", course);
                        request.getRequestDispatcher("/post_list.jsp").forward(request, response);
                        return;
                    }
                }
            } catch (NumberFormatException ignored) {
            }
        }
        
        List<Post> posts;
        if (user.isTeacher()) {
            posts = postDAO.findByTeacherId(user.getId());
        } else {
            posts = postDAO.findByStudentId(user.getId());
        }
        
        request.setAttribute("posts", posts);
        request.getRequestDispatcher("/post_list.jsp").forward(request, response);
    }
    
    private void viewPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            listPosts(request, response);
            return;
        }
        
        try {
            Integer postId = Integer.parseInt(idParam);
            Post post = postDAO.findById(postId);
            
            if (post == null) {
                listPosts(request, response);
                return;
            }
            
            User user = (User) request.getSession().getAttribute("user");
            Course course = courseDAO.findById(post.getCourseId());
            
            boolean hasAccess = false;
            if (user.isTeacher()) {
                hasAccess = course != null && course.getTeacherId().equals(user.getId());
            } else {
                hasAccess = courseDAO.isStudentEnrolled(user.getId(), post.getCourseId());
            }
            
            if (!hasAccess) {
                listPosts(request, response);
                return;
            }
            
            List<Reply> replies = replyDAO.findByPostId(postId);
            
            request.setAttribute("post", post);
            request.setAttribute("replies", replies);
            request.setAttribute("course", course);
            request.getRequestDispatcher("/post_view.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            listPosts(request, response);
        }
    }
    
    private void showCreateForm(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        
        if (user.getIsMuted()) {
            request.setAttribute("error", "您已被禁言，无法发布新帖子");
            listPosts(request, response);
            return;
        }
        
        List<Course> courses;
        if (user.isTeacher()) {
            courses = courseDAO.findByTeacherId(user.getId());
        } else {
            courses = courseDAO.findByStudentId(user.getId());
        }
        
        request.setAttribute("courses", courses);
        request.getRequestDispatcher("/post_create.jsp").forward(request, response);
    }
    
    private void addReply(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        String postIdParam = request.getParameter("postId");
        String content = request.getParameter("content");
        
        if (postIdParam == null || postIdParam.trim().isEmpty() ||
            content == null || content.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/post");
            return;
        }
        
        if (user.getIsMuted()) {
            request.setAttribute("error", "您已被禁言，无法回复");
            viewPost(request, response);
            return;
        }
        
        try {
            Integer postId = Integer.parseInt(postIdParam);
            Post post = postDAO.findById(postId);
            
            if (post == null) {
                response.sendRedirect(request.getContextPath() + "/post");
                return;
            }
            
            boolean hasAccess = false;
            if (user.isTeacher()) {
                Course course = courseDAO.findById(post.getCourseId());
                hasAccess = course != null && course.getTeacherId().equals(user.getId());
            } else {
                hasAccess = courseDAO.isStudentEnrolled(user.getId(), post.getCourseId());
            }
            
            if (!hasAccess) {
                response.sendRedirect(request.getContextPath() + "/post");
                return;
            }
            
            Reply reply = new Reply();
            reply.setContent(content);
            reply.setPostId(postId);
            reply.setAuthorId(user.getId());
            reply.setIsBlocked(false);
            
            replyDAO.save(reply);
            response.sendRedirect(request.getContextPath() + "/post?action=view&id=" + postId);
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/post");
        }
    }
    
    private void blockPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        if (!user.isTeacher()) {
            response.sendRedirect(request.getContextPath() + "/post");
            return;
        }
        
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/post");
            return;
        }
        
        try {
            Integer postId = Integer.parseInt(idParam);
            Post post = postDAO.findById(postId);
            
            if (post != null) {
                Course course = courseDAO.findById(post.getCourseId());
                if (course != null && course.getTeacherId().equals(user.getId())) {
                    postDAO.setBlocked(postId, true);
                }
            }
            response.sendRedirect(request.getContextPath() + "/post?action=view&id=" + postId);
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/post");
        }
    }
    
    private void unblockPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        if (!user.isTeacher()) {
            response.sendRedirect(request.getContextPath() + "/post");
            return;
        }
        
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/post");
            return;
        }
        
        try {
            Integer postId = Integer.parseInt(idParam);
            Post post = postDAO.findById(postId);
            
            if (post != null) {
                Course course = courseDAO.findById(post.getCourseId());
                if (course != null && course.getTeacherId().equals(user.getId())) {
                    postDAO.setBlocked(postId, false);
                }
            }
            response.sendRedirect(request.getContextPath() + "/post?action=view&id=" + postId);
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/post");
        }
    }
    
    private void blockReply(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        if (!user.isTeacher()) {
            response.sendRedirect(request.getContextPath() + "/post");
            return;
        }
        
        String replyIdParam = request.getParameter("replyId");
        String postIdParam = request.getParameter("postId");
        
        if (replyIdParam == null || replyIdParam.trim().isEmpty() ||
            postIdParam == null || postIdParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/post");
            return;
        }
        
        try {
            Integer replyId = Integer.parseInt(replyIdParam);
            Integer postId = Integer.parseInt(postIdParam);
            
            Post post = postDAO.findById(postId);
            if (post != null) {
                Course course = courseDAO.findById(post.getCourseId());
                if (course != null && course.getTeacherId().equals(user.getId())) {
                    replyDAO.setBlocked(replyId, true);
                }
            }
            response.sendRedirect(request.getContextPath() + "/post?action=view&id=" + postId);
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/post");
        }
    }
    
    private void unblockReply(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");
        if (!user.isTeacher()) {
            response.sendRedirect(request.getContextPath() + "/post");
            return;
        }
        
        String replyIdParam = request.getParameter("replyId");
        String postIdParam = request.getParameter("postId");
        
        if (replyIdParam == null || replyIdParam.trim().isEmpty() ||
            postIdParam == null || postIdParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/post");
            return;
        }
        
        try {
            Integer replyId = Integer.parseInt(replyIdParam);
            Integer postId = Integer.parseInt(postIdParam);
            
            Post post = postDAO.findById(postId);
            if (post != null) {
                Course course = courseDAO.findById(post.getCourseId());
                if (course != null && course.getTeacherId().equals(user.getId())) {
                    replyDAO.setBlocked(replyId, false);
                }
            }
            response.sendRedirect(request.getContextPath() + "/post?action=view&id=" + postId);
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/post");
        }
    }
}
