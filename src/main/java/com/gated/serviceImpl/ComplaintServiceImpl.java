package com.gated.serviceImpl;

import com.gated.builder.ComplaintBuilder;
import com.gated.dto.ComplaintRequestDTO;
import com.gated.dto.ResidentResponseDTO;
import com.gated.repository.ResidentRepository;
import com.gated.entity.Complaint;
import com.gated.entity.Resident;
import com.gated.exception.ComplaintNotFoundException;
import com.gated.exception.UnauthorizedComplaintActionException;
import com.gated.repository.ComplaintRepository;
import com.gated.service.ComplaintService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class ComplaintServiceImpl implements ComplaintService {

    @Autowired
    private ComplaintRepository complaintRepository;

    @Autowired
    private ComplaintBuilder complaintBuilder;
    
    @Autowired
    private ResidentRepository residentRepository;

    @Override
    @Transactional(readOnly = true)
    public Object getOpenAndPendingByBlock(String block) {
        return complaintRepository.findByBlockAndStatusInOrderByCreatedAtDesc(
                block, List.of("OPEN", "IN_PROGRESS"));
    }

    @Override
    @Transactional(readOnly = true)
    public Object getCompletedByBlock(String block) {
        return complaintRepository.findByBlockAndStatusOrderByCreatedAtDesc(block, "RESOLVED");
    }

    @Override
    @Transactional(readOnly = true)
    public Object getComplaintsByResident(Long id) {
        return complaintRepository.findByResidentIdOrderByCreatedAtDesc(id);
    }

   
    @Override
    public void createComplaint(ComplaintRequestDTO complaintRequestDTO, ResidentResponseDTO loggedInUser) {
        Resident residentEntity = residentRepository.findById(loggedInUser.getId())
                .orElseThrow(() -> new IllegalArgumentException("Resident not found with id: " + loggedInUser.getId()));

        Complaint complaint = complaintBuilder.toEntity(complaintRequestDTO, loggedInUser, residentEntity);
        complaintRepository.save(complaint);
    }
    @Override
    public void updateComplaintByResident(Long id, ComplaintRequestDTO complaintRequestDTO, ResidentResponseDTO loggedInUser) {
        Complaint complaint = complaintRepository.findById(id)
                .orElseThrow(() -> new ComplaintNotFoundException("Complaint not found with id: " + id));

        if (!complaint.getResident().getId().equals(loggedInUser.getId())) {
            throw new UnauthorizedComplaintActionException("You can only edit your own complaints");
        }

        if (complaintRequestDTO.getDescription() != null && !complaintRequestDTO.getDescription().isBlank()) {
            complaint.setDescription(complaintRequestDTO.getDescription().trim());
        }
        if (complaintRequestDTO.getFloorNumber() != null) {
            complaint.setFloorNumber(complaintRequestDTO.getFloorNumber());
        }
        if (complaintRequestDTO.getFlatNumber() != null && !complaintRequestDTO.getFlatNumber().isBlank()) {
            complaint.setFlatNumber(complaintRequestDTO.getFlatNumber().trim());
        }

        complaintRepository.save(complaint);
    }

    @Override
    public void cancelComplaint(Long id, ResidentResponseDTO loggedInUser) {
        Complaint complaint = complaintRepository.findById(id)
                .orElseThrow(() -> new ComplaintNotFoundException("Complaint not found with id: " + id));

        if (!complaint.getResident().getId().equals(loggedInUser.getId())) {
            throw new UnauthorizedComplaintActionException("You can only cancel your own complaints");
        }

        complaintRepository.delete(complaint);
    }
    @Override
    public void updateStatus(Long id, String status, ResidentResponseDTO loggedInUser) {
        if (!"PRESIDENT".equalsIgnoreCase(loggedInUser.getRole())) {
            throw new UnauthorizedComplaintActionException("Only presidents can update complaint status");
        }

        String normalizedStatus = status == null ? "" : status.trim().toUpperCase();
        if (!"OPEN".equals(normalizedStatus)
                && !"IN_PROGRESS".equals(normalizedStatus)
                && !"RESOLVED".equals(normalizedStatus)) {
            throw new IllegalArgumentException("Invalid complaint status: " + status);
        }

        Complaint complaint = complaintRepository.findById(id)
                .orElseThrow(() -> new ComplaintNotFoundException("Complaint not found with id: " + id));

        if (!complaint.getBlock().equalsIgnoreCase(loggedInUser.getBlock())) {
            throw new UnauthorizedComplaintActionException("You can only update complaints in your own block");
        }

        complaint.setStatus(normalizedStatus);
        complaintRepository.save(complaint);
    }


}