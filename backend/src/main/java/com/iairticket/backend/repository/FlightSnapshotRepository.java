package com.iairticket.backend.repository;

import com.iairticket.backend.entity.FlightSnapshotEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface FlightSnapshotRepository extends JpaRepository<FlightSnapshotEntity, Long> {
}
