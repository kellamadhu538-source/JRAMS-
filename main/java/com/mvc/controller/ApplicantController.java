package com.mvc.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.mvc.model.Applicant;
import com.mvc.service.ApplicantService;

import jakarta.servlet.http.HttpSession;

@Controller
public class ApplicantController {

    private final ApplicantService service;

    public ApplicantController(ApplicantService service) {
        this.service = service;
    }

    // REGISTER PAGE
    @GetMapping("/register")
    public ModelAndView registerPage() {
        return new ModelAndView("register");
    }

    // REGISTER DATA
    @PostMapping("/register")
    public ModelAndView saveApplicant(@ModelAttribute Applicant applicant) {
        Applicant obj = service.saveApplicant(applicant);
        ModelAndView mv = new ModelAndView("register");

        if (obj != null) {
            mv.addObject("status", "Applicant Registered Successfully");
        } else {
            mv.addObject("status", "Error in adding Applicant");
        }
        return mv;
    }

    // LOGIN PAGE
    @GetMapping("/login")
    public ModelAndView loginPage() {
        return new ModelAndView("login");
    }

    // LOGIN
    @PostMapping("/login")
    public ModelAndView checkLogin(
            @RequestParam String email,
            @RequestParam String password,
            HttpSession session) {

        // Check admin login first
        if ("admin@jrams.com".equalsIgnoreCase(email.trim()) && "admin@123".equals(password)) {
            session.setAttribute("email", email);
            session.setAttribute("role", "admin");
            return new ModelAndView("redirect:/admin");
        }

        Applicant applicant = service.getApplicantByEmail(email.trim()).orElse(null);

        if (applicant != null && applicant.getPassword().equals(password)) {
            session.setAttribute("email", email);
            session.setAttribute("applicantId", applicant.getId());
            session.setAttribute("applicantName", applicant.getName());
            return new ModelAndView("redirect:/applicant");
        } else {
            ModelAndView mv = new ModelAndView("login");
            mv.addObject("status", "Invalid Credentials");
            return mv;
        }
    }

    // DASHBOARD FOR APPLICANT
    @GetMapping("/applicant")
    public ModelAndView applicantDashboard(HttpSession session) {
        String email = (String) session.getAttribute("email");
        if (email == null) {
            return new ModelAndView("redirect:/login");
        }
        return new ModelAndView("applicant");
    }

    // DASHBOARD FOR ADMIN
    @GetMapping("/admin")
    public ModelAndView adminDashboard(HttpSession session, ModelAndView mv) {
        String sessionEmail = (String) session.getAttribute("email");
        if ("admin@jrams.com".equalsIgnoreCase(sessionEmail) || "admin".equals(session.getAttribute("role"))) {
            mv.setViewName("admin");
            mv.addObject("job", new com.mvc.model.Job());
            return mv;
        }
        return new ModelAndView("redirect:/login");
    }

    // VIEW ALL APPLICANTS
    @GetMapping({"/applicants", "/applicantion"})
    public ModelAndView getAllApplicants() {
        List<Applicant> applicantList = service.getAllApplicants();
        ModelAndView mv = new ModelAndView("viewapplicant");
        mv.addObject("applicants", applicantList);
        return mv;
    }

    // PROFILE VIEW
    @GetMapping("/profile")
    public ModelAndView getProfile(HttpSession session) {
        String email = (String) session.getAttribute("email");
        if (email == null) {
            return new ModelAndView("redirect:/login");
        }

        Applicant applicant = service.getApplicantByEmail(email).orElse(null);
        ModelAndView mv = new ModelAndView("viewprofile");
        mv.addObject("applicant", applicant);
        return mv;
    }

    // EDIT PROFILE / EDIT APPLICANT PAGE
    @GetMapping({"/edit-profile", "/edit-applicant"})
    public ModelAndView editProfile(@RequestParam(required = false) Integer id, HttpSession session) {
        Applicant applicant = null;
        if (id != null) {
            applicant = service.getApplicantById(id).orElse(null);
        } else {
            String email = (String) session.getAttribute("email");
            if (email != null) {
                applicant = service.getApplicantByEmail(email).orElse(null);
            }
        }

        ModelAndView mv = new ModelAndView("editprofile");
        mv.addObject("applicant", applicant);
        return mv;
    }

    // UPDATE PROFILE / UPDATE APPLICANT POST
    @PostMapping({"/update-profile", "/edit-applicant"})
    public ModelAndView updateProfile(@ModelAttribute Applicant applicant, HttpSession session) {
        service.saveApplicant(applicant);
        String sessionEmail = (String) session.getAttribute("email");
        if ("admin@jrams.com".equalsIgnoreCase(sessionEmail)) {
            return new ModelAndView("redirect:/applicants");
        }
        return new ModelAndView("redirect:/profile");
    }

    // DELETE APPLICANT
    @GetMapping("/delete-applicant")
    public ModelAndView deleteApplicant(@RequestParam int id) {
        service.deleteApplicant(id);
        return new ModelAndView("redirect:/applicants");
    }

    // LOGOUT
    @GetMapping("/logout")
    public ModelAndView logout(HttpSession session) {
        session.invalidate();
        return new ModelAndView("redirect:/");
    }
}