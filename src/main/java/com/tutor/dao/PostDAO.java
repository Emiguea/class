package com.tutor.dao;

import com.tutor.model.Post;
import com.tutor.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PostDAO {
    
    public Post findById(Integer id) {
        String sql = "SELECT p.*, c.name as course_name, u.name as author_name, " +
                     "(SELECT COUNT(*) FROM replies WHERE post_id = p.id) as reply_count " +
                     "FROM posts p " +
                     "LEFT JOIN courses c ON p.course_id = c.id " +
                     "LEFT JOIN users u ON p.author_id = u.id " +
                     "WHERE p.id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return mapRowToPost(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public List<Post> findByCourseId(Integer courseId) {
        List<Post> posts = new ArrayList<>();
        String sql = "SELECT p.*, c.name as course_name, u.name as author_name, " +
                     "(SELECT COUNT(*) FROM replies WHERE post_id = p.id) as reply_count " +
                     "FROM posts p " +
                     "LEFT JOIN courses c ON p.course_id = c.id " +
                     "LEFT JOIN users u ON p.author_id = u.id " +
                     "WHERE p.course_id = ? " +
                     "ORDER BY p.created_at DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, courseId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                posts.add(mapRowToPost(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return posts;
    }
    
    public List<Post> findByStudentId(Integer studentId) {
        List<Post> posts = new ArrayList<>();
        String sql = "SELECT p.*, c.name as course_name, u.name as author_name, " +
                     "(SELECT COUNT(*) FROM replies WHERE post_id = p.id) as reply_count " +
                     "FROM posts p " +
                     "LEFT JOIN courses c ON p.course_id = c.id " +
                     "LEFT JOIN users u ON p.author_id = u.id " +
                     "INNER JOIN student_courses sc ON p.course_id = sc.course_id " +
                     "WHERE sc.student_id = ? " +
                     "ORDER BY p.created_at DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, studentId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                posts.add(mapRowToPost(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return posts;
    }
    
    public List<Post> findByTeacherId(Integer teacherId) {
        List<Post> posts = new ArrayList<>();
        String sql = "SELECT p.*, c.name as course_name, u.name as author_name, " +
                     "(SELECT COUNT(*) FROM replies WHERE post_id = p.id) as reply_count " +
                     "FROM posts p " +
                     "LEFT JOIN courses c ON p.course_id = c.id " +
                     "LEFT JOIN users u ON p.author_id = u.id " +
                     "WHERE c.teacher_id = ? " +
                     "ORDER BY p.created_at DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, teacherId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                posts.add(mapRowToPost(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return posts;
    }
    
    public boolean save(Post post) {
        String sql = "INSERT INTO posts (title, content, course_id, author_id, is_blocked) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            pstmt.setString(1, post.getTitle());
            pstmt.setString(2, post.getContent());
            pstmt.setInt(3, post.getCourseId());
            pstmt.setInt(4, post.getAuthorId());
            pstmt.setInt(5, post.getIsBlocked() != null && post.getIsBlocked() ? 1 : 0);
            
            int affected = pstmt.executeUpdate();
            if (affected > 0) {
                ResultSet generatedKeys = pstmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    post.setId(generatedKeys.getInt(1));
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public boolean update(Post post) {
        String sql = "UPDATE posts SET title = ?, content = ?, is_blocked = ?, updated_at = CURRENT_TIMESTAMP WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, post.getTitle());
            pstmt.setString(2, post.getContent());
            pstmt.setInt(3, post.getIsBlocked() != null && post.getIsBlocked() ? 1 : 0);
            pstmt.setInt(4, post.getId());
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public boolean setBlocked(Integer postId, boolean blocked) {
        String sql = "UPDATE posts SET is_blocked = ? WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, blocked ? 1 : 0);
            pstmt.setInt(2, postId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    private Post mapRowToPost(ResultSet rs) throws SQLException {
        Post post = new Post();
        post.setId(rs.getInt("id"));
        post.setTitle(rs.getString("title"));
        post.setContent(rs.getString("content"));
        post.setCourseId(rs.getInt("course_id"));
        post.setCourseName(rs.getString("course_name"));
        post.setAuthorId(rs.getInt("author_id"));
        post.setAuthorName(rs.getString("author_name"));
        post.setIsBlocked(rs.getInt("is_blocked") == 1);
        post.setReplyCount(rs.getInt("reply_count"));
        String createdAt = rs.getString("created_at");
        if (createdAt != null) {
            post.setCreatedAt(Timestamp.valueOf(createdAt.replace("T", " ")));
        }
        String updatedAt = rs.getString("updated_at");
        if (updatedAt != null) {
            post.setUpdatedAt(Timestamp.valueOf(updatedAt.replace("T", " ")));
        }
        return post;
    }
}
