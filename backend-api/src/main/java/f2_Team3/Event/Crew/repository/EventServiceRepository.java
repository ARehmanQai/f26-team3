package f2_Team3.Event.Crew.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import f2_Team3.Event.Crew.entity.EventService;
import java.util.List;

public interface EventServiceRepository extends JpaRepository<EventService, Long> {
    List<EventService> findByProvider_Id(Long providerId);
}