package f2_Team3.Event.Crew.service;

import f2_Team3.Event.Crew.dto.TimeSlotDTO;
import f2_Team3.Event.Crew.entity.Provider;
import f2_Team3.Event.Crew.entity.TimeSlot;
import f2_Team3.Event.Crew.repository.ProviderRepository;
import f2_Team3.Event.Crew.repository.TimeSlotRepository;

import java.time.LocalDateTime;
import java.util.List;

import org.springframework.stereotype.Service;

@Service
public class TimeSlotService {

    private final TimeSlotRepository timeSlotRepository;
    private final ProviderRepository providerRepository;

    public TimeSlotService(
            TimeSlotRepository timeSlotRepository,
            ProviderRepository providerRepository) {
        this.timeSlotRepository = timeSlotRepository;
        this.providerRepository = providerRepository;
    }

    public List<TimeSlot> getTimeSlotsByProviderId(Long providerId) {
        return timeSlotRepository.findByProvider_Id(providerId);
    }

    public List<TimeSlot> getAvailableTimeSlotsByProviderId(Long providerId) {
        return timeSlotRepository.findAvailableByProviderId(
                providerId, LocalDateTime.now());
    }

    public TimeSlot createProviderAvailableTimeSlot(
            Long providerId,
            TimeSlotDTO timeSlotDTO) {
        Provider provider = providerRepository.findById(providerId)
                .orElseThrow(() ->
                        new NotFoundException("Provider not found: " + providerId));

        TimeSlot timeSlot = new TimeSlot(
                timeSlotDTO.getStartTime(),
                timeSlotDTO.getEndTime());
        timeSlot.setProvider(provider);
        validateTimes(timeSlot);

        if (timeSlotRepository
                .existsByProvider_IdAndStartTimeLessThanAndEndTimeGreaterThan(
                        providerId,
                        timeSlot.getEndTime(),
                        timeSlot.getStartTime())) {
            throw new IllegalArgumentException(
                    "This time overlaps an existing availability slot.");
        }

        return timeSlotRepository.save(timeSlot);
    }

    public TimeSlot createTimeSlot(TimeSlot timeSlot) {

        validateTimes(timeSlot);
        return timeSlotRepository.save(timeSlot);
    }

    public TimeSlot updateTimeSlot(Long id, TimeSlot updatedTimeSlot) {
        TimeSlot existingTimeSlot = timeSlotRepository.findById(id).orElseThrow(() -> new NotFoundException("Time slot not found"));

        validateTimes(updatedTimeSlot);

        existingTimeSlot.setStartTime(updatedTimeSlot.getStartTime());
        existingTimeSlot.setEndTime(updatedTimeSlot.getEndTime());

        return timeSlotRepository.save(existingTimeSlot);
    }

    private void validateTimes(TimeSlot timeSlot) {
        if (timeSlot.getStartTime() == null || timeSlot.getEndTime() == null) {
            throw new IllegalArgumentException(
                    "Start time and end time are required.");
        }
        if (!timeSlot.getStartTime().isAfter(LocalDateTime.now())) {
            throw new IllegalArgumentException(
                    "Availability must start in the future.");
        }
        if (!timeSlot.getEndTime().isAfter(timeSlot.getStartTime())) {
            throw new IllegalArgumentException(
                    "End time must be after start time.");
        }
    }
}
