
package com.gated.config;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.event.ContextRefreshedEvent;
import org.springframework.context.event.EventListener;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import com.gated.entity.Resident;
import com.gated.repository.ResidentRepository;

@Component
public class PresidentDataInitializer {

    @Autowired
    private ResidentRepository residentRepository;

    private boolean initialized = false;

    @EventListener(ContextRefreshedEvent.class)
    @Transactional
    public synchronized void seedPresidentAccounts() {

        if (initialized) {
            return;
        }

        System.out.println("President Data Initializer Started");

        List<PresidentSeed> presidents = List.of(
            new PresidentSeed("manasa@gmail.com", "President@123", "A"),
            new PresidentSeed("president.b@gated.local", "BlockB@123", "B"),
            new PresidentSeed("president.c@gated.local", "BlockC@123", "C")
        );

        try {
            for (PresidentSeed seed : presidents) {

                String email = seed.email().trim().toLowerCase();

                if (residentRepository.existsByEmail(email)) {
                    System.out.println("Already exists: " + email);
                    continue;
                }

                Resident president = new Resident();

                president.setName("Block " + seed.block() + " President");
                president.setEmail(email);
                president.setPassword(seed.password());
                president.setBlock(seed.block());
                president.setRole("PRESIDENT");

                // Mandatory resident fields
                president.setFlatNumber("PRESIDENT");
                president.setFloorNumber(0);
                president.setPhoneNumber("0000000000");
                president.setGender("NOT_SPECIFIED");
                president.setParking("NOT_APPLICABLE");

                residentRepository.save(president);

                System.out.println("Created president: " + email);
            }

            initialized = true;
            System.out.println("President Data Initializer Completed");

        } catch (Exception ex) {
            System.err.println("President initialization failed!");
            ex.printStackTrace();
            throw ex;
        }
    }

    private record PresidentSeed(
        String email,
        String password,
        String block
    ) {}
}
