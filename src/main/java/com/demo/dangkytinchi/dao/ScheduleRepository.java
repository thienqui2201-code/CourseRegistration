package com.demo.dangkytinchi.dao;

import com.demo.dangkytinchi.model.Schedule;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class ScheduleRepository {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private final RowMapper<Schedule> scheduleRowMapper = new RowMapper<Schedule>() {
        @Override
        public Schedule mapRow(ResultSet rs, int rowNum) throws SQLException {
            Schedule schedule = new Schedule();
            schedule.setId(rs.getInt("id"));
            schedule.setSubjectCode(rs.getString("subject_code"));
            schedule.setDayOfWeek(rs.getInt("day_of_week"));
            schedule.setSlot(rs.getInt("slot"));
            schedule.setRoom(rs.getString("room"));
            schedule.setLecturer(rs.getString("lecturer"));
            schedule.setMaxStudents(rs.getInt("max_students"));
            schedule.setCurrentStudents(rs.getInt("current_students"));
            schedule.setStartDate(rs.getString("start_date")); 
            schedule.setEndDate(rs.getString("end_date"));   
            schedule.setStatus(rs.getInt("status"));
            try {
                schedule.setSubjectName(rs.getString("subject_name"));
            } catch (SQLException e) {}
            return schedule;
        }
    };

    public List<Schedule> findAllWithSubjectName() {
        String sql = "SELECT s.*, sub.subject_name FROM schedules s INNER JOIN subjects sub ON s.subject_code = sub.subject_code";
        return jdbcTemplate.query(sql, scheduleRowMapper);
    }

    public Schedule findById(Integer id) {
        String sql = "SELECT s.*, sub.subject_name FROM schedules s INNER JOIN subjects sub ON s.subject_code = sub.subject_code WHERE s.id = ?";
        List<Schedule> list = jdbcTemplate.query(sql, scheduleRowMapper, id);
        return list.isEmpty() ? null : list.get(0);
    }

    public int save(Schedule schedule) {
        String sql = "INSERT INTO schedules (subject_code, day_of_week, slot, room, lecturer, max_students, current_students, start_date, end_date, status) VALUES (?, ?, ?, ?, ?, ?, 0, ?, ?, ?)";
        return jdbcTemplate.update(sql, schedule.getSubjectCode(), schedule.getDayOfWeek(), schedule.getSlot(), schedule.getRoom(), schedule.getLecturer(), schedule.getMaxStudents(), schedule.getStartDate(), schedule.getEndDate(), schedule.getStatus() != null ? schedule.getStatus() : 1);
    }

    public int update(Schedule schedule) {
        String sql = "UPDATE schedules SET subject_code = ?, day_of_week = ?, slot = ?, room = ?, lecturer = ?, max_students = ?, start_date = ?, end_date = ?, status = ? WHERE id = ?";
        return jdbcTemplate.update(sql, schedule.getSubjectCode(), schedule.getDayOfWeek(), schedule.getSlot(), schedule.getRoom(), schedule.getLecturer(), schedule.getMaxStudents(), schedule.getStartDate(), schedule.getEndDate(), schedule.getStatus(), schedule.getId());
    }

    public int delete(Integer id) {
        String sql = "DELETE FROM schedules WHERE id = ?";
        return jdbcTemplate.update(sql, id);
    }
}