package f2_Team3.Event.Crew.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import f2_Team3.Event.Crew.entity.Provider;
import java.util.Optional;

public interface ProviderRepository extends JpaRepository<Provider, Long> {
    Optional<Provider> findByEmailIgnoreCase(String email);

    boolean existsByEmailIgnoreCase(String email);
}