package com.gated.serviceImpl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.gated.builder.ResidentBuilder;
import com.gated.dto.LoginRequestDTO;
import com.gated.dto.RegisterRequestDTO;
import com.gated.dto.ResidentResponseDTO;
import com.gated.entity.Resident;
import com.gated.repository.ResidentRepository;
import com.gated.service.AuthService;



@Service
@Transactional

public class AuthServiceImpl implements AuthService{
	@Autowired
	private  ResidentRepository residentRepository;
	@Autowired
	private  ResidentBuilder residentBuilder;
	
	@Value("${app.resident.secret-key:GATED_RESIDENT_2026}")
	private String residentSecretKey;

	@Override
	public ResidentResponseDTO register(RegisterRequestDTO registerRequestDTO) {
		
		if ("PRESIDENT".equalsIgnoreCase(registerRequestDTO.getRole())) {
		    throw new IllegalArgumentException("President accounts cannot be self-registered.");
		}
		
		if(registerRequestDTO==null || registerRequestDTO.getEmail()==null || registerRequestDTO.getEmail().isBlank()) {
			throw new IllegalArgumentException("Email is required");
			
		}
		
		String email = registerRequestDTO.getEmail().trim().toLowerCase();
		if(residentRepository.existsByEmail(email)) {
			throw new IllegalArgumentException("An account with this email already exists.");
			
		}
		
		String role = role(registerRequestDTO.getRole());
		if("RESIDENT".equals(role)) {
			if (registerRequestDTO.getSecretKey() == null || !residentSecretKey.equals(registerRequestDTO.getSecretKey().trim())) {
				throw new IllegalArgumentException("Invalid resident secret key.");
			}
		}
		
		
		
		registerRequestDTO.setEmail(email);
		registerRequestDTO.setRole(role);
		
		
		Resident resident = residentBuilder.toEntity(registerRequestDTO);
		Resident savedResident = residentRepository.save(resident);
		return residentBuilder.toResponseDTO(savedResident);
	}

	private String role(String role) {
		if (role ==null || role.isBlank()) {
			return "RESIDENT";
		}
		return role.trim().toUpperCase();
	}

	@Override
	@Transactional(readOnly = true)
	public ResidentResponseDTO login(LoginRequestDTO loginRequestDTO) {
		if(loginRequestDTO ==null || loginRequestDTO.getEmail()==null || loginRequestDTO.getEmail().isBlank()) {
			throw new IllegalArgumentException("Email is required.");
		}
		String email = loginRequestDTO.getEmail().trim().toLowerCase();
		Resident resident = residentRepository.findByEmail(email)
				.orElseThrow(() -> new IllegalArgumentException("Invalid email or password."));
		
		String rawPassword = loginRequestDTO.getPassword();
		if (rawPassword == null || !rawPassword.equals(resident.getPassword())) {
			throw new IllegalArgumentException("Invalid email or password.");
		}
		
		if(loginRequestDTO.getRole() !=null && !loginRequestDTO.getRole().isBlank()) {
			String requestedRole = role(loginRequestDTO.getRole()) ;
			String storedRole = role(resident.getRole());
			if (!requestedRole.equals(storedRole)) {
				throw new IllegalArgumentException("Selected role does not match this account.");
			}
		}
		return residentBuilder.toResponseDTO(resident);
	}

}
