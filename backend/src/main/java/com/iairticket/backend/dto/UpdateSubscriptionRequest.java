package com.iairticket.backend.dto;

import com.iairticket.backend.enums.SubscriptionStatus;
import java.math.BigDecimal;

public record UpdateSubscriptionRequest(
    BigDecimal targetPrice,
    SubscriptionStatus status
) {
}
