package f2_Team3.Event.Crew.service;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import f2_Team3.Event.Crew.entity.Customer;
import f2_Team3.Event.Crew.repository.CustomerRepository;

@Service
public class UserProfileService implements UserDetailsService {

private final CustomerRepository customerRepository;

public UserProfileService(CustomerRepository customerRepository) {
    this.customerRepository = customerRepository;
}

@Override
public UserDetails loadUserByUsername(String email)
        throws UsernameNotFoundException {

    Customer customer = customerRepository.findByEmail(email)
            .orElseThrow(() -> new UsernameNotFoundException(
                    "Customer not found with email: " + email));

    return User.builder()
            .username(customer.getEmail())
            .password(customer.getPassWord())
            .roles("CUSTOMER")
            .build();
}
    
}
