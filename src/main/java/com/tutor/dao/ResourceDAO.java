package com.tutor.dao;

import com.tutor.model.Resource;
import com.tutor.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ResourceDAO {
    
    public Resource findById(Integer id) {
        String sql = "SELECT r.*, c.name as course_name, u.name as teacher_name " +
                     "FROM resources r " +
                     "LEFT JOIN courses c ON r.course_id = c.id " +
                     "LEFT JOIN users u ON r.teacher_id = u.id " +
                     "WHERE r.id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return mapRowToResource(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public List<Resource> findByCourseId(Integer courseId) {
        List<Resource> resources = new ArrayList<>();
        String sql = "SELECT r.*, c.name as course_name, u.name as teacher_name " +
                     "FROM resources r " +
                     "LEFT JOIN courses c ON r.course_id = c.id " +
                     "LEFT JOIN users u ON r.teacher_id = u.id " +
                     "WHERE r.course_id = ? " +
                     "ORDER BY r.created_at DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, courseId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                resources.add(mapRowToResource(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return resources;
    }
    
    public List<Resource> findByTeacherId(Integer teacherId) {
        List<Resource> resources = new ArrayList<>();
        String sql = "SELECT r.*, c.name as course_name, u.name as teacher_name " +
                     "FROM resources r " +
                     "LEFT JOIN courses c ON r.course_id = c.id " +
                     "LEFT JOIN users u ON r.teacher_id = u.id " +
                     "WHERE r.teacher_id = ? " +
                     "ORDER BY r.created_at DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, teacherId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                resources.add(mapRowToResource(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return resources;
    }
    
    public boolean save(Resource resource) {
        String sql = "INSERT INTO resources (title, description, file_name, file_path, file_size, course_id, teacher_id) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            pstmt.setString(1, resource.getTitle());
            pstmt.setString(2, resource.getDescription());
            pstmt.setString(3, resource.getFileName());
            pstmt.setString(4, resource.getFilePath());
            pstmt.setLong(5, resource.getFileSize() != null ? resource.getFileSize() : 0);
            pstmt.setInt(6, resource.getCourseId());
            pstmt.setInt(7, resource.getTeacherId());
            
            int affected = pstmt.executeUpdate();
            if (affected > 0) {
                ResultSet generatedKeys = pstmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    resource.setId(generatedKeys.getInt(1));
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public boolean delete(Integer id) {
        String sql = "DELETE FROM resources WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    private Resource mapRowToResource(ResultSet rs) throws SQLException {
        Resource resource = new Resource();
        resource.setId(rs.getInt("id"));
        resource.setTitle(rs.getString("title"));
        resource.setDescription(rs.getString("description"));
        resource.setFileName(rs.getString("file_name"));
        resource.setFilePath(rs.getString("file_path"));
        resource.setFileSize(rs.getLong("file_size"));
        resource.setCourseId(rs.getInt("course_id"));
        resource.setCourseName(rs.getString("course_name"));
        resource.setTeacherId(rs.getInt("teacher_id"));
        resource.setTeacherName(rs.getString("teacher_name"));
        String createdAt = rs.getString("created_at");
        if (createdAt != null) {
            resource.setCreatedAt(Timestamp.valueOf(createdAt.replace("T", " ")));
        }
        return resource;
    }
}
