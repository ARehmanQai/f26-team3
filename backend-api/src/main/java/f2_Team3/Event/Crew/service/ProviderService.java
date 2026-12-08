package f2_Team3.Event.Crew.service;

import f2_Team3.Event.Crew.entity.Provider;
import f2_Team3.Event.Crew.repository.ProviderRepository;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;

@Service
public class ProviderService {

    private final ProviderRepository providerRepository;
    private final PasswordEncoder passwordEncoder;

    public ProviderService(
            ProviderRepository providerRepository,
            PasswordEncoder passwordEncoder) {
        this.providerRepository = providerRepository;
        this.passwordEncoder = passwordEncoder;
    }

    public Provider createProvider(Provider provider) {
        if (providerRepository.existsByEmailIgnoreCase(provider.getEmail())) {
            throw new IllegalArgumentException(
                    "An account with this email already exists.");
        }
        provider.setPassword(passwordEncoder.encode(provider.getPassword()));
        return providerRepository.save(provider);
    }

    public Optional<Provider> authenticateProvider(String email, String rawPassword) {
        if (email == null || email.isBlank()
                || rawPassword == null || rawPassword.isBlank()) {
            return Optional.empty();
        }

        return providerRepository.findByEmailIgnoreCase(email.trim())
                .filter(provider -> passwordMatches(provider, rawPassword));
    }

    public List<Provider> getAllProviders() {
        return providerRepository.findAll();
    }

    public Provider getProviderById(Long id) {
        return providerRepository.findById(id)
                .orElseThrow(() ->
                        new NotFoundException("Provider not found: " + id));
    }

    public Provider updateProvider(Long id, Provider updatedProvider) {
        Provider provider = getProviderById(id);

        if (!provider.getEmail().equalsIgnoreCase(updatedProvider.getEmail())
                && providerRepository.existsByEmailIgnoreCase(updatedProvider.getEmail())) {
            throw new IllegalArgumentException(
                    "An account with this email already exists.");
        }

        provider.setName(updatedProvider.getName());
        provider.setEmail(updatedProvider.getEmail());
        provider.setServiceArea(updatedProvider.getServiceArea());
        provider.setServiceType(updatedProvider.getServiceType());
        provider.setPhoneNumber(updatedProvider.getPhoneNumber());
        provider.setProviderType(updatedProvider.getProviderType());
        if (updatedProvider.getExperience() != null) {
            provider.setExperience(updatedProvider.getExperience());
        }

        if (updatedProvider.getPassword() != null
                && !updatedProvider.getPassword().isBlank()) {
            provider.setPassword(passwordEncoder.encode(updatedProvider.getPassword()));
        }

        return providerRepository.save(provider);
    }

    private boolean passwordMatches(Provider provider, String rawPassword) {
        String storedPassword = provider.getPassword();
        if (storedPassword == null) {
            return false;
        }

        if (storedPassword.startsWith("$2a$")
                || storedPassword.startsWith("$2b$")
                || storedPassword.startsWith("$2y$")) {
            return passwordEncoder.matches(rawPassword, storedPassword);
        }

        boolean matches = MessageDigest.isEqual(
                rawPassword.getBytes(StandardCharsets.UTF_8),
                storedPassword.getBytes(StandardCharsets.UTF_8));
        if (matches) {
            provider.setPassword(passwordEncoder.encode(rawPassword));
            providerRepository.save(provider);
        }
        return matches;
    }
}