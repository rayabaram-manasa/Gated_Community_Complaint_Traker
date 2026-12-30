package com.gated.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name="residents")
@NoArgsConstructor
@Data
@AllArgsConstructor
@Builder
public class Resident {
	
	@Id
	@GeneratedValue(strategy =GenerationType.IDENTITY)
	private Long id;
	
	@Column(nullable = false)
	private String name;
	@Column(nullable = false, unique = true)
	private String email;
	
	@Column(nullable = false)
	private String password;
	@Column(length = 10)
	private String phoneNumber;
	
	@Column(name = "floor_number", nullable = false)
	private Integer floorNumber;
	
	@Column(name = "flat_number", nullable = false, length = 20)
	private String flatNumber;
	
	private String block;
	
	private String gender;
	
	private String parking;
	
	private String role;
	
	
	
	

}
