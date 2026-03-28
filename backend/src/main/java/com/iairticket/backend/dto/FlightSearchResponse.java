package com.iairticket.backend.dto;

import java.util.List;

public record FlightSearchResponse(
    String departureCity,
    String arrivalCity,
    String departureDate,
    List<FlightOptionResponse> flights
) {
}
