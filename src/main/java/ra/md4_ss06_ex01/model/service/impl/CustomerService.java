package ra.md4_ss06_ex01.model.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import ra.md4_ss06_ex01.model.entity.Customer;
import ra.md4_ss06_ex01.model.repository.impl.CustomerRepoImpl;
import ra.md4_ss06_ex01.model.service.iCustomerService;
@Service
public class CustomerService implements iCustomerService {
    @Autowired
    CustomerRepoImpl customerRepo;
    @Override
    public Customer isLoggedIn(String username, String password) {
        return customerRepo.isLoggedIn(username, password);
    }
}
