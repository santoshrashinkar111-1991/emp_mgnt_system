package com.tka.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.tka.model.User;
import com.tka.repository.UserRepository;

@Controller
public class UserController {
	
	@Autowired
    private UserRepository userRepo;
	
	
	@GetMapping("/")
    public String loginPage() {
        return "login";
    }
	
	@PostMapping("/login")
    public String login(@RequestParam String username,
                        @RequestParam String password,
                        Model model) {

        User user = userRepo.findByUsernameAndPassword(username, password);

        if (user != null) {
            //return "redirect:/employees";
        	 //return "redirect:/home";
        	model.addAttribute("username", user.getUsername());
        	 return "home";
        } else {
            model.addAttribute("error", "Invalid credentials. Please register.");
            return "login";
        }
    }
	
	@GetMapping("/register")
    public String registerPage() {
        return "register";
    }

    @PostMapping("/register")
    public String register(User user) {
        userRepo.save(user);
        return "redirect:/";
    }

}
