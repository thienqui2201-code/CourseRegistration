package com.demo.dangkytinchi.dao;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

@Repository
public class RegistrationRepository {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    public boolean isRegistered(String username, Integer scheduleId) {
        String sql = "SELECT COUNT(*) FROM registrations WHERE username = ? AND schedule_id = ? AND status = 1";
        Integer count = jdbcTemplate.queryForObject(sql, Integer.class, username, scheduleId);
        return count != null && count > 0;
    }

    @Transactional
    public boolean registerCourse(String username, Integer scheduleId) {
        String insertSql = "INSERT INTO registrations (schedule_id, username, status) VALUES (?, ?, 1)";
        int rowsInserted = jdbcTemplate.update(insertSql, scheduleId, username);

        if (rowsInserted > 0) {
            String updateScheduleSql = "UPDATE schedules SET current_students = current_students + 1 WHERE id = ?";
            jdbcTemplate.update(updateScheduleSql, scheduleId);
            return true;
        }
        return false;
    }
    
    @Transactional
    public boolean cancelRegistration(String username, Integer scheduleId) {
        String updateRegSql = "UPDATE registrations SET status = 0 WHERE username = ? AND schedule_id = ? AND status = 1";
        int rowsUpdated = jdbcTemplate.update(updateRegSql, username, scheduleId);
        
        if (rowsUpdated > 0) {
            String updateScheduleSql = "UPDATE schedules SET current_students = current_students - 1 WHERE id = ? AND current_students > 0";
            jdbcTemplate.update(updateScheduleSql, scheduleId);
            return true;
        }
        return false;
    }
}