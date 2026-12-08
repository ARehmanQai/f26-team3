package f2_Team3.Event.Crew.mvc;

import f2_Team3.Event.Crew.dto.EventServiceDTO;
import f2_Team3.Event.Crew.entity.Provider;
import f2_Team3.Event.Crew.service.EventServiceService;
import f2_Team3.Event.Crew.service.NotFoundException;
import f2_Team3.Event.Crew.service.ProviderService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import jakarta.servlet.http.HttpServletRequest;

@Controller
public class ProviderPageController {

    private static final String PROVIDER_ID_SESSION_KEY = "providerId";

    private final ProviderService providerService;
    private final EventServiceService eventServiceService;

    public ProviderPageController(
            ProviderService providerService,
            EventServiceService eventServiceService) {
        this.providerService = providerService;
        this.eventServiceService = eventServiceService;
    }

    @GetMapping({"/provider", "/provider/signup"})
    public String showSignup(Model model) {
        if (!model.containsAttribute("provider")) {
            model.addAttribute("provider", new Provider());
        }
        return "provider/signup";
    }

    @GetMapping("/provider/login")
    public String showProviderLogin(HttpSession session) {
        return getProviderId(session) == null
                ? "provider/login"
                : "redirect:/provider/dashboard";
    }

    @PostMapping("/provider/login")
public String loginProvider(
        @RequestParam String email,
        @RequestParam String password,
        HttpServletRequest request,
        HttpSession session) {
        return providerService.authenticateProvider(email, password)
                .map(provider -> {
                    request.changeSessionId();
                    session.setAttribute(PROVIDER_ID_SESSION_KEY, provider.getId());
                    return "redirect:/provider/dashboard";
                })
                .orElse("redirect:/provider/login?error");
    }

    @PostMapping("/provider/signup")
    public String registerProvider(
            @Validated(Provider.Registration.class)
            @ModelAttribute("provider") Provider provider,
            BindingResult bindingResult,
            String passwordConfirmation,
            HttpServletRequest request,
            HttpSession session,
            Model model) {
        if (provider.getPassword() == null || provider.getPassword().isBlank()) {
            bindingResult.rejectValue("password", "password.required",
                    "Password is required.");
        } else if (!provider.getPassword().equals(passwordConfirmation)) {
            bindingResult.rejectValue("password", "password.mismatch",
                    "Passwords do not match.");
        }

        if (bindingResult.hasErrors()) {
            model.addAttribute("formError",
                    "Please correct the highlighted account information.");
            return "provider/signup";
        }

        Provider createdProvider;
        try {
            createdProvider = providerService.createProvider(provider);
        } catch (IllegalArgumentException exception) {
            bindingResult.rejectValue("email", "email.duplicate",
                    exception.getMessage());
            model.addAttribute("formError",
                    "Please correct the highlighted account information.");
            return "provider/signup";
        }
        request.changeSessionId();
        session.setAttribute(PROVIDER_ID_SESSION_KEY, createdProvider.getId());
        return "redirect:/provider/dashboard";
    }

    @GetMapping("/provider/dashboard")
    public String showDashboard(
            HttpSession session,
            Model model,
            RedirectAttributes redirectAttributes) {
        Long providerId = getProviderId(session);
        if (providerId == null) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    "Create a provider account to manage your profile and services.");
            return "redirect:/provider/signup";
        }

        model.addAttribute("provider", providerService.getProviderById(providerId));
        model.addAttribute("services",
                eventServiceService.getServicesByProvider(providerId));
        model.addAttribute("serviceForm", new EventServiceDTO());
        return "provider/dashboard";
    }

    @PostMapping("/provider/profile")
    public String updateProfile(
            @Valid @ModelAttribute("provider") Provider provider,
            BindingResult bindingResult,
            HttpSession session,
            RedirectAttributes redirectAttributes) {
        Long providerId = getProviderId(session);
        if (providerId == null) {
            return "redirect:/provider/signup";
        }
        if (bindingResult.hasErrors()) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    "Please provide a name, valid email, phone number, service type, service area, and experience.");
            return "redirect:/provider/dashboard";
        }

        try {
            providerService.updateProvider(providerId, provider);
        } catch (IllegalArgumentException exception) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    exception.getMessage());
            return "redirect:/provider/dashboard";
        }
        redirectAttributes.addFlashAttribute("successMessage",
                "Your provider profile has been updated.");
        return "redirect:/provider/dashboard";
    }

    @PostMapping("/provider/services")
    public String createService(
            @Valid @ModelAttribute("serviceForm") EventServiceDTO serviceForm,
            BindingResult bindingResult,
            HttpSession session,
            RedirectAttributes redirectAttributes) {
        Long providerId = getProviderId(session);
        if (providerId == null) {
            return "redirect:/provider/signup";
        }
        if (bindingResult.hasErrors()) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    "Please provide a service name, description, category, price, status, and duration.");
            return "redirect:/provider/dashboard";
        }

        serviceForm.setProviderId(providerId);
        eventServiceService.createService(serviceForm);
        redirectAttributes.addFlashAttribute("successMessage",
                "Your service has been added.");
        return "redirect:/provider/dashboard";
    }

    @PostMapping("/provider/services/{serviceId}")
    public String updateService(
            @PathVariable Long serviceId,
            @Valid @ModelAttribute("serviceForm") EventServiceDTO serviceForm,
            BindingResult bindingResult,
            HttpSession session,
            RedirectAttributes redirectAttributes) {
        Long providerId = getProviderId(session);
        if (providerId == null) {
            return "redirect:/provider/signup";
        }
        if (bindingResult.hasErrors()) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    "Please provide a service name, description, category, price, status, and duration.");
            return "redirect:/provider/dashboard";
        }

        try {
            eventServiceService.updateServiceForProvider(
                    providerId, serviceId, serviceForm);
        } catch (NotFoundException exception) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    "That service could not be found in your listings.");
            return "redirect:/provider/dashboard";
        }
        redirectAttributes.addFlashAttribute("successMessage",
                "Your service has been updated.");
        return "redirect:/provider/dashboard";
    }

    @PostMapping("/provider/services/{serviceId}/delete")
    public String deleteService(
            @PathVariable Long serviceId,
            HttpSession session,
            RedirectAttributes redirectAttributes) {
        Long providerId = getProviderId(session);
        if (providerId == null) {
            return "redirect:/provider/signup";
        }

        try {
            eventServiceService.deleteServiceForProvider(providerId, serviceId);
        } catch (NotFoundException exception) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    "That service could not be found in your listings.");
            return "redirect:/provider/dashboard";
        } catch (IllegalStateException exception) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    exception.getMessage());
            return "redirect:/provider/dashboard";
        }
        redirectAttributes.addFlashAttribute("successMessage",
                "Your service has been removed.");
        return "redirect:/provider/dashboard";
    }

    @PostMapping("/provider/services/{serviceId}/status")
    public String toggleServiceStatus(
            @PathVariable Long serviceId,
            HttpSession session,
            RedirectAttributes redirectAttributes) {
        Long providerId = getProviderId(session);
        if (providerId == null) {
            return "redirect:/provider/signup";
        }

        try {
            String status = eventServiceService.toggleServiceStatusForProvider(
                    providerId, serviceId);
            redirectAttributes.addFlashAttribute("successMessage",
                    "Service status changed to " + status + ".");
        } catch (NotFoundException exception) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    "That service could not be found in your listings.");
        }
        return "redirect:/provider/dashboard";
    }

    private Long getProviderId(HttpSession session) {
        Object value = session.getAttribute(PROVIDER_ID_SESSION_KEY);
        return value instanceof Long providerId ? providerId : null;
    }
}
