package com.gated.repository;

import com.gated.entity.Complaint;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface ComplaintRepository extends JpaRepository<Complaint, Long> {

   
    List<Complaint> findByResidentIdOrderByCreatedAtDesc(Long residentId);

    
    List<Complaint> findByBlockOrderByCreatedAtDesc(String block);


    List<Complaint> findByBlockAndStatusInOrderByCreatedAtDesc(String block, List<String> of);


    List<Complaint> findByBlockAndStatusOrderByCreatedAtDesc(String block, String string);
}
