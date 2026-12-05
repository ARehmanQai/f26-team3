package f2_Team3.Event.Crew.repository;

import f2_Team3.Event.Crew.entity.Customer;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface CustomerRepository extends JpaRepository<Customer, Long> {
    Optional<Customer> findByEmail(String email);
    boolean existsByEmailIgnoreCase(String email);

}
