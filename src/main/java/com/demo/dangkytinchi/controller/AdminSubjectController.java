package com.demo.dangkytinchi.controller;

import com.demo.dangkytinchi.model.Subject;
import com.demo.dangkytinchi.dao.SubjectRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/admin/subjects")
public class AdminSubjectController {

    @Autowired
    private SubjectRepository subjectRepository;

    @GetMapping
    public String listSubjects(Model model) {
        List<Subject> list = subjectRepository.findAll();
        model.addAttribute("subjects", list);
        return "admin/subject-list"; 
    }

    @GetMapping("/create")
    public String showCreateForm(Model model) {
        model.addAttribute("subject", new Subject());
        return "admin/subject-form"; 
    }

    @PostMapping("/save")
    public String saveSubject(@ModelAttribute("subject") Subject subject, @RequestParam("isEdit") boolean isEdit, Model model) {
        try {
            if (isEdit) {
                subjectRepository.update(subject);
            } else {
                if (subjectRepository.findByCode(subject.getSubjectCode()) != null) {
                    model.addAttribute("error", "Mã môn học này đã tồn tại!");
                    model.addAttribute("subject", subject);
                    return "admin/subject-form";
                }
                subjectRepository.save(subject);
            }
            return "redirect:/admin/subjects"; 
        } catch (Exception e) {
            model.addAttribute("error", "Lỗi thao tác dữ liệu: " + e.getMessage());
            return "admin/subject-form";
        }
    }

    @GetMapping("/edit/{code}")
    public String showEditForm(@PathVariable("code") String code, Model model) {
        Subject existingSubject = subjectRepository.findByCode(code);
        if (existingSubject != null) {
            model.addAttribute("subject", existingSubject);
            model.addAttribute("isEdit", true); 
            return "admin/subject-form";
        }
        return "redirect:/admin/subjects";
    }
    
    @PostMapping("/toggle-status")
    @ResponseBody
    public String toggleStatus(
            @RequestParam("subjectCode") String subjectCode,
            @RequestParam("status") boolean status
    ) {
        try {
            Subject subject = subjectRepository.findByCode(subjectCode);
            if (subject == null) {
                return "NOT_FOUND";
            }
            subject.setStatus(status ? 1 : 0);
            subjectRepository.update(subject);
            return "SUCCESS";
        } catch (Exception e) {
            return "ERROR";
        }
    }
}