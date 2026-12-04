package f2_Team3.Event.Crew.controller;

import f2_Team3.Event.Crew.service.EventServiceService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import f2_Team3.Event.Crew.service.CustomerService;
import f2_Team3.Event.Crew.dto.CustomerDTO;
import org.springframework.security.core.Authentication;

@Controller
public class CustomerPageController {
    private final EventServiceService eventServiceService;
    private final CustomerService customerService;

    public CustomerPageController(CustomerService customerService,  EventServiceService eventServiceService) {
        this.customerService = customerService;
        this.eventServiceService = eventServiceService;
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
        RedirectAttributes redirectAttributes) {

    CustomerDTO customer = customerService.getCustomerByEmail(authentication.getName());

    Long id = customer.getId();

    customer.setName(name);
    customer.setEmail(email);
    customer.setPhoneNumber(phoneNumber);

    if (password != null && !password.isBlank()) {
        customer.setPassWord(password);
    }

    customerService.updateCustomer(id, customer);

    redirectAttributes.addFlashAttribute("successMessage", "Your profile has been updated successfully.");

    return "redirect:/customer/profile";
}

    @GetMapping("/customer/services/{id}")
    public String showServices(@PathVariable Long id, Model model) {
        CustomerDTO customer = customerService.getCustomerById(id);

        model.addAttribute("customer", customer);
        model.addAttribute("services", eventServiceService.getAllServices("AVAILABLE"));

        return "customer/services";
}


}