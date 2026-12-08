package f2_Team3.Event.Crew.repository;

import f2_Team3.Event.Crew.entity.TimeSlot;
import jakarta.persistence.LockModeType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

public interface TimeSlotRepository extends JpaRepository<TimeSlot, Long> {
    List<TimeSlot> findByProvider_Id(Long providerId);

    boolean existsByProvider_IdAndStartTimeLessThanAndEndTimeGreaterThan(
            Long providerId, LocalDateTime endTime, LocalDateTime startTime);

    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("select slot from TimeSlot slot where slot.id = :id")
    Optional<TimeSlot> findByIdForUpdate(@Param("id") Long id);

    @Query("""
            select slot from TimeSlot slot
            where slot.provider.id = :providerId
              and slot.startTime > :now
              and not exists (
                  select booking.id from BookedServices booking
                  where booking.timeSlot.id = slot.id
                    and upper(booking.status) <> 'CANCELLED'
              )
            order by slot.startTime
            """)
    List<TimeSlot> findAvailableByProviderId(
            @Param("providerId") Long providerId,
            @Param("now") LocalDateTime now);
}