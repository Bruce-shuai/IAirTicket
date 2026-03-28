package com.iairticket.backend.service;

import com.iairticket.backend.dto.FlightOptionResponse;
import com.iairticket.backend.dto.FlightSearchResponse;
import com.iairticket.backend.dto.PricePointResponse;
import com.iairticket.backend.dto.PriceTrendResponse;
import com.iairticket.backend.dto.SnapshotResponse;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import org.springframework.stereotype.Service;

@Service
public class FlightService {

    public FlightSearchResponse search(String departureCity, String arrivalCity, LocalDate departureDate) {
        return new FlightSearchResponse(
            departureCity,
            arrivalCity,
            departureDate.toString(),
            List.of(
                new FlightOptionResponse("MU523", "08:35", "12:20", new BigDecimal("1156"), "CNY", "20kg checked", true),
                new FlightOptionResponse("JL876", "13:10", "16:45", new BigDecimal("1243"), "CNY", "23kg checked", true),
                new FlightOptionResponse("NH920", "19:05", "22:55", new BigDecimal("1318"), "CNY", "Hand baggage only", true)
            )
        );
    }

    public PriceTrendResponse getTrend(Long subscriptionId) {
        List<PricePointResponse> points = List.of(
            new PricePointResponse(LocalDateTime.now().minusHours(48), new BigDecimal("1398")),
            new PricePointResponse(LocalDateTime.now().minusHours(36), new BigDecimal("1286")),
            new PricePointResponse(LocalDateTime.now().minusHours(24), new BigDecimal("1204")),
            new PricePointResponse(LocalDateTime.now().minusHours(12), new BigDecimal("1128")),
            new PricePointResponse(LocalDateTime.now(), new BigDecimal("1156"))
        );

        return new PriceTrendResponse(
            subscriptionId,
            new BigDecimal("1128"),
            new BigDecimal("1234.40"),
            new BigDecimal("1156"),
            true,
            points
        );
    }

    public List<SnapshotResponse> getSnapshots(Long subscriptionId) {
        return List.of(
            new SnapshotResponse(
                "MU523",
                LocalDateTime.now().plusDays(10).withHour(8).withMinute(35),
                LocalDateTime.now().plusDays(10).withHour(12).withMinute(20),
                new BigDecimal("1156"),
                "CNY",
                "20kg checked",
                LocalDateTime.now().minusHours(6)
            ),
            new SnapshotResponse(
                "JL876",
                LocalDateTime.now().plusDays(10).withHour(13).withMinute(10),
                LocalDateTime.now().plusDays(10).withHour(16).withMinute(45),
                new BigDecimal("1243"),
                "CNY",
                "23kg checked",
                LocalDateTime.now().minusHours(3)
            ),
            new SnapshotResponse(
                "NH920",
                LocalDateTime.now().plusDays(10).withHour(19).withMinute(5),
                LocalDateTime.now().plusDays(10).withHour(22).withMinute(55),
                new BigDecimal("1318"),
                "CNY",
                "Hand baggage only",
                LocalDateTime.now().minusMinutes(40)
            )
        );
    }
}
