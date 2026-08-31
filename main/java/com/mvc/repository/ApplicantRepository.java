package com.mvc.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.mvc.model.Applicant;

public interface ApplicantRepository
        extends JpaRepository<Applicant, Integer> {

    Optional<Applicant> findByEmail(String email);
}