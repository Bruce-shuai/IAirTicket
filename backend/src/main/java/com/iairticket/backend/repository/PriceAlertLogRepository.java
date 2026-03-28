package com.iairticket.backend.repository;

import com.iairticket.backend.entity.PriceAlertLogEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PriceAlertLogRepository extends JpaRepository<PriceAlertLogEntity, Long> {
}
