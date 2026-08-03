package dev.danvega.cfml;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class HomeController {

    @GetMapping("/")
    public String home(@RequestParam(defaultValue = "World") String name, Model model) {
        model.addAttribute("title", "CFML on Spring Boot");
        model.addAttribute("name", name);
        model.addAttribute("frameworks", List.of("Spring MVC", "Spring Data", "Spring Security"));
        model.addAttribute("showDetails", true);
        return "home"; // resolves to classpath:/templates/home.cfm
    }
}
