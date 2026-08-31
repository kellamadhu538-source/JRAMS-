package com.mvc.service;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.mvc.model.Applicant;
import com.mvc.repository.ApplicantRepository;

@Service
public class ApplicantService {

    private ApplicantRepository repository;

    public ApplicantService(ApplicantRepository repository) {
        super();
        this.repository = repository;
    }

    // SAVE APPLICANT
    public Applicant saveApplicant(Applicant applicant) {
        return repository.save(applicant);
    }

    // GET ALL APPLICANTS
    public List<Applicant> getAllApplicants() {
        return repository.findAll();
    }

    // GET APPLICANT BY ID
    public Optional<Applicant> getApplicantById(int id) {
        return repository.findById(id);
    }

    // GET APPLICANT BY EMAIL
    public Optional<Applicant> getApplicantByEmail(String email) {
        return repository.findByEmail(email);
    }

    // DELETE APPLICANT
    public void deleteApplicant(int id) {
        repository.deleteById(id);
    }
}