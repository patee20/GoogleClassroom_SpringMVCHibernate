package com.spring.controller;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;
import com.spring.dto.UserDTO;
import com.spring.service.UserService;
import lombok.RequiredArgsConstructor;

@RequiredArgsConstructor
@Controller
public class AuthController {

    private final UserService userService;

    @GetMapping("/")
    public String home(HttpSession session) {
        if (session.getAttribute("loginUser") != null) {
            return "redirect:/course/list";
        }
        return "public_layout";
    }

    @GetMapping("/login")
    public String showLoginForm(HttpSession session) {
        if (session.getAttribute("loginUser") != null) {
            return "redirect:/course/list";
        }
        return "login";
    }

    @PostMapping("/login")
    public String processLogin(
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            HttpSession session,
            Model model) {

        if (email == null || email.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            model.addAttribute("error", "Email and password are required!");
            return "login";
        }

        UserDTO user = userService.login(email.trim(), password);
        if (user == null) {
            model.addAttribute("error", "Invalid email or password!");
            return "login";
        }

        session.setAttribute("loginUser", user);
        return "redirect:/course/list";
    }

    @GetMapping("/register")
    public ModelAndView showRegisterForm(HttpSession session) {
        if (session.getAttribute("loginUser") != null) {
            return new ModelAndView("redirect:/course/list");
        }
        return new ModelAndView("register", "userObj", new UserDTO());
    }

    @PostMapping("/register")
    public String processRegister(
            @Valid @ModelAttribute("userObj") UserDTO userObj,
            BindingResult result,
            Model model) {

        if (userObj.getPassword() != null && !userObj.getPassword().equals(userObj.getConfirmPassword())) {
            result.rejectValue("confirmPassword", "error.userObj", "Passwords do not match!");
        }

        if (result.hasErrors()) {
            return "register";
        }

        try {
            userService.registerUser(userObj);
            return "redirect:/login?registered=true";
        } catch (RuntimeException e) {
            model.addAttribute("error", e.getMessage());
            return "register";
        }
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
    
    /*@GetMapping("/test500")
    public String test500Error() {
        throw new RuntimeException("Testing 500 Error Page");
    }*/
}