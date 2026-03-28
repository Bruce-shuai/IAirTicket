package com.iairticket.backend.dto;

import com.iairticket.backend.enums.CabinType;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.Future;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import java.math.BigDecimal;
import java.time.LocalDate;

public record CreateSubscriptionRequest(
    @NotBlank String departureCity,
    @NotBlank String arrivalCity,
    @NotNull @Future LocalDate departureDate,
    @NotNull CabinType cabinType,
    @NotNull @DecimalMin("0.0") BigDecimal targetPrice
) {
}
