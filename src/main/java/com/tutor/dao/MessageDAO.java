package com.tutor.dao;

import com.tutor.model.Message;
import com.tutor.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MessageDAO {
    
    public Message findById(Integer id) {
        String sql = "SELECT m.*, s.name as sender_name, r.name as receiver_name " +
                     "FROM messages m " +
                     "LEFT JOIN users s ON m.sender_id = s.id " +
                     "LEFT JOIN users r ON m.receiver_id = r.id " +
                     "WHERE m.id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return mapRowToMessage(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public List<Message> findByReceiverId(Integer receiverId) {
        List<Message> messages = new ArrayList<>();
        String sql = "SELECT m.*, s.name as sender_name, r.name as receiver_name " +
                     "FROM messages m " +
                     "LEFT JOIN users s ON m.sender_id = s.id " +
                     "LEFT JOIN users r ON m.receiver_id = r.id " +
                     "WHERE m.receiver_id = ? " +
                     "ORDER BY m.created_at DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, receiverId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                messages.add(mapRowToMessage(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return messages;
    }
    
    public List<Message> findBySenderId(Integer senderId) {
        List<Message> messages = new ArrayList<>();
        String sql = "SELECT m.*, s.name as sender_name, r.name as receiver_name " +
                     "FROM messages m " +
                     "LEFT JOIN users s ON m.sender_id = s.id " +
                     "LEFT JOIN users r ON m.receiver_id = r.id " +
                     "WHERE m.sender_id = ? " +
                     "ORDER BY m.created_at DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, senderId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                messages.add(mapRowToMessage(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return messages;
    }
    
    public boolean save(Message message) {
        String sql = "INSERT INTO messages (subject, content, sender_id, receiver_id, is_read) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            pstmt.setString(1, message.getSubject());
            pstmt.setString(2, message.getContent());
            pstmt.setInt(3, message.getSenderId());
            pstmt.setInt(4, message.getReceiverId());
            pstmt.setInt(5, message.getIsRead() != null && message.getIsRead() ? 1 : 0);
            
            int affected = pstmt.executeUpdate();
            if (affected > 0) {
                ResultSet generatedKeys = pstmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    message.setId(generatedKeys.getInt(1));
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public boolean markAsRead(Integer id) {
        String sql = "UPDATE messages SET is_read = 1 WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public int getUnreadCount(Integer receiverId) {
        String sql = "SELECT COUNT(*) FROM messages WHERE receiver_id = ? AND is_read = 0";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, receiverId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    private Message mapRowToMessage(ResultSet rs) throws SQLException {
        Message message = new Message();
        message.setId(rs.getInt("id"));
        message.setSubject(rs.getString("subject"));
        message.setContent(rs.getString("content"));
        message.setSenderId(rs.getInt("sender_id"));
        message.setSenderName(rs.getString("sender_name"));
        message.setReceiverId(rs.getInt("receiver_id"));
        message.setReceiverName(rs.getString("receiver_name"));
        message.setIsRead(rs.getInt("is_read") == 1);
        String createdAt = rs.getString("created_at");
        if (createdAt != null) {
            message.setCreatedAt(Timestamp.valueOf(createdAt.replace("T", " ")));
        }
        return message;
    }
}
