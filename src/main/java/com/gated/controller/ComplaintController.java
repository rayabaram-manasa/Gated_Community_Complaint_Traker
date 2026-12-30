package com.gated.controller;

import com.gated.dto.ComplaintRequestDTO;
import com.gated.dto.ResidentResponseDTO;
import com.gated.service.ComplaintService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/complaints")
public class ComplaintController {

    @Autowired
    private ComplaintService complaintService;

    @GetMapping("/dashboard")
    public String showDashboard(HttpSession session, Model model) {
        ResidentResponseDTO loggedInUser = getSessionUser(session);
        if (loggedInUser == null) {
            return "redirect:/login";
        }

        if ("PRESIDENT".equalsIgnoreCase(loggedInUser.getRole())) {
            model.addAttribute("openComplaints",
                    complaintService.getOpenAndPendingByBlock(loggedInUser.getBlock()));
            model.addAttribute("completedComplaints",
                    complaintService.getCompletedByBlock(loggedInUser.getBlock()));
            model.addAttribute("complaintRequest", new ComplaintRequestDTO());
            return "president-dashboard";
        }

        model.addAttribute("complaints", complaintService.getComplaintsByResident(loggedInUser.getId()));
        model.addAttribute("complaintRequest", new ComplaintRequestDTO());
        return "resident-dashboard";
    }

    @PostMapping
    public String createComplaint(@ModelAttribute("complaintRequest") ComplaintRequestDTO complaintRequestDTO,
                                  HttpSession session) {
        ResidentResponseDTO loggedInUser = getSessionUser(session);
        if (loggedInUser == null) {
            return "redirect:/login";
        }

        complaintRequestDTO.setResidentId(loggedInUser.getId());
        complaintRequestDTO.setResidentName(loggedInUser.getName());
        complaintRequestDTO.setPhoneNumber(loggedInUser.getPhoneNumber());

        complaintService.createComplaint(complaintRequestDTO, loggedInUser);
        return "redirect:/complaints/dashboard";
    }

    // Resident edits their own complaint (description / floor / flat only; status stays untouched)
    @PostMapping("/{id}/edit")
    public String editComplaint(@PathVariable("id") Long id,
                                @ModelAttribute("complaintRequest") ComplaintRequestDTO complaintRequestDTO,
                                HttpSession session) {
        ResidentResponseDTO loggedInUser = getSessionUser(session);
        if (loggedInUser == null) {
            return "redirect:/login";
        }

        complaintService.updateComplaintByResident(id, complaintRequestDTO, loggedInUser);
        return "redirect:/complaints/dashboard";
    }

    @PostMapping("/{id}/cancel")
    public String cancelComplaint(@PathVariable("id") Long id, HttpSession session) {
        ResidentResponseDTO loggedInUser = getSessionUser(session);
        if (loggedInUser == null) {
            return "redirect:/login";
        }

        complaintService.cancelComplaint(id, loggedInUser);
        return "redirect:/complaints/dashboard";
    }

    @PostMapping("/{id}/status")
    public String updateStatus(@PathVariable("id") Long id,
                               @RequestParam("status") String status,
                               HttpSession session) {
        ResidentResponseDTO loggedInUser = getSessionUser(session);
        if (loggedInUser == null) {
            return "redirect:/login";
        }

        complaintService.updateStatus(id, status, loggedInUser);
        return "redirect:/complaints/dashboard";
    }

    private ResidentResponseDTO getSessionUser(HttpSession session) {
        Object attr = session.getAttribute("loggedInUser");
        if (attr instanceof ResidentResponseDTO dto) {
            return dto;
        }
        return null;
    }
}