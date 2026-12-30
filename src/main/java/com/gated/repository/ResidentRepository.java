package com.gated.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.gated.entity.Resident;

public interface ResidentRepository extends JpaRepository<Resident ,Long>{

	boolean existsByEmail(String email);

	Optional<Resident> findByEmail(String email);

}
