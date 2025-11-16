package com.restaurant.dao;
import com.restaurant.model.User; import java.sql.PreparedStatement; import java.sql.ResultSet;
public class UserDAO extends DAO {
    public UserDAO() { super(); }
    public User checkLogin(String username, String password) {
        User user = null; String sql = "SELECT * FROM tbluser WHERE username = ? AND password = ?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username); ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                user = new User(); user.setId(rs.getInt("id")); user.setFullName(rs.getString("fullName")); user.setUsername(rs.getString("username")); user.setRole(rs.getString("role")); user.setEmail(rs.getString("email")); user.setPhoneNumber(rs.getString("phoneNumber"));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return user;
    }
}