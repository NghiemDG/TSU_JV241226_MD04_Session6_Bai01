package ra.md4_ss06_ex01.model.repository.impl;

import org.springframework.stereotype.Repository;
import ra.md4_ss06_ex01.model.entity.Customer;
import ra.md4_ss06_ex01.model.repository.iCustomerRepo;
import ra.md4_ss06_ex01.model.utils.ConnectionDB;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
@Repository
public class CustomerRepoImpl implements iCustomerRepo {
    @Override
    public Customer isLoggedIn(String username, String password) {
        Connection conn = null;
        CallableStatement cstmt = null;
        ResultSet rs = null;
        Customer customer = null;
        try {
            conn = ConnectionDB.openConnection();
            cstmt = conn.prepareCall("{call login(?, ?)}");
            cstmt.setString(1, username);
            cstmt.setString(2, password);
            rs = cstmt.executeQuery();
            while (rs.next()) {
               Customer c = new Customer();
               c.setId(rs.getInt("id"));
               c.setUsername(rs.getString("username"));
               c.setPassword(rs.getString("password"));
               c.setPhone(rs.getString("phone"));
               c.setAddress(rs.getString("address"));
               c.setGender(rs.getString("gender"));
               c.setEmail(rs.getString("email"));
               c.setRole(Customer.Role.valueOf(rs.getString("role")));
               customer = c;
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        } finally {
            ConnectionDB.closeConnection(conn, cstmt);
        }
        return customer;
    }
}
