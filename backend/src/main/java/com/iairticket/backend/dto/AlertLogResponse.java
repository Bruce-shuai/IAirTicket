package com.iairticket.backend.dto;

import com.iairticket.backend.enums.AlertType;
import java.math.BigDecimal;
import java.time.LocalDateTime;

public record AlertLogResponse(
    Long subscriptionId,
    AlertType alertType,
    BigDecimal triggerPrice,
    String sentToDevice,
    LocalDateTime sentAt
) {
}
