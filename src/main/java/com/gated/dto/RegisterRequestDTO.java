package com.gated.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class RegisterRequestDTO {

	private String name;

	private String email;
	
	
	private String password;

	private String phoneNumber;
	
	
	private Integer floorNumber;
	
	
	private String flatNumber;
	
	private String block;
	
	private String gender;
	
	private String parking;
	
	private String role;
	
	private String secretKey;
	
}
