package com.iairticket.backend.dto;

import com.iairticket.backend.enums.CabinType;
import com.iairticket.backend.enums.SubscriptionStatus;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

public record SubscriptionResponse(
    Long id,
    String departureCity,
    String arrivalCity,
    LocalDate departureDate,
    CabinType cabinType,
    BigDecimal targetPrice,
    SubscriptionStatus status,
    LocalDateTime createdAt
) {
}
