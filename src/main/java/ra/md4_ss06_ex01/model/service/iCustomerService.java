package ra.md4_ss06_ex01.model.service;

import org.springframework.stereotype.Service;
import ra.md4_ss06_ex01.model.entity.Customer;

@Service
public interface iCustomerService {
    Customer isLoggedIn(String username, String password);
}
