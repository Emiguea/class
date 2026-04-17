package com.tutor.dao;

import com.tutor.model.Reply;
import com.tutor.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReplyDAO {
    
    public List<Reply> findByPostId(Integer postId) {
        List<Reply> replies = new ArrayList<>();
        String sql = "SELECT r.*, u.name as author_name " +
                     "FROM replies r " +
                     "LEFT JOIN users u ON r.author_id = u.id " +
                     "WHERE r.post_id = ? " +
                     "ORDER BY r.created_at ASC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, postId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                replies.add(mapRowToReply(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return replies;
    }
    
    public boolean save(Reply reply) {
        String sql = "INSERT INTO replies (content, post_id, author_id, is_blocked) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            pstmt.setString(1, reply.getContent());
            pstmt.setInt(2, reply.getPostId());
            pstmt.setInt(3, reply.getAuthorId());
            pstmt.setInt(4, reply.getIsBlocked() != null && reply.getIsBlocked() ? 1 : 0);
            
            int affected = pstmt.executeUpdate();
            if (affected > 0) {
                ResultSet generatedKeys = pstmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    reply.setId(generatedKeys.getInt(1));
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public boolean setBlocked(Integer replyId, boolean blocked) {
        String sql = "UPDATE replies SET is_blocked = ? WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, blocked ? 1 : 0);
            pstmt.setInt(2, replyId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public boolean deleteByPostId(Integer postId) {
        String sql = "DELETE FROM replies WHERE post_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, postId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    private Reply mapRowToReply(ResultSet rs) throws SQLException {
        Reply reply = new Reply();
        reply.setId(rs.getInt("id"));
        reply.setContent(rs.getString("content"));
        reply.setPostId(rs.getInt("post_id"));
        reply.setAuthorId(rs.getInt("author_id"));
        reply.setAuthorName(rs.getString("author_name"));
        reply.setIsBlocked(rs.getInt("is_blocked") == 1);
        String createdAt = rs.getString("created_at");
        if (createdAt != null) {
            reply.setCreatedAt(Timestamp.valueOf(createdAt.replace("T", " ")));
        }
        return reply;
    }
}
