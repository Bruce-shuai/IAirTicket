package com.iairticket.backend.dto;

import com.iairticket.backend.enums.AlertType;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import java.math.BigDecimal;

public record TestAlertRequest(
    @NotNull Long subscriptionId,
    @NotNull BigDecimal triggerPrice,
    @NotNull AlertType alertType,
    @NotBlank String sentToDevice
) {
}
