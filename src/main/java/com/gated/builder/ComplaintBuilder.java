package com.gated.builder;

import com.gated.dto.ComplaintRequestDTO;
import com.gated.dto.ResidentResponseDTO;
import com.gated.entity.Complaint;
import com.gated.entity.Resident;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;

@Component
public class ComplaintBuilder {

    public Complaint toEntity(ComplaintRequestDTO dto, ResidentResponseDTO loggedInUser, Resident residentEntity) {
        Complaint complaint = new Complaint();
        complaint.setTitle(dto.getTitle());
        complaint.setCategory(dto.getCategory());
        complaint.setDescription(dto.getDescription());

        Integer floor = dto.getFloorNumber() != null ? dto.getFloorNumber() : loggedInUser.getFloorNumber();
        String flat = (dto.getFlatNumber() != null && !dto.getFlatNumber().isBlank())
                ? dto.getFlatNumber()
                : loggedInUser.getFlatNumber();

        complaint.setFloorNumber(floor);
        complaint.setFlatNumber(flat);
        complaint.setBlock(loggedInUser.getBlock());
        complaint.setResident(residentEntity);
        complaint.setStatus("OPEN");
        complaint.setCreatedAt(LocalDateTime.now());
        return complaint;
    }
}