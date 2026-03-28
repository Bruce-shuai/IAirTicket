package com.iairticket.backend.service;

import com.iairticket.backend.dto.AlertLogResponse;
import com.iairticket.backend.dto.AlertTestResponse;
import com.iairticket.backend.dto.TestAlertRequest;
import com.iairticket.backend.enums.AlertType;
import jakarta.annotation.PostConstruct;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Comparator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import org.springframework.stereotype.Service;

@Service
public class AlertService {

    private final CopyOnWriteArrayList<AlertLogResponse> logs = new CopyOnWriteArrayList<>();

    @PostConstruct
    void seed() {
        logs.add(new AlertLogResponse(1001L, AlertType.TARGET_PRICE, new BigDecimal("1128"), "IPHONE", LocalDateTime.now().minusHours(3)));
        logs.add(new AlertLogResponse(1001L, AlertType.NEW_LOWEST_IN_24H, new BigDecimal("1128"), "APPLE_WATCH", LocalDateTime.now().minusHours(2)));
        logs.add(new AlertLogResponse(1001L, AlertType.NEW_LOWEST_IN_24H, new BigDecimal("1128"), "MACBOOK", LocalDateTime.now().minusHours(2)));
    }

    public AlertTestResponse triggerTest(TestAlertRequest request) {
        logs.add(new AlertLogResponse(
            request.subscriptionId(),
            request.alertType(),
            request.triggerPrice(),
            request.sentToDevice(),
            LocalDateTime.now()
        ));

        return new AlertTestResponse("Test alert queued", request.subscriptionId(), LocalDateTime.now());
    }

    public List<AlertLogResponse> listLogs() {
        return logs.stream()
            .sorted(Comparator.comparing(AlertLogResponse::sentAt).reversed())
            .toList();
    }
}
