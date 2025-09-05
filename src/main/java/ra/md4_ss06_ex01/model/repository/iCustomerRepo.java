package ra.md4_ss06_ex01.model.repository;

import ra.md4_ss06_ex01.model.entity.Customer;

public interface iCustomerRepo {
     Customer isLoggedIn(String username, String password);
}
