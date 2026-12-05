package f2_Team3.Event.Crew.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.security.core.Authentication;

@Controller
public class HomePageController {

    @GetMapping("/")
    public String showHomePage(Authentication authentication, Model model) {

        boolean isAuthenticated = authentication != null
                && authentication.isAuthenticated();

        model.addAttribute("isAuthenticated", isAuthenticated);

        return "home";
    }
}