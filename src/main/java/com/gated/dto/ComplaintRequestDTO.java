package com.gated.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ComplaintRequestDTO {

    private Long residentId;
    private String residentName;
    private String phoneNumber;
    private Integer floorNumber;
    private String flatNumber;
    private String title;
    private String category;
    private String description;
}
