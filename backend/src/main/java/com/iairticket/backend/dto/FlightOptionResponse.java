package com.iairticket.backend.dto;

import java.math.BigDecimal;

public record FlightOptionResponse(
    String flightNo,
    String departureTime,
    String arrivalTime,
    BigDecimal price,
    String currency,
    String baggageInfo,
    boolean direct
) {
}
