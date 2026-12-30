package com.gated.service;

import com.gated.dto.ComplaintRequestDTO;
import com.gated.dto.ResidentResponseDTO;

public interface ComplaintService {

    Object getOpenAndPendingByBlock(String block);

    Object getCompletedByBlock(String block);

    Object getComplaintsByResident(Long id);

    void createComplaint(ComplaintRequestDTO complaintRequestDTO, ResidentResponseDTO loggedInUser);

    void updateComplaintByResident(Long id, ComplaintRequestDTO complaintRequestDTO, ResidentResponseDTO loggedInUser);

    void cancelComplaint(Long id, ResidentResponseDTO loggedInUser);

    void updateStatus(Long id, String status, ResidentResponseDTO loggedInUser);
}
