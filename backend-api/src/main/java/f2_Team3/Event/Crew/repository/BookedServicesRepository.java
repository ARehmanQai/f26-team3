package f2_Team3.Event.Crew.repository;

import f2_Team3.Event.Crew.entity.BookedServices;
import org.springframework.data.jpa.repository.JpaRepository;


public interface BookedServicesRepository extends JpaRepository<BookedServices, Long> {
    boolean existsByEventService_Id(Long eventServiceId);

    java.util.List<BookedServices> findByEventService_Provider_Id(Long providerId);

    boolean existsByCustomer_IdAndEventService_IdAndStatusIgnoreCase(Long customerId, Long eventServiceId, String status);

    java.util.List<BookedServices> findByCustomer_Id(Long customerId);

    java.util.List<BookedServices> findByEventService_Provider_IdOrderByTimeSlot_StartTimeAsc(Long providerId);

    java.util.Optional<BookedServices> findFirstByCustomer_IdAndEventService_IdOrderByIdDesc(
            Long customerId, Long eventServiceId);

    boolean existsByTimeSlot_IdAndStatusNotIgnoreCase(Long timeSlotId, String status);
}
