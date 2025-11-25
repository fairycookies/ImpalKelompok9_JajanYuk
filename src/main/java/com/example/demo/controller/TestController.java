package com.example.demo.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
public class TestController {

    @GetMapping("/")
    public String index() {
        return "index"; // test.jsp
    }
    @GetMapping("/login")
    public String login() {
        return "login"; // test.jsp
    }
     @GetMapping("/signup")
    public String signup() {
        return "signup"; // test.jsp
    }
   @PostMapping("/beranda")
    public String berandaPost() {
        return "beranda";
    }
      @GetMapping("/beranda")
    public String berandaGet() {
        return "beranda";
    }
    @GetMapping("/AllMenu")
    public String AllMenuGet() {
        return "AllMenu";
    }
    @GetMapping("/viewMenu")
    public String viewMenuGet() {
        return "viewMenu";
    }
    @GetMapping("/profile")
    public String profile() {
        return "profile"; // profile.jsp
    }
    @GetMapping("/tambahReview")
    public String tambahReviewGet() {
        return "tambahReview";
    }

    
    @PostMapping("/tambahReview")
    public String tambahReviewPost(
            String rating,
            String ulasan
    ) {
        // Keterangan: Di sini kamu bisa simpan ke DB kalau mau

        System.out.println("Rating: " + rating);
        System.out.println("Ulasan: " + ulasan);

        return "redirect:/viewMenu"; // setelah simpan → kembali ke viewMenu
    }
}


