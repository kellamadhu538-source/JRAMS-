package com.mvc.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.mvc.model.Applicant;
import com.mvc.model.JobApplication;
import com.mvc.service.ApplicantService;
import com.mvc.service.JobApplicationService;

import jakarta.servlet.http.HttpSession;

@Controller
public class ApplicationController {

    private final JobApplicationService applicationService;
    private final ApplicantService applicantService;

    public ApplicationController(JobApplicationService applicationService, ApplicantService applicantService) {
        this.applicationService = applicationService;
        this.applicantService = applicantService;
    }

    @GetMapping("/apply")
    public String apply(
            @RequestParam(value = "jobId", required = false) Integer jobId,
            @RequestParam(value = "id", required = false) Integer idParam,
            @RequestParam(value = "applicantId", required = false) Integer applicantId,
            HttpSession session) {

        int actualJobId = (jobId != null) ? jobId : ((idParam != null) ? idParam : 0);

        if (applicantId == null) {
            Integer sessionApplicantId = (Integer) session.getAttribute("applicantId");
            if (sessionApplicantId == null) {
                String sessionEmail = (String) session.getAttribute("email");
                if (sessionEmail != null) {
                    Applicant app = applicantService.getApplicantByEmail(sessionEmail).orElse(null);
                    if (app != null) {
                        sessionApplicantId = app.getId();
                    }
                }
            }
            if (sessionApplicantId != null) {
                applicantId = sessionApplicantId;
            }
        }

        if (applicantId == null || applicantId == 0) {
            return "redirect:/login";
        }

        JobApplication application = new JobApplication(applicantId, actualJobId, "Applied");
        applicationService.saveApplication(application);

        return "redirect:/applications";
    }

    @GetMapping("/applications")
    public String viewApplications(HttpSession session, Model model) {
        String sessionEmail = (String) session.getAttribute("email");
        if (sessionEmail == null) {
            return "redirect:/login";
        }

        List<JobApplication> applications;
        if ("admin@jrams.com".equals(sessionEmail)) {
            applications = applicationService.getAllApplications();
        } else {
            Integer applicantId = (Integer) session.getAttribute("applicantId");
            if (applicantId == null) {
                Applicant app = applicantService.getApplicantByEmail(sessionEmail).orElse(null);
                if (app != null) {
                    applicantId = app.getId();
                }
            }
            if (applicantId != null) {
                applications = applicationService.getApplicationsByApplicant(applicantId);
            } else {
                applications = List.of();
            }
        }

        model.addAttribute("applications", applications);
        return "viewapplications";
    }
}