package com.demo.dangkytinchi.model;

public class Subject {
    private String subjectCode;
    private String subjectName;
    private Integer credits;
    private String department;
    private Integer status;

    public Subject() {}

    public Subject(String subjectCode, String subjectName, Integer credits, String department, Integer status) {
        this.subjectCode = subjectCode;
        this.subjectName = subjectName;
        this.credits = credits;
        this.department = department;
        this.status = status;
    }

    public String getSubjectCode() { return subjectCode; }
    public void setSubjectCode(String subjectCode) { this.subjectCode = subjectCode; }

    public String getSubjectName() { return subjectName; }
    public void setSubjectName(String subjectName) { this.subjectName = subjectName; }

    public Integer getCredits() { return credits; }
    public void setCredits(Integer credits) { this.credits = credits; }

    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }

    public Integer getStatus() { return status; }
    public void setStatus(Integer status) { this.status = status; }
}