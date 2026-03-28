package com.iairticket.backend.service;

import com.iairticket.backend.dto.CreateSubscriptionRequest;
import com.iairticket.backend.dto.SubscriptionResponse;
import com.iairticket.backend.dto.UpdateSubscriptionRequest;
import com.iairticket.backend.enums.CabinType;
import com.iairticket.backend.enums.SubscriptionStatus;
import jakarta.annotation.PostConstruct;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicLong;
import org.springframework.stereotype.Service;

@Service
public class SubscriptionService {

    private final Map<Long, SubscriptionResponse> storage = new ConcurrentHashMap<>();
    private final AtomicLong idGenerator = new AtomicLong(1000);

    @PostConstruct
    void seed() {
        SubscriptionResponse demo = new SubscriptionResponse(
            1001L,
            "Shanghai",
            "Tokyo",
            LocalDate.now().plusDays(10),
            CabinType.ECONOMY,
            new BigDecimal("1200"),
            SubscriptionStatus.ACTIVE,
            LocalDateTime.now().minusDays(2)
        );
        storage.put(demo.id(), demo);
        idGenerator.set(1001L);
    }

    public List<SubscriptionResponse> list() {
        return storage.values().stream()
            .sorted(Comparator.comparing(SubscriptionResponse::createdAt).reversed())
            .toList();
    }

    public SubscriptionResponse create(CreateSubscriptionRequest request) {
        long id = idGenerator.incrementAndGet();
        SubscriptionResponse response = new SubscriptionResponse(
            id,
            request.departureCity(),
            request.arrivalCity(),
            request.departureDate(),
            request.cabinType(),
            request.targetPrice(),
            SubscriptionStatus.ACTIVE,
            LocalDateTime.now()
        );
        storage.put(id, response);
        return response;
    }

    public SubscriptionResponse update(Long id, UpdateSubscriptionRequest request) {
        SubscriptionResponse existing = storage.get(id);
        if (existing == null) {
            throw new IllegalArgumentException("Subscription not found: " + id);
        }

        SubscriptionResponse updated = new SubscriptionResponse(
            existing.id(),
            existing.departureCity(),
            existing.arrivalCity(),
            existing.departureDate(),
            existing.cabinType(),
            request.targetPrice() != null ? request.targetPrice() : existing.targetPrice(),
            request.status() != null ? request.status() : existing.status(),
            existing.createdAt()
        );
        storage.put(id, updated);
        return updated;
    }

    public void delete(Long id) {
        storage.remove(id);
    }

    public List<SubscriptionResponse> getAllAsList() {
        return new ArrayList<>(storage.values());
    }
}
