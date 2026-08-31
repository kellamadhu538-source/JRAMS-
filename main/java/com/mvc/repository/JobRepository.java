package com.mvc.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.mvc.model.Job;

public interface JobRepository extends JpaRepository<Job, Integer> {

}