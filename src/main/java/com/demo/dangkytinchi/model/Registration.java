package com.demo.dangkytinchi.model;

import java.sql.Timestamp;

public class Registration {
    private Integer id;
    private Integer scheduleId;
    private String username;
    private Integer status;
    private Timestamp createdAt;

    public Registration() {}

    public Registration(Integer id, Integer scheduleId, String username, Integer status, Timestamp createdAt) {
        this.id = id;
        this.scheduleId = scheduleId;
        this.username = username;
        this.status = status;
        this.createdAt = createdAt;
    }

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public Integer getScheduleId() { return scheduleId; }
    public void setScheduleId(Integer scheduleId) { this.scheduleId = scheduleId; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public Integer getStatus() { return status; }
    public void setStatus(Integer status) { this.status = status; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
}