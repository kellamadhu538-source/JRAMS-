package com.mvc.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.mvc.model.JobApplication;

public interface JobApplicationRepository
        extends JpaRepository<JobApplication, Integer> {

    List<JobApplication> findByApplicantId(int applicantId);

    List<JobApplication> findByJobId(int jobId);
}