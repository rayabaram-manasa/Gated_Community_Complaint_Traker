package com.gated.service;

import com.gated.dto.LoginRequestDTO;
import com.gated.dto.RegisterRequestDTO;
import com.gated.dto.ResidentResponseDTO;

public interface AuthService {

	ResidentResponseDTO  register(RegisterRequestDTO registerRequestDTO);

	ResidentResponseDTO login(LoginRequestDTO loginRequestDTO);

}
