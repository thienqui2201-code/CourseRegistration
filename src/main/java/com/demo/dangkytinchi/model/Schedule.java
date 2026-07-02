package com.demo.dangkytinchi.model;

public class Schedule {
    private Integer id;
    private String subjectCode;
    private Integer dayOfWeek;
    private Integer slot;
    private String room;
    private String lecturer;
    private Integer maxStudents;
    private Integer currentStudents;
    private String startDate; 
    private String endDate;  
    private Integer status;
    private String subjectName; 

    public Schedule() {}

    public Schedule(Integer id, String subjectCode, Integer dayOfWeek, Integer slot, String room, String lecturer, Integer maxStudents, Integer currentStudents, String startDate, String endDate, Integer status) {
        this.id = id;
        this.subjectCode = subjectCode;
        this.dayOfWeek = dayOfWeek;
        this.slot = slot;
        this.room = room;
        this.lecturer = lecturer;
        this.maxStudents = maxStudents;
        this.currentStudents = currentStudents;
        this.startDate = startDate;
        this.endDate = endDate;
        this.status = status;
    }

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getSubjectCode() { return subjectCode; }
    public void setSubjectCode(String subjectCode) { this.subjectCode = subjectCode; }

    public Integer getDayOfWeek() { return dayOfWeek; }
    public void setDayOfWeek(Integer dayOfWeek) { this.dayOfWeek = dayOfWeek; }

    public Integer getSlot() { return slot; }
    public void setSlot(Integer slot) { this.slot = slot; }

    public String getRoom() { return room; }
    public void setRoom(String room) { this.room = room; }

    public String getLecturer() { return lecturer; }
    public void setLecturer(String lecturer) { this.lecturer = lecturer; }

    public Integer getMaxStudents() { return maxStudents; }
    public void setMaxStudents(Integer maxStudents) { this.maxStudents = maxStudents; }

    public Integer getCurrentStudents() { return currentStudents; }
    public void setCurrentStudents(Integer currentStudents) { this.currentStudents = currentStudents; }

    public String getStartDate() { return startDate; }
    public void setStartDate(String startDate) { this.startDate = startDate; }

    public String getEndDate() { return endDate; }
    public void setEndDate(String endDate) { this.endDate = endDate; }

    public Integer getStatus() { return status; }
    public void setStatus(Integer status) { this.status = status; }

    public String getSubjectName() { return subjectName; }
    public void setSubjectName(String subjectName) { this.subjectName = subjectName; }
}