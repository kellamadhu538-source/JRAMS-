package com.mvc.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.mvc.model.Job;
import com.mvc.service.JobService;

import jakarta.servlet.http.HttpSession;

@Controller
public class JobController {

    private final JobService jobService;

    public JobController(JobService jobService) {
        this.jobService = jobService;
    }

    @GetMapping("/jobs")
    public String viewJobs(Model model) {
        model.addAttribute("jobs", jobService.getAllJobs());
        return "viewjobs";
    }

    @GetMapping("/add-job")
    public String addJobPage(Model model) {
        model.addAttribute("job", new Job());
        return "admin";
    }

    @PostMapping("/add-job")
    public String addJob(@ModelAttribute("job") Job job, HttpSession session) {
        jobService.saveJob(job);
        return "redirect:/admin?status=Job+Added+Successfully";
    }

    @GetMapping("/job-details")
    public String jobDetails(@RequestParam("id") int id, Model model) {
        Job job = jobService.getJobById(id).orElse(null);
        model.addAttribute("job", job);
        return "jobdetails";
    }

    @GetMapping("/edit-job")
    public String editJobPage(@RequestParam("id") int id, Model model) {
        Job job = jobService.getJobById(id).orElse(null);
        model.addAttribute("job", job);
        return "admin";
    }

    @PostMapping("/edit-job")
    public String updateJob(@ModelAttribute("job") Job job) {
        jobService.saveJob(job);
        return "redirect:/jobs";
    }

    @GetMapping("/delete-job")
    public String deleteJob(@RequestParam("id") int id) {
        jobService.deleteJob(id);
        return "redirect:/jobs";
    }
}