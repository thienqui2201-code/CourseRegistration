package com.demo.dangkytinchi.controller;


import com.demo.dangkytinchi.model.User;
import com.demo.dangkytinchi.dao.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/admin/users")
public class AdminUserController {

    @Autowired
    private UserRepository userRepository;

    @GetMapping
    public String listUsers(Model model) {
        List<User> list = userRepository.findAll();
        model.addAttribute("users", list);
        return "admin/user-list"; 
    }

    @GetMapping("/create")
    public String showCreateForm(Model model) {
        model.addAttribute("user", new User());
        return "admin/user-form"; 
    }

    @PostMapping("/save")
    public String saveUser(@ModelAttribute("user") User user, @RequestParam("isEdit") boolean isEdit, Model model) {
        try {
            if (isEdit) {
                userRepository.update(user);
            } else {
                if (userRepository.findByUsername(user.getUsername()) != null) {
                    model.addAttribute("error", "Tên đăng nhập này đã tồn tại!");
                    model.addAttribute("user", user);
                    return "admin/user-form";
                }
                userRepository.save(user);
            }
            return "redirect:/admin/users"; 
        } catch (Exception e) {
            model.addAttribute("error", "Lỗi thao tác dữ liệu: " + e.getMessage());
            return "admin/user-form";
        }
    }

    @GetMapping("/edit/{username}")
    public String showEditForm(@PathVariable("username") String username, Model model) {
        User existingUser = userRepository.findByUsername(username);
        if (existingUser != null) {
            model.addAttribute("user", existingUser);
            model.addAttribute("isEdit", true); 
            return "admin/user-form";
        }
        return "redirect:/admin/users";
    }
    
    @PostMapping("/toggle-status")
    @ResponseBody
    public String toggleStatus(
            @RequestParam("username") String username,
            @RequestParam("status") boolean status
    ) {
        try {
            User user = userRepository.findByUsername(username);

            if (user == null) {
            }

            user.setStatus(status ? 1 : 0);

            userRepository.update(user);

            return "SUCCESS";

        } catch (Exception e) {
            return "ERROR";
        }
    }

    
}