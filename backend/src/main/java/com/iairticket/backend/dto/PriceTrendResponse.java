package com.iairticket.backend.dto;

import java.math.BigDecimal;
import java.util.List;

public record PriceTrendResponse(
    Long subscriptionId,
    BigDecimal lowestPrice,
    BigDecimal averagePrice,
    BigDecimal latestPrice,
    boolean lowerThanLast24Hours,
    List<PricePointResponse> points
) {
}
