package f2_Team3.Event.Crew.mvc;

import f2_Team3.Event.Crew.dto.ProviderBookingDTO;
import f2_Team3.Event.Crew.dto.ProviderAvailabilityDTO;
import f2_Team3.Event.Crew.dto.TimeSlotDTO;
import f2_Team3.Event.Crew.service.BookedServicesService;
import f2_Team3.Event.Crew.service.NotFoundException;
import f2_Team3.Event.Crew.service.ProviderService;
import f2_Team3.Event.Crew.service.ReviewService;
import f2_Team3.Event.Crew.service.TimeSlotService;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import java.time.LocalDateTime;
import java.util.List;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class ProviderActivityPageController {

    private static final String PROVIDER_ID_SESSION_KEY = "providerId";

    private final ProviderService providerService;
    private final BookedServicesService bookedServicesService;
    private final TimeSlotService timeSlotService;
    private final ReviewService reviewService;

    public ProviderActivityPageController(
            ProviderService providerService,
            BookedServicesService bookedServicesService,
            TimeSlotService timeSlotService,
            ReviewService reviewService) {
        this.providerService = providerService;
        this.bookedServicesService = bookedServicesService;
        this.timeSlotService = timeSlotService;
        this.reviewService = reviewService;
    }

    @GetMapping("/provider/bookings")
    public String showBookings(
            HttpSession session,
            Model model,
            RedirectAttributes redirectAttributes) {
        Long providerId = providerId(session);
        if (providerId == null) {
            return redirectToLogin(redirectAttributes);
        }

        List<ProviderBookingDTO> bookings =
                bookedServicesService.getBookingsByProviderId(providerId);
        LocalDateTime now = LocalDateTime.now();
        model.addAttribute("provider", providerService.getProviderById(providerId));
        model.addAttribute("upcomingBookings", bookings.stream()
                .filter(booking -> isUpcoming(booking, now))
                .toList());
        model.addAttribute("pastBookings", bookings.stream()
                .filter(booking -> !isUpcoming(booking, now))
                .toList());
        return "provider/bookings";
    }

    @GetMapping("/provider/availability")
    public String showAvailability(
            HttpSession session,
            Model model,
            RedirectAttributes redirectAttributes) {
        Long providerId = providerId(session);
        if (providerId == null) {
            return redirectToLogin(redirectAttributes);
        }

        model.addAttribute("provider", providerService.getProviderById(providerId));
        model.addAttribute("availabilitySlots",
                timeSlotService.getAvailableTimeSlotsByProviderId(providerId)
                        .stream()
                        .map(slot -> new ProviderAvailabilityDTO(
                                slot.getId(),
                                slot.getStartTime(),
                                slot.getEndTime()))
                        .toList());
        model.addAttribute("timeSlotForm", new TimeSlotDTO());
        return "provider/availability";
    }

    @PostMapping("/provider/timeslots")
    public String createAvailability(
            @Valid @ModelAttribute("timeSlotForm") TimeSlotDTO timeSlotForm,
            BindingResult bindingResult,
            HttpSession session,
            RedirectAttributes redirectAttributes) {
        Long providerId = providerId(session);
        if (providerId == null) {
            return redirectToLogin(redirectAttributes);
        }
        if (bindingResult.hasErrors()) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    "Enter a future start and end time.");
            return "redirect:/provider/availability";
        }

        try {
            timeSlotService.createProviderAvailableTimeSlot(
                    providerId, timeSlotForm);
        } catch (IllegalArgumentException exception) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", exception.getMessage());
            return "redirect:/provider/availability";
        } catch (NotFoundException exception) {
            return redirectToLogin(redirectAttributes);
        }
        redirectAttributes.addFlashAttribute("successMessage",
                "Your availability has been added for customers to book.");
        return "redirect:/provider/availability";
    }

    @GetMapping("/provider/reviews")
    public String showReviews(
            HttpSession session,
            Model model,
            RedirectAttributes redirectAttributes) {
        Long providerId = providerId(session);
        if (providerId == null) {
            return redirectToLogin(redirectAttributes);
        }

        model.addAttribute("provider", providerService.getProviderById(providerId));
        model.addAttribute("reviews",
                reviewService.getReviewsByProviderId(providerId));
        return "provider/reviews";
    }

    @PostMapping("/provider/reviews/{reviewId}/reply")
    public String replyToReview(
            @PathVariable Long reviewId,
            @RequestParam String replyText,
            HttpSession session,
            RedirectAttributes redirectAttributes) {
        Long providerId = providerId(session);
        if (providerId == null) {
            return redirectToLogin(redirectAttributes);
        }

        try {
            reviewService.replyToReview(providerId, reviewId, replyText);
        } catch (IllegalArgumentException exception) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", exception.getMessage());
            return "redirect:/provider/reviews";
        } catch (NotFoundException exception) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    "That review is not available in your provider account.");
            return "redirect:/provider/reviews";
        }
        redirectAttributes.addFlashAttribute("successMessage",
                "Your reply has been saved.");
        return "redirect:/provider/reviews";
    }

    private Long providerId(HttpSession session) {
        Object value = session.getAttribute(PROVIDER_ID_SESSION_KEY);
        return value instanceof Long id ? id : null;
    }

    private String redirectToLogin(RedirectAttributes redirectAttributes) {
        redirectAttributes.addFlashAttribute("errorMessage",
                "Log in as a provider to view this page.");
        return "redirect:/provider/login";
    }

    private boolean isUpcoming(ProviderBookingDTO booking, LocalDateTime now) {
        return booking.getStartTime() != null
                && booking.getStartTime().isAfter(now)
                && !"CANCELLED".equalsIgnoreCase(booking.getStatus())
                && !"COMPLETED".equalsIgnoreCase(booking.getStatus());
    }
}
