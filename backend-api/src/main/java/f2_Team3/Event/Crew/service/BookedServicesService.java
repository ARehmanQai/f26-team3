package f2_Team3.Event.Crew.service;

import java.time.LocalDateTime;
import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import f2_Team3.Event.Crew.dto.BookedServicesDTO;
import f2_Team3.Event.Crew.dto.ProviderBookingDTO;
import f2_Team3.Event.Crew.dto.TimeSlotDTO;
import f2_Team3.Event.Crew.entity.BookedServices;
import f2_Team3.Event.Crew.entity.Customer;
import f2_Team3.Event.Crew.entity.EventService;
import f2_Team3.Event.Crew.entity.Provider;
import f2_Team3.Event.Crew.entity.TimeSlot;
import f2_Team3.Event.Crew.repository.BookedServicesRepository;
import f2_Team3.Event.Crew.repository.CustomerRepository;
import f2_Team3.Event.Crew.repository.EventServiceRepository;
import f2_Team3.Event.Crew.repository.TimeSlotRepository;

@Service
public class BookedServicesService {

    private final BookedServicesRepository bookedServicesRepository;
    private final CustomerRepository customerRepository;
    private final EventServiceRepository eventServiceRepository;
    private final TimeSlotRepository timeSlotRepository;
    private final TimeSlotService timeSlotService;

    public BookedServicesService(BookedServicesRepository bookedServicesRepository, CustomerRepository customerRepository, EventServiceRepository eventServiceRepository, TimeSlotRepository timeSlotRepository, TimeSlotService timeSlotService) {
        this.bookedServicesRepository = bookedServicesRepository;
        this.customerRepository = customerRepository;
        this.eventServiceRepository = eventServiceRepository;
        this.timeSlotRepository = timeSlotRepository;
        this.timeSlotService = timeSlotService;
    }

    @Transactional
    public BookedServicesDTO bookService(BookedServicesDTO bookedServicesDTO) {

        Customer customer = customerRepository.findById(bookedServicesDTO.getCustomerId())
                .orElseThrow(() -> new NotFoundException("Customer not found"));

        EventService eventService =
                eventServiceRepository.findById(bookedServicesDTO.getEventServiceId())
                        .orElseThrow(() ->
                                new NotFoundException("Event service not found"));

        TimeSlot timeSlot = timeSlotRepository
                .findByIdForUpdate(bookedServicesDTO.getTimeSlotId())
                .orElseThrow(() -> new NotFoundException("Time slot not found"));

        Provider provider = eventService.getProvider();
        if (provider == null || timeSlot.getProvider() == null
                || !provider.getId().equals(timeSlot.getProvider().getId())) {
            throw new ResponseStatusException(
                    HttpStatus.CONFLICT,
                    "The selected time slot is not offered by this service provider.");
        }

        validateBookingTimes(timeSlot.getStartTime(), timeSlot.getEndTime());

        if (bookedServicesRepository.existsByTimeSlot_IdAndStatusNotIgnoreCase(
                timeSlot.getId(), "CANCELLED")) {
            throw new ResponseStatusException(
                    HttpStatus.CONFLICT,
                    "The selected time slot is no longer available.");
        }

        BookedServices booking = new BookedServices(
                "BOOKED",
                bookedServicesDTO.getNotes(),
                bookedServicesDTO.getLocation(),
                customer,
                eventService,
                timeSlot);

        BookedServices savedBooking = bookedServicesRepository.save(booking);

        BookedServicesDTO response = new BookedServicesDTO(
                savedBooking.getCustomer().getId(),
                savedBooking.getEventService().getId(),
                savedBooking.getStatus(),
                savedBooking.getNotes(),
                savedBooking.getLocation());

        response.setId(savedBooking.getId());
        response.setTimeSlotId(savedBooking.getTimeSlot().getId());

        return response;
    }

    @Transactional(readOnly = true)
    public List<ProviderBookingDTO> getBookingsByProviderId(Long providerId) {
        return bookedServicesRepository
                .findByEventService_Provider_IdOrderByTimeSlot_StartTimeAsc(providerId)
                .stream()
                .map(booking -> new ProviderBookingDTO(
                        booking.getId(),
                        booking.getCustomer().getName(),
                        booking.getCustomer().getEmail(),
                        booking.getCustomer().getPhoneNumber(),
                        booking.getEventService().getName(),
                        booking.getEventService().getPrice(),
                        booking.getStatus(),
                        booking.getLocation(),
                        booking.getNotes(),
                        booking.getTimeSlot().getStartTime(),
                        booking.getTimeSlot().getEndTime()))
                .toList();
    }

    public List<BookedServices> getBookingsByCustomerId(Long customerId) {
        return bookedServicesRepository.findByCustomer_Id(customerId);
}

    @Transactional
    public void cancelBooking(Long customerId, Long bookingId) {

        BookedServices booking = bookedServicesRepository.findById(bookingId)
                .orElseThrow(() ->
                        new NotFoundException("Booking not found"));

        if (!booking.getCustomer().getId().equals(customerId)) {
            throw new NotFoundException("Booking not found");
        }

        if ("COMPLETED".equalsIgnoreCase(booking.getStatus())) {
            throw new ResponseStatusException(
                    HttpStatus.CONFLICT,
                    "A completed booking cannot be cancelled.");
        }

        booking.setStatus("CANCELLED");
        bookedServicesRepository.save(booking);
    }

    @Transactional
    public BookedServicesDTO rescheduleBooking(
            Long customerId,
            Long bookingId,
            TimeSlotDTO timeSlotDTO) {

        BookedServices booking = bookedServicesRepository.findById(bookingId)
                .orElseThrow(() ->
                        new NotFoundException("Booking not found"));

        if (!booking.getCustomer().getId().equals(customerId)) {
            throw new NotFoundException("Booking not found");
        }

        if ("CANCELLED".equalsIgnoreCase(booking.getStatus())
                || "COMPLETED".equalsIgnoreCase(booking.getStatus())) {
            throw new ResponseStatusException(
                    HttpStatus.CONFLICT,
                    "Only active bookings can be rescheduled.");
        }

        validateBookingTimes(
                timeSlotDTO.getStartTime(),
                timeSlotDTO.getEndTime());

        Provider provider = booking.getEventService().getProvider();

        if (provider == null) {
            throw new ResponseStatusException(
                    HttpStatus.CONFLICT,
                    "This event service has no provider assigned.");
        }

        ensureNoConflict(
                provider.getId(),
                timeSlotDTO.getStartTime(),
                timeSlotDTO.getEndTime(),
                bookingId);

        TimeSlot currentSlot = booking.getTimeSlot();
        TimeSlot updatedSlot;

        if (currentSlot == null) {
            // Supports an older booking that has no associated slot.
            updatedSlot = new TimeSlot(
                    timeSlotDTO.getStartTime(),
                    timeSlotDTO.getEndTime());

            updatedSlot.setProvider(provider);
            updatedSlot = timeSlotRepository.save(updatedSlot);
        } else {
            currentSlot.setStartTime(timeSlotDTO.getStartTime());
            currentSlot.setEndTime(timeSlotDTO.getEndTime());
            updatedSlot = timeSlotRepository.save(currentSlot);
        }

        booking.setTimeSlot(updatedSlot);

        return toDTO(bookedServicesRepository.save(booking));
    }

    private void validateBookingTimes(
            LocalDateTime startTime,
            LocalDateTime endTime) {

        if (startTime == null || endTime == null) {
            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Start time and end time are required.");
        }

        if (!startTime.isAfter(LocalDateTime.now())) {
            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "Start time must be in the future.");
        }

        if (!endTime.isAfter(startTime)) {
            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST,
                    "End time must be after start time.");
        }
    }

    private void ensureNoConflict(
            Long providerId,
            LocalDateTime newStart,
            LocalDateTime newEnd,
            Long bookingIdToIgnore) {

        List<BookedServices> providerBookings =
                bookedServicesRepository
                        .findByEventService_Provider_Id(providerId);

        for (BookedServices existing : providerBookings) {

            if (bookingIdToIgnore != null
                    && bookingIdToIgnore.equals(existing.getId())) {
                continue;
            }

            String status = existing.getStatus();

            if ("CANCELLED".equalsIgnoreCase(status)
                    || "COMPLETED".equalsIgnoreCase(status)) {
                continue;
            }

            TimeSlot existingSlot = existing.getTimeSlot();

            if (existingSlot == null) {
                continue;
            }

            boolean overlaps =
                    newStart.isBefore(existingSlot.getEndTime())
                    && newEnd.isAfter(existingSlot.getStartTime());

            if (overlaps) {
                throw new ResponseStatusException(
                        HttpStatus.CONFLICT,
                        "This provider already has a booking during that time.");
            }
        }
    }

    private BookedServicesDTO toDTO(BookedServices booking) {

        BookedServicesDTO dto = new BookedServicesDTO(
                booking.getCustomer().getId(),
                booking.getEventService().getId(),
                booking.getStatus(),
                booking.getNotes(),
                booking.getLocation());

        dto.setId(booking.getId());

        if (booking.getTimeSlot() != null) {
            dto.setTimeSlotId(booking.getTimeSlot().getId());
        }

        return dto;
    }
}