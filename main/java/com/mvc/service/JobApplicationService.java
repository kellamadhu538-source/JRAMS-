package com.mvc.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.mvc.model.JobApplication;
import com.mvc.repository.JobApplicationRepository;

@Service
public class JobApplicationService {

    private final JobApplicationRepository applicationRepository;

    public JobApplicationService(
            JobApplicationRepository applicationRepository) {

        this.applicationRepository = applicationRepository;
    }

    public JobApplication saveApplication(
            JobApplication application) {

        return applicationRepository.save(application);
    }

    public List<JobApplication> getAllApplications() {
        return applicationRepository.findAll();
    }

    public List<JobApplication> getApplicationsByApplicant(
            int applicantId) {

        return applicationRepository.findByApplicantId(applicantId);
    }

    public List<JobApplication> getApplicationsByJob(int jobId) {

        return applicationRepository.findByJobId(jobId);
    }

    public void deleteApplication(int id) {
        applicationRepository.deleteById(id);
    }
}