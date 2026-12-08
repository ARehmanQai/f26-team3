package f2_Team3.Event.Crew.service;

import f2_Team3.Event.Crew.dto.ProviderReviewDTO;
import f2_Team3.Event.Crew.dto.ReviewDTO;
import f2_Team3.Event.Crew.entity.Customer;
import f2_Team3.Event.Crew.entity.EventService;
import f2_Team3.Event.Crew.entity.Review;
import f2_Team3.Event.Crew.repository.CustomerRepository;
import f2_Team3.Event.Crew.repository.EventServiceRepository;
import f2_Team3.Event.Crew.repository.ReviewRepository;
import f2_Team3.Event.Crew.repository.BookedServicesRepository;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class ReviewService {
    private final ReviewRepository reviewRepository;
    private final CustomerRepository customerRepository;
    private final EventServiceRepository eventServiceRepository;
    private final BookedServicesRepository bookedServicesRepository;

    public ReviewService(ReviewRepository reviewRepository, CustomerRepository customerRepository, 
        EventServiceRepository eventServiceRepository, BookedServicesRepository bookedServicesRepository) {
        this.reviewRepository = reviewRepository;
        this.customerRepository = customerRepository;
        this.eventServiceRepository = eventServiceRepository;
        this.bookedServicesRepository = bookedServicesRepository;
    }

            

    public ReviewDTO submitReview(Long serviceId, ReviewDTO reviewDTO) {
        Customer customer = customerRepository.findById(reviewDTO.getCustomerId())
            .orElseThrow(() -> new NotFoundException("Customer not found"));

        EventService eventService = eventServiceRepository.findById(serviceId)
            .orElseThrow(() -> new NotFoundException("Event service not found"));

        boolean hasBooked = bookedServicesRepository.existsByCustomer_IdAndEventService_IdAndStatusIgnoreCase(
                customer.getId(), serviceId, "COMPLETED");

            if (!hasBooked) {
                    throw new IllegalArgumentException("You must book this service before reviewing it.");
            }

        boolean alreadyReviewed = reviewRepository.existsByCustomer_IdAndEventService_Id(customer.getId(), serviceId);

        if (alreadyReviewed) {
            throw new IllegalArgumentException("You have already reviewed this service.");
        }

            Review review = new Review(reviewDTO.getRating(), reviewDTO.getComments(), customer, eventService);


    Review savedReview = reviewRepository.save(review);

    ReviewDTO response = new ReviewDTO(savedReview.getCustomer().getId(), savedReview.getRating(), savedReview.getComments());


    response.setId(savedReview.getId());
    response.setReplyText(savedReview.getReplyText());

    return response;



    }

    @Transactional(readOnly = true)
    public List<ProviderReviewDTO> getReviewsByProviderId(Long providerId) {
        return reviewRepository.findByEventService_Provider_Id(providerId)
                .stream()
                .map(review -> {
                    var booking = bookedServicesRepository
                            .findFirstByCustomer_IdAndEventService_IdOrderByIdDesc(
                                    review.getCustomer().getId(),
                                    review.getEventService().getId())
                            .orElse(null);
                    return new ProviderReviewDTO(
                            review.getId(),
                            review.getCustomer().getName(),
                            review.getEventService().getName(),
                            review.getRating(),
                            review.getComments(),
                            review.getReplyText(),
                            booking == null || booking.getTimeSlot() == null
                                    ? null : booking.getTimeSlot().getStartTime(),
                            booking == null ? null : booking.getLocation());
                })
                .toList();
    }

    @Transactional
    public void replyToReview(
            Long providerId,
            Long reviewId,
            String replyText) {
        if (replyText == null || replyText.isBlank()) {
            throw new IllegalArgumentException("A reply cannot be blank.");
        }

        Review review = reviewRepository.findById(reviewId)
                .orElseThrow(() ->
                        new NotFoundException("Review not found: " + reviewId));
        if (review.getEventService().getProvider() == null
                || !review.getEventService().getProvider().getId()
                        .equals(providerId)) {
            throw new NotFoundException("Review not found: " + reviewId);
        }

        review.setReplyText(replyText.trim());
        reviewRepository.save(review);
    }

    
}

