package com.iairticket.backend.controller;

import com.iairticket.backend.dto.FlightSearchResponse;
import com.iairticket.backend.dto.PriceTrendResponse;
import com.iairticket.backend.dto.SnapshotResponse;
import com.iairticket.backend.service.FlightService;
import java.time.LocalDate;
import java.util.List;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api")
public class FlightController {

    private final FlightService flightService;

    public FlightController(FlightService flightService) {
        this.flightService = flightService;
    }

    @GetMapping("/flights/search")
    public FlightSearchResponse search(
        @RequestParam String departureCity,
        @RequestParam String arrivalCity,
        @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate departureDate
    ) {
        return flightService.search(departureCity, arrivalCity, departureDate);
    }

    @GetMapping("/subscriptions/{id}/trend")
    public PriceTrendResponse trend(@PathVariable Long id) {
        return flightService.getTrend(id);
    }

    @GetMapping("/subscriptions/{id}/snapshots")
    public List<SnapshotResponse> snapshots(@PathVariable Long id) {
        return flightService.getSnapshots(id);
    }
}
