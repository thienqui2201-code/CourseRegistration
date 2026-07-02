package com.demo.dangkytinchi.dao;

import com.demo.dangkytinchi.model.Subject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class SubjectRepository {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private final RowMapper<Subject> subjectRowMapper = new RowMapper<Subject>() {
        @Override
        public Subject mapRow(ResultSet rs, int rowNum) throws SQLException {
            Subject subject = new Subject();
            subject.setSubjectCode(rs.getString("subject_code"));
            subject.setSubjectName(rs.getString("subject_name"));
            subject.setCredits(rs.getInt("credits"));
            subject.setDepartment(rs.getString("department"));
            subject.setStatus(rs.getInt("status"));
            return subject;
        }
    };

    public List<Subject> findAll() {
        String sql = "SELECT * FROM subjects";
        return jdbcTemplate.query(sql, subjectRowMapper);
    }

    public Subject findByCode(String subjectCode) {
        String sql = "SELECT * FROM subjects WHERE subject_code = ?";
        List<Subject> subjects = jdbcTemplate.query(sql, subjectRowMapper, subjectCode);
        return subjects.isEmpty() ? null : subjects.get(0);
    }

    public int save(Subject subject) {
        String sql = "INSERT INTO subjects (subject_code, subject_name, credits, department, status) VALUES (?, ?, ?, ?, ?)";
        return jdbcTemplate.update(sql, subject.getSubjectCode(), subject.getSubjectName(), subject.getCredits(), subject.getDepartment(), subject.getStatus() != null ? subject.getStatus() : 1);
    }

    public int update(Subject subject) {
        String sql = "UPDATE subjects SET subject_name = ?, credits = ?, department = ?, status = ? WHERE subject_code = ?";
        return jdbcTemplate.update(sql, subject.getSubjectName(), subject.getCredits(), subject.getDepartment(), subject.getStatus(), subject.getSubjectCode());
    }

    public int delete(String subjectCode) {
        String sql = "DELETE FROM subjects WHERE subject_code = ?";
        return jdbcTemplate.update(sql, subjectCode);
    }
}