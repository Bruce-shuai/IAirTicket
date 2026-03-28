package com.iairticket.backend.dto;

import java.time.LocalDateTime;

public record AlertTestResponse(
    String message,
    Long subscriptionId,
    LocalDateTime queuedAt
) {
}
