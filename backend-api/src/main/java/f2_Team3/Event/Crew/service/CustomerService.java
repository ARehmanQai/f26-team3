package f2_Team3.Event.Crew.service;

import f2_Team3.Event.Crew.entity.Customer;
import f2_Team3.Event.Crew.repository.CustomerRepository;
import f2_Team3.Event.Crew.dto.CustomerDTO;
import f2_Team3.Event.Crew.service.NotFoundException;
import org.springframework.security.crypto.password.PasswordEncoder;

import org.springframework.stereotype.Service;

@Service
public class CustomerService {

    private final CustomerRepository CustomerRepository;
    private final PasswordEncoder passwordEncoder;

    public CustomerService(CustomerRepository CustomerRepository, PasswordEncoder passwordEncoder) {
        this.CustomerRepository = CustomerRepository;
        this.passwordEncoder = passwordEncoder;
    }

    public CustomerDTO createCustomer(CustomerDTO customerDTO) {

        if (CustomerRepository.existsByEmailIgnoreCase(customerDTO.getEmail())) {
    throw new IllegalArgumentException("An account with this email already exists.");
}

    Customer customer = new Customer();

    customer.setName(customerDTO.getName());
    customer.setEmail(customerDTO.getEmail());
    customer.setPassWord(passwordEncoder.encode(customerDTO.getPassWord()));
    customer.setPhoneNumber(customerDTO.getPhoneNumber());

    Customer savedCustomer = CustomerRepository.save(customer);

    CustomerDTO response = new CustomerDTO(
            savedCustomer.getName(),
            savedCustomer.getEmail(),
            savedCustomer.getPhoneNumber()
    );

    response.setId(savedCustomer.getId());

    return response;
}

public CustomerDTO updateCustomer(Long id, CustomerDTO customerDTO) {
    Customer customer = CustomerRepository.findById(id)
            .orElseThrow(() -> new NotFoundException("404 Not Found"));

    customer.setName(customerDTO.getName());
    customer.setEmail(customerDTO.getEmail());

    if (!customer.getEmail().equalsIgnoreCase(customerDTO.getEmail())
        && CustomerRepository.existsByEmailIgnoreCase(customerDTO.getEmail())) {
    throw new IllegalArgumentException("An account with this email already exists.");
    }

    if (customerDTO.getPassWord() != null && !customerDTO.getPassWord().isBlank()) {

    customer.setPassWord(passwordEncoder.encode(customerDTO.getPassWord()));
        }

    customer.setPhoneNumber(customerDTO.getPhoneNumber());

    Customer updatedCustomer = CustomerRepository.save(customer);

    CustomerDTO response = new CustomerDTO(
            updatedCustomer.getName(),
            updatedCustomer.getEmail(),
            updatedCustomer.getPhoneNumber()
    );

    response.setId(updatedCustomer.getId());

    return response;
}

public CustomerDTO getCustomerById(Long id) {
    Customer customer = CustomerRepository.findById(id)
            .orElseThrow(() -> new NotFoundException("404 Not Found"));

    CustomerDTO response = new CustomerDTO(
            customer.getName(),
            customer.getEmail(),
            customer.getPhoneNumber()
    );

    response.setId(customer.getId());

    return response;
}

public void deleteCustomer(Long id) {
    Customer customer = CustomerRepository.findById(id)
            .orElseThrow(() -> new NotFoundException("404 Not Found"));

    CustomerRepository.delete(customer);
}

public CustomerDTO getCustomerByEmail(String email) {
    Customer customer = CustomerRepository.findByEmail(email)
        .orElseThrow(() -> new NotFoundException("404 Not Found"));

    CustomerDTO response = new CustomerDTO(
        customer.getName(),
        customer.getEmail(),
        customer.getPhoneNumber()
    );

    response.setId(customer.getId());

    return response;
}

}
