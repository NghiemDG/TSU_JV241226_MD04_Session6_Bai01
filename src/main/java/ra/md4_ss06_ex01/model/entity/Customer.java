package ra.md4_ss06_ex01.model.entity;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
public class Customer {
    private long id;
    private String username;
    private String password;
    private String phone;
    private String address;
    private String gender;
    private String email;
    private Role role;

    public enum Role{
        ADMIN,USER
    }

}
