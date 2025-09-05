package ra.md4_ss06_ex01.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import ra.md4_ss06_ex01.model.entity.Customer;
import ra.md4_ss06_ex01.model.entity.UserSession;
import ra.md4_ss06_ex01.model.service.impl.CustomerService;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/login")
public class LoginController {
    @Autowired
    CustomerService customerService;
    @GetMapping
    public String login() {
        return "login";
    }
    @PostMapping
    public String processLogin(@RequestParam String username, @RequestParam String password, Model model) {
        Customer customer = customerService.isLoggedIn(username, password);
        if (customer == null) {
            String errorMessage = "Tài khoản hoặc mật khẩu không chính xác";
            if (username.trim().isEmpty()){
                String emptyUsernameE = "Tên đăng nhập không được để trống";
                model.addAttribute("emptyUsernameE", emptyUsernameE);
            }
            if (password.trim().isEmpty()){
                String emptyPasswordE = "Mật khẩu không được để trống";
                model.addAttribute("emptyPasswordE", emptyPasswordE);
            }
            model.addAttribute("errorMessage", errorMessage);
            model.addAttribute("username", username);
            model.addAttribute("password", password);
            return "login";
        }
        else {
            UserSession.customer = customer;
            if (customer.getRole() == Customer.Role.ADMIN) {
                return "redirect:/listMovie";
            } else {
                return "redirect:/home";
            }
        }
    }
}
