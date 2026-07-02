package com.demo.dangkytinchi.controller;

import com.demo.dangkytinchi.model.User;
import com.demo.dangkytinchi.dao.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import jakarta.servlet.http.HttpSession;
import java.util.List;

@Controller
public class HomeController {

    @Autowired
    private UserRepository userRepository;

  
    @GetMapping("/")
    public String index(Model model) {
        model.addAttribute("message", "Spring MVC + MySQL + NetBeans");
        return "index";
    }
    
    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    @PostMapping("/login")
    public String handleLogin(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            HttpSession session,
            Model model) {
        
        try {
            
            User user = userRepository.findByUsername(username);

            if (user != null && user.getPassword().equals(password)) {
                session.setAttribute("user", username);
                session.setAttribute("role", user.getRole());
                if(user.getRole().equals("admin")){
                    return "redirect:/admin";
                }
                return "redirect:/student/dashboard";
            } else {
                model.addAttribute("error", "Tên đăng nhập hoặc mật khẩu không chính xác!");
                model.addAttribute("username", username); 
                return "login";
            }
        } catch (Exception e) {
            model.addAttribute("error", "Lỗi hệ thống: " + e.getMessage());
            return "login";
        }
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }

   
}