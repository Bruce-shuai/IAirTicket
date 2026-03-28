package com.iairticket.backend.dto;

import java.time.LocalDateTime;
import java.util.List;

public record UserProfileResponse(
    Long id,
    String email,
    String nickname,
    LocalDateTime createdAt,
    List<String> devices
) {
}
