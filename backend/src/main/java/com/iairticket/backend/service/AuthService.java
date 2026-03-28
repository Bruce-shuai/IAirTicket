package com.iairticket.backend.service;

import com.iairticket.backend.dto.LoginRequest;
import com.iairticket.backend.dto.LoginResponse;
import java.util.List;
import org.springframework.stereotype.Service;

@Service
public class AuthService {

    public LoginResponse login(LoginRequest request) {
        return new LoginResponse(
            1L,
            request.email(),
            "MVP User",
            "mock-jwt-token-for-" + request.email(),
            List.of("IPHONE", "APPLE_WATCH", "MACBOOK")
        );
    }
}
