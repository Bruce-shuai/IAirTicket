package com.iairticket.backend.controller;

import com.iairticket.backend.dto.AlertLogResponse;
import com.iairticket.backend.dto.AlertTestResponse;
import com.iairticket.backend.dto.TestAlertRequest;
import com.iairticket.backend.service.AlertService;
import jakarta.validation.Valid;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/alerts")
public class AlertController {

    private final AlertService alertService;

    public AlertController(AlertService alertService) {
        this.alertService = alertService;
    }

    @PostMapping("/test")
    public AlertTestResponse triggerTest(@Valid @RequestBody TestAlertRequest request) {
        return alertService.triggerTest(request);
    }

    @GetMapping("/logs")
    public List<AlertLogResponse> logs() {
        return alertService.listLogs();
    }
}
