package com.iairticket.backend.dto;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public record SnapshotResponse(
    String flightNo,
    LocalDateTime departureTime,
    LocalDateTime arrivalTime,
    BigDecimal price,
    String currency,
    String baggageInfo,
    LocalDateTime capturedAt
) {
}
