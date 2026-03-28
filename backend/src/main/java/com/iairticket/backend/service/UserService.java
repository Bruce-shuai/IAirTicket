package com.iairticket.backend.service;

import com.iairticket.backend.dto.UserProfileResponse;
import java.time.LocalDateTime;
import java.util.List;
import org.springframework.stereotype.Service;

@Service
public class UserService {

    public UserProfileResponse getCurrentUser() {
        return new UserProfileResponse(
            1L,
            "demo@iairticket.com",
            "Price Hunter",
            LocalDateTime.now().minusDays(14),
            List.of("IPHONE", "APPLE_WATCH", "MACBOOK")
        );
    }
}
