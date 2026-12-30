package com.gated.builder;

import org.springframework.stereotype.Component;

import com.gated.dto.RegisterRequestDTO;
import com.gated.dto.ResidentResponseDTO;
import com.gated.entity.Resident;

@Component
public class ResidentBuilder {

    public Resident toEntity(RegisterRequestDTO dto) {
        Resident resident = new Resident();
        resident.setName(dto.getName());
        resident.setEmail(dto.getEmail() != null ? dto.getEmail().trim().toLowerCase() : null);
        resident.setPassword(dto.getPassword());
        resident.setPhoneNumber(dto.getPhoneNumber());
        resident.setFloorNumber(dto.getFloorNumber());
        resident.setFlatNumber(dto.getFlatNumber());
        resident.setBlock(dto.getBlock());
        resident.setParking(dto.getParking());
        resident.setGender(dto.getGender());
        resident.setRole(dto.getRole());
        return resident;
    }

    public ResidentResponseDTO toResponseDTO(Resident resident) {
        return ResidentResponseDTO.builder()
                .id(resident.getId())
                .name(resident.getName())
                .email(resident.getEmail())
                .phoneNumber(resident.getPhoneNumber())
                .floorNumber(resident.getFloorNumber())
                .flatNumber(resident.getFlatNumber())
                .block(resident.getBlock())
                .gender(resident.getGender())
                .parking(resident.getParking())
                .role(resident.getRole())
                .build();
    }
}