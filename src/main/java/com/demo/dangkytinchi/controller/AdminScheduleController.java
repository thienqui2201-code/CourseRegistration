package com.demo.dangkytinchi.controller;

import com.demo.dangkytinchi.model.Schedule;
import com.demo.dangkytinchi.model.Subject;
import com.demo.dangkytinchi.dao.ScheduleRepository;
import com.demo.dangkytinchi.dao.SubjectRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/admin/schedules")
public class AdminScheduleController {

    @Autowired
    private ScheduleRepository scheduleRepository;

    @Autowired
    private SubjectRepository subjectRepository;

    @GetMapping
    public String listSchedules(Model model) {
        List<Schedule> list = scheduleRepository.findAllWithSubjectName();
        List<Subject> subjects = subjectRepository.findAll(); 
        
        model.addAttribute("schedules", list);
        model.addAttribute("subjects", subjects);
        return "admin/schedule-list"; 
    }

    @GetMapping("/api/{id}")
    @ResponseBody
    public Schedule getScheduleApi(@PathVariable("id") Integer id) {
        return scheduleRepository.findById(id);
    }

    @PostMapping("/save")
    public String saveSchedule(@ModelAttribute("schedule") Schedule schedule, @RequestParam("isEdit") boolean isEdit) {
        try {
            if (isEdit) {
                scheduleRepository.update(schedule);
            } else {
                scheduleRepository.save(schedule);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return "redirect:/admin/schedules"; 
    }

    @GetMapping("/delete/{id}")
    public String deleteSchedule(@PathVariable("id") Integer id) {
        try {
            scheduleRepository.delete(id);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return "redirect:/admin/schedules";
    }

    @PostMapping("/toggle-status")
    @ResponseBody
    public String toggleStatus(@RequestParam("id") Integer id, @RequestParam("status") boolean status) {
        try {
            Schedule schedule = scheduleRepository.findById(id);
            if (schedule == null) return "NOT_FOUND";
            
            schedule.setStatus(status ? 1 : 0);
            scheduleRepository.update(schedule);
            return "SUCCESS";
        } catch (Exception e) {
            return "ERROR";
        }
    }
}