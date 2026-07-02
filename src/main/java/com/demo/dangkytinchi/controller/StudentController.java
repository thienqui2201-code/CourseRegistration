package com.demo.dangkytinchi.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import jakarta.servlet.http.HttpSession;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/student")
public class StudentController {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        String username = (String) session.getAttribute("user");
        if (username == null) username = "sinhvien59"; // Dự phòng test

        String userSql = "SELECT username, full_name, email, role, department FROM users WHERE username = ?";
        List<Map<String, Object>> userList = jdbcTemplate.queryForList(userSql, username);
        if (!userList.isEmpty()) {
            model.addAttribute("student", userList.get(0));
        }

        String registeredSql = "SELECT s.*, sub.subject_name FROM schedules s " +
                               "JOIN subjects sub ON s.subject_code = sub.subject_code " +
                               "JOIN registrations r ON s.id = r.schedule_id " +
                               "WHERE r.username = ? AND r.status = 1";
        List<Map<String, Object>> registeredCourses = jdbcTemplate.queryForList(registeredSql, username);
        model.addAttribute("registeredCourses", registeredCourses);
        model.addAttribute("totalRegistered", registeredCourses.size());

        return "student/dashboard";
    }
    @GetMapping("/schedules")
    public String viewSchedulesTimeline(HttpSession session, Model model) {
        String username = (String) session.getAttribute("user");
        if (username == null) username = "sinhvien59";

        String userSql = "SELECT username, full_name, department FROM users WHERE username = ?";
        List<Map<String, Object>> userList = jdbcTemplate.queryForList(userSql, username);
        if (!userList.isEmpty()) {
            model.addAttribute("student", userList.get(0));
        }

        String sql = "SELECT s.id, s.subject_code, s.day_of_week, s.slot, s.room, s.lecturer, s.start_date, s.end_date, sub.subject_name " +
                     "FROM schedules s " +
                     "JOIN subjects sub ON s.subject_code = sub.subject_code " +
                     "JOIN registrations r ON s.id = r.schedule_id " +
                     "WHERE r.username = ? AND r.status = 1";
        List<Map<String, Object>> mySchedules = jdbcTemplate.queryForList(sql, username);
        model.addAttribute("mySchedules", mySchedules);

        return "student/schedules";
    }

    @GetMapping("/registration")
    public String registration(HttpSession session, Model model) {
        String username = (String) session.getAttribute("user");
        if (username == null) username = "sinhvien59";

        String userSql = "SELECT * FROM users WHERE username = ?";
        List<Map<String, Object>> userList = jdbcTemplate.queryForList(userSql, username);
        String studentDepartment = "";
        if (!userList.isEmpty()) {
            Map<String, Object> studentInfo = userList.get(0);
            studentDepartment = (String) studentInfo.get("department");
            model.addAttribute("user", studentInfo);
        }

        String filteredSchedulesSql = 
            "SELECT s.id, s.subject_code, s.day_of_week, s.slot, s.room, s.lecturer, " +
            "s.max_students, s.current_students, s.start_date, s.end_date, s.status, " +
            "sub.subject_name, sub.department, " +
            "IF(SUM(IF(r.username = ? AND r.status = 1, 1, 0)) > 0, 'Đã đăng ký', 'Chưa đăng ký') AS reg_status " +
            "FROM schedules s " +
            "INNER JOIN subjects sub ON s.subject_code = sub.subject_code " +
            "LEFT JOIN registrations r ON s.id = r.schedule_id " +
            "WHERE sub.department = ? " +
            "GROUP BY s.id, sub.subject_name, sub.department " +
            "ORDER BY s.id ASC";

        List<Map<String, Object>> allSchedules = jdbcTemplate.queryForList(filteredSchedulesSql, username, studentDepartment);
        model.addAttribute("schedules", allSchedules);

        String registeredSql = "SELECT DISTINCT s.id, s.subject_code, s.day_of_week, s.slot, s.room, s.lecturer, sub.subject_name " +
                               "FROM schedules s " +
                               "JOIN subjects sub ON s.subject_code = sub.subject_code " +
                               "JOIN registrations r ON s.id = r.schedule_id " +
                               "WHERE r.username = ? AND r.status = 1";

        List<Map<String, Object>> registeredCourses = jdbcTemplate.queryForList(registeredSql, username);
        model.addAttribute("registeredCourses", registeredCourses);

        return "student/registration";
    }

    @PostMapping("/registration/submit")
    @ResponseBody
    public String registerCourse(@RequestParam("scheduleId") Integer scheduleId, HttpSession session) {
        String username = (String) session.getAttribute("user");
        if (username == null) username = "sinhvien59"; // Tài khoản test

        String targetScheduleSql = "SELECT subject_code, day_of_week, slot FROM schedules WHERE id = ?";
        List<Map<String, Object>> targetList = jdbcTemplate.queryForList(targetScheduleSql, scheduleId);
        if (targetList.isEmpty()) {
            return "NOT_FOUND";
        }
        Map<String, Object> targetSchedule = targetList.get(0);
        String targetSubjectCode = (String) targetSchedule.get("subject_code");
        Integer targetDay = (Integer) targetSchedule.get("day_of_week");
        Integer targetSlot = (Integer) targetSchedule.get("slot");

        String checkSubjectSql = 
            "SELECT COUNT(*) FROM registrations r " +
            "JOIN schedules s ON r.schedule_id = s.id " +
            "WHERE r.username = ? AND r.status = 1 AND s.subject_code = ?";

        Integer countSubject = jdbcTemplate.queryForObject(checkSubjectSql, Integer.class, username, targetSubjectCode);
        if (countSubject != null && countSubject > 0) {
            return "ALREADY_SUBJECT";
        }

        String checkTimeSql = 
            "SELECT COUNT(*) FROM registrations r " +
            "JOIN schedules s ON r.schedule_id = s.id " +
            "WHERE r.username = ? AND r.status = 1 AND s.day_of_week = ? AND s.slot = ?";

        Integer countTime = jdbcTemplate.queryForObject(checkTimeSql, Integer.class, username, targetDay, targetSlot);
        if (countTime != null && countTime > 0) {
            return "CONFLICT_TIME";
        }

        try {
            String insertSql = "INSERT INTO registrations (schedule_id, username, status) VALUES (?, ?, 1)";
            jdbcTemplate.update(insertSql, scheduleId, username);

            String updateSchedule = "UPDATE schedules SET current_students = current_students + 1 WHERE id = ?";
            jdbcTemplate.update(updateSchedule, scheduleId);

            return "SUCCESS";
        } catch (Exception e) {
            return "ERROR";
        }
    }

    @PostMapping("/registration/cancel")
    @ResponseBody
    public String cancelCourse(@RequestParam("scheduleId") Integer scheduleId, HttpSession session) {
        String username = (String) session.getAttribute("user");
        if (username == null) username = "sinhvien59";

        try {
            String updateReg = "UPDATE registrations SET status = 0 WHERE username = ? AND schedule_id = ? AND status = 1";
            int rows = jdbcTemplate.update(updateReg, username, scheduleId);

            if (rows > 0) {
                String updateSchedule = "UPDATE schedules SET current_students = current_students - 1 WHERE id = ? AND current_students > 0";
                jdbcTemplate.update(updateSchedule, scheduleId);
                return "SUCCESS";
            }
            return "NOT_FOUND";
        } catch (Exception e) {
            return "ERROR";
        }
    }
}