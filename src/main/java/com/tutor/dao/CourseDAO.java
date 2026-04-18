package com.tutor.dao;

import com.tutor.model.Course;
import com.tutor.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CourseDAO {
    
    public Course findById(Integer id) {
        String sql = "SELECT c.*, u.name as teacher_name, " +
                     "(SELECT COUNT(*) FROM student_courses WHERE course_id = c.id) as student_count " +
                     "FROM courses c " +
                     "LEFT JOIN users u ON c.teacher_id = u.id " +
                     "WHERE c.id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return mapRowToCourse(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    public List<Course> findAll() {
        List<Course> courses = new ArrayList<>();
        String sql = "SELECT c.*, u.name as teacher_name, " +
                     "(SELECT COUNT(*) FROM student_courses WHERE course_id = c.id) as student_count " +
                     "FROM courses c " +
                     "LEFT JOIN users u ON c.teacher_id = u.id " +
                     "ORDER BY c.created_at DESC";
        try (Connection conn = DBUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                courses.add(mapRowToCourse(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return courses;
    }
    
    public List<Course> findByTeacherId(Integer teacherId) {
        List<Course> courses = new ArrayList<>();
        String sql = "SELECT c.*, u.name as teacher_name, " +
                     "(SELECT COUNT(*) FROM student_courses WHERE course_id = c.id) as student_count " +
                     "FROM courses c " +
                     "LEFT JOIN users u ON c.teacher_id = u.id " +
                     "WHERE c.teacher_id = ? " +
                     "ORDER BY c.created_at DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, teacherId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                courses.add(mapRowToCourse(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return courses;
    }
    
    public List<Course> findByStudentId(Integer studentId) {
        List<Course> courses = new ArrayList<>();
        String sql = "SELECT c.*, u.name as teacher_name, " +
                     "(SELECT COUNT(*) FROM student_courses WHERE course_id = c.id) as student_count " +
                     "FROM courses c " +
                     "LEFT JOIN users u ON c.teacher_id = u.id " +
                     "INNER JOIN student_courses sc ON c.id = sc.course_id " +
                     "WHERE sc.student_id = ? " +
                     "ORDER BY c.created_at DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, studentId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                courses.add(mapRowToCourse(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return courses;
    }
    
    public List<Course> findAvailableForStudent(Integer studentId) {
        List<Course> courses = new ArrayList<>();
        String sql = "SELECT c.*, u.name as teacher_name, " +
                     "(SELECT COUNT(*) FROM student_courses WHERE course_id = c.id) as student_count " +
                     "FROM courses c " +
                     "LEFT JOIN users u ON c.teacher_id = u.id " +
                     "WHERE c.id NOT IN (SELECT course_id FROM student_courses WHERE student_id = ?) " +
                     "ORDER BY c.created_at DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, studentId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                courses.add(mapRowToCourse(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return courses;
    }
    
    public boolean save(Course course) {
        String sql = "INSERT INTO courses (name, description, teacher_id) VALUES (?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            pstmt.setString(1, course.getName());
            pstmt.setString(2, course.getDescription());
            pstmt.setInt(3, course.getTeacherId());
            
            int affected = pstmt.executeUpdate();
            if (affected > 0) {
                ResultSet generatedKeys = pstmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    course.setId(generatedKeys.getInt(1));
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public boolean enrollStudent(Integer studentId, Integer courseId) {
        String sql = "INSERT INTO student_courses (student_id, course_id) VALUES (?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, studentId);
            pstmt.setInt(2, courseId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public boolean isStudentEnrolled(Integer studentId, Integer courseId) {
        String sql = "SELECT * FROM student_courses WHERE student_id = ? AND course_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, studentId);
            pstmt.setInt(2, courseId);
            ResultSet rs = pstmt.executeQuery();
            return rs.next();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    private Course mapRowToCourse(ResultSet rs) throws SQLException {
        Course course = new Course();
        course.setId(rs.getInt("id"));
        course.setName(rs.getString("name"));
        course.setDescription(rs.getString("description"));
        course.setTeacherId(rs.getInt("teacher_id"));
        course.setTeacherName(rs.getString("teacher_name"));
        course.setStudentCount(rs.getInt("student_count"));
        String createdAt = rs.getString("created_at");
        if (createdAt != null) {
            course.setCreatedAt(Timestamp.valueOf(createdAt.replace("T", " ")));
        }
        return course;
    }
}
