package f2_Team3.Event.Crew.service;

import f2_Team3.Event.Crew.dto.ReviewDTO;
import f2_Team3.Event.Crew.entity.Customer;
import f2_Team3.Event.Crew.entity.EventService;
import f2_Team3.Event.Crew.entity.Review;
import f2_Team3.Event.Crew.repository.CustomerRepository;
import f2_Team3.Event.Crew.repository.EventServiceRepository;
import f2_Team3.Event.Crew.repository.ReviewRepository;
import f2_Team3.Event.Crew.repository.BookedServicesRepository;

import org.springframework.stereotype.Service;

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
    
}


