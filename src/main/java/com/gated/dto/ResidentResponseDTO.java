package com.gated.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ResidentResponseDTO {

	private Long id;
	private String name;
	private String email;
	private String phoneNumber;
	private Integer floorNumber;
	private String flatNumber;
	private String block;
	private String gender;
	private String parking;
	private String role;
}