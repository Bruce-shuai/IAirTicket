package com.iairticket.backend.dto;

import java.util.List;

public record LoginResponse(
    Long userId,
    String email,
    String nickname,
    String accessToken,
    List<String> boundDevices
) {
}
