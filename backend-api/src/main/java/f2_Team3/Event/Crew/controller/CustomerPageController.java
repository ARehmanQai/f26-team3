package f2_Team3.Event.Crew.controller;

import f2_Team3.Event.Crew.service.EventServiceService;
import f2_Team3.Event.Crew.service.ReviewService;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import f2_Team3.Event.Crew.service.CustomerService;
import f2_Team3.Event.Crew.dto.CustomerDTO;

import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContext;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.web.context.SecurityContextRepository;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.security.core.Authentication;

import f2_Team3.Event.Crew.service.TimeSlotService;
import f2_Team3.Event.Crew.dto.EventServiceDTO;
import f2_Team3.Event.Crew.dto.ReviewDTO;
import f2_Team3.Event.Crew.service.BookedServicesService;
import f2_Team3.Event.Crew.dto.BookedServicesDTO;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Map;
import f2_Team3.Event.Crew.service.ReviewService;

@Controller
public class CustomerPageController {
    private final EventServiceService eventServiceService;
    private final CustomerService customerService;
    private final UserDetailsService userDetailsService;
    private final SecurityContextRepository securityContextRepository;
    private final TimeSlotService timeSlotService;
    private final BookedServicesService bookedServicesService;
    private final ReviewService reviewService;

    public CustomerPageController(CustomerService customerService,  EventServiceService eventServiceService, 
        UserDetailsService userDetailsService, SecurityContextRepository securityContextRepository, 
        TimeSlotService timeSlotService, BookedServicesService bookedServicesService, ReviewService reviewService) {
        this.customerService = customerService;
        this.eventServiceService = eventServiceService;
        this.userDetailsService = userDetailsService;
        this.securityContextRepository = securityContextRepository;
        this.timeSlotService = timeSlotService;
        this.bookedServicesService = bookedServicesService;
        this.reviewService = reviewService;
    }

    @GetMapping("/customer/profile")
    public String showProfile(Authentication authentication, Model model) {

        CustomerDTO customer = customerService.getCustomerByEmail(authentication.getName());

    model.addAttribute("customer", customer);

    return "customer/profile";
}

    @GetMapping("/customer/dashboard")
    public String showDashboard(Authentication authentication, Model model) {

        CustomerDTO customer = customerService.getCustomerByEmail(
        authentication.getName()
    );

    model.addAttribute("customer", customer);

    return "customer/dashboard";
}

    @PostMapping("/customer/profile")
    public String updateProfile(
        Authentication authentication,
        @RequestParam String name,
        @RequestParam String email,
        @RequestParam String phoneNumber,
        @RequestParam(required = false) String password,
        HttpServletRequest request,
        HttpServletResponse response,
        RedirectAttributes redirectAttributes) {

    CustomerDTO customer = customerService.getCustomerByEmail(authentication.getName());

    Long id = customer.getId();

    customer.setName(name);
    customer.setEmail(email);
    customer.setPhoneNumber(phoneNumber);

    if (password != null && !password.isBlank()) {
        customer.setPassWord(password);
    }

    try {
        customerService.updateCustomer(id, customer);
}   catch (IllegalArgumentException | DataIntegrityViolationException exception) {
         redirectAttributes.addFlashAttribute("errorMessage", "An account with this email already exists.");
    return "redirect:/customer/profile";
}

    UserDetails updatedUser = userDetailsService.loadUserByUsername(email);

    Authentication newAuthentication = new UsernamePasswordAuthenticationToken(
                updatedUser,
                null,
                updatedUser.getAuthorities()
        );

    SecurityContext context = SecurityContextHolder.createEmptyContext();
    context.setAuthentication(newAuthentication);

    SecurityContextHolder.setContext(context);

    securityContextRepository.saveContext(context, request, response);

    redirectAttributes.addFlashAttribute("successMessage", "Your profile has been updated successfully.");

    return "redirect:/customer/profile";
}
    @GetMapping("/customer/services")
        public String showServices(Authentication authentication, Model model) {

        if (authentication != null && authentication.isAuthenticated()) {
            CustomerDTO customer = customerService.getCustomerByEmail(authentication.getName());
            model.addAttribute("customer", customer);
        }

        model.addAttribute("services", eventServiceService.getAllServices("ACTIVE"));

        return "customer/services";

        }

    @GetMapping("/customer/services/{id}/book")
        public String showBookingPage(

            @PathVariable Long id,
            Authentication authentication,
            Model model) {

    CustomerDTO customer = customerService.getCustomerByEmail(authentication.getName());
    EventServiceDTO service = eventServiceService.getServiceById(id);


    DateTimeFormatter dateFormatter =
            DateTimeFormatter.ofPattern("MMMM d, yyyy");

    DateTimeFormatter timeFormatter =
            DateTimeFormatter.ofPattern("h:mm a");

    List<Map<String, Object>> formattedTimeSlots =
            service.getProviderId() == null
                    ? List.of()
                    : timeSlotService.getAvailableTimeSlotsByProviderId(service.getProviderId())
                    .stream()
                    .map(slot -> Map.<String, Object>of(
                            "id", slot.getId(),
                            "date", slot.getStartTime().format(dateFormatter),
                            "startTime", slot.getStartTime().format(timeFormatter),
                            "endTime", slot.getEndTime().format(timeFormatter)
                    ))
                    .toList();



    model.addAttribute("customer", customer);
    model.addAttribute("service", service);
    model.addAttribute("timeSlots", formattedTimeSlots);

    return "customer/book-service";
}

    @PostMapping("/customer/services/{id}/book")
        public String submitBooking(
            @PathVariable Long id,
            @RequestParam Long timeSlotId,
            @RequestParam String location,
            @RequestParam String notes,
            Authentication authentication,
            RedirectAttributes redirectAttributes) {

                if (authentication == null) {
    return "redirect:/customer/login";
}


                CustomerDTO customer = customerService.getCustomerByEmail(authentication.getName());

                BookedServicesDTO booking = new BookedServicesDTO(customer.getId(), id, "BOOKED", notes, location);


            booking.setTimeSlotId(timeSlotId);

            try {
                bookedServicesService.bookService(booking);
            } catch (ResponseStatusException exception) {
                redirectAttributes.addFlashAttribute(
                        "errorMessage",
                        exception.getReason() == null
                                ? "That appointment time is no longer available. Please choose another."
                                : exception.getReason());
                return "redirect:/customer/services/" + id + "/book";
            }

            redirectAttributes.addFlashAttribute(
                "successMessage",
                "Your service has been successfully booked!");

        return "redirect:/customer/dashboard";


    }

    @GetMapping("/customer/bookings")
        public String showBookings(Authentication authentication, Model model) {

                if (authentication == null) {
        return "redirect:/customer/login";
    }


            CustomerDTO customer = customerService.getCustomerByEmail(authentication.getName());

            DateTimeFormatter dateFormatter = DateTimeFormatter.ofPattern("MMMM d, yyyy");
            DateTimeFormatter timeFormatter = DateTimeFormatter.ofPattern("h:mm a");

                 List<Map<String, Object>> formattedBookings = 
                    bookedServicesService.getBookingsByCustomerId(customer.getId())
                    .stream()
                    .map(booking -> Map.<String, Object>of(
                        "id", booking.getId(),
                        "service", booking.getEventService(),
                        "status", booking.getStatus(),
                        "location", booking.getLocation(),
                        "notes", booking.getNotes(),
                        "date", booking.getTimeSlot().getStartTime().format(dateFormatter),
                        "startTime", booking.getTimeSlot().getStartTime().format(timeFormatter),
                        "endTime", booking.getTimeSlot().getEndTime().format(timeFormatter)
                ))
                .toList();

        model.addAttribute("customer", customer);

        model.addAttribute("bookings", formattedBookings);

    return "customer/bookings";
}

    @GetMapping("/customer/services/{id}/review")
        public String showReviewForm(
        @PathVariable Long id,
        Authentication authentication,
        Model model) {

                CustomerDTO customer = customerService.getCustomerByEmail(authentication.getName());

    EventServiceDTO service = eventServiceService.getServiceById(id);

    model.addAttribute("customer", customer);
    model.addAttribute("service", service);
    model.addAttribute("review", new ReviewDTO());

    return "customer/review";
}

    @PostMapping("/customer/services/{id}/review")
        public String submitReview(
        @PathVariable Long id,
        @ModelAttribute ReviewDTO reviewDTO,
        Authentication authentication,
        RedirectAttributes redirectAttributes) {

            if (authentication == null) {
        return "redirect:/customer/login";
}

            CustomerDTO customer = customerService.getCustomerByEmail(authentication.getName());
            reviewDTO.setCustomerId(customer.getId());
            
            try {
                reviewService.submitReview(id, reviewDTO);

                redirectAttributes.addFlashAttribute("successMessage", "Your review was submitted successfully!");

        return "redirect:/customer/bookings";

    } catch (IllegalArgumentException e) {

        redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());

        return "redirect:/customer/services/" + id + "/review";
    }
}

@PostMapping("/customer/bookings/{id}/cancel")
public String cancelBooking(
        @PathVariable Long id,
        Authentication authentication,
        RedirectAttributes redirectAttributes) {

    CustomerDTO customer = customerService.getCustomerByEmail(authentication.getName());

    try {
        bookedServicesService.cancelBooking(customer.getId(), id);

        redirectAttributes.addFlashAttribute(
                "successMessage", "Your booking has been cancelled.");

    } catch (ResponseStatusException e) {
        redirectAttributes.addFlashAttribute(
                "errorMessage", e.getReason());
    }

    return "redirect:/customer/bookings";
}

}