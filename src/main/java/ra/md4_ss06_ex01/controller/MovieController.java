package ra.md4_ss06_ex01.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class MovieController {
    @GetMapping("/listMovie")
    public String listMovie() {
        return "listMovie";
    }
}
