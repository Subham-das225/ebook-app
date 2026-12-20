package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import com.entity.User;

public class UserDAOImpl implements UserDAO {

    private final Connection conn;

    public UserDAOImpl(Connection conn) {
        this.conn = conn;
    }

    @Override
    public boolean userRegister(User us) {

        boolean f = false;

        try {
            String sql = "INSERT INTO user(name,email,phno,password) VALUES(?,?,?,?)";

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, us.getName());
            ps.setString(2, us.getEmail());
            ps.setString(3, us.getPhno());
            ps.setString(4, us.getPassword());

            f = ps.executeUpdate() == 1;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return f;
    }


    @Override
    public boolean checkPassword(int id, String password) {

        boolean f = false;

        try {
            String sql = "SELECT * FROM user WHERE id=? AND password=?";

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setInt(1, id);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                f = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return f;
    }

    @Override
    public boolean updateProfile(User us) {

        boolean f = false;

        try {
            String sql = "UPDATE user SET name=?, email=?, phno=? WHERE id=?";

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, us.getName());
            ps.setString(2, us.getEmail());
            ps.setString(3, us.getPhno());
            ps.setInt(4, us.getId());

            int i = ps.executeUpdate();

            if (i == 1) {
                f = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return f;
    }



    @Override
    public User login(String email, String password) {

        User us = null;

        try {
            String sql = "SELECT * FROM user WHERE email = ?";

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email.trim());

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                String storedPassword = rs.getString("password");

                if (password.equals(storedPassword)) {

                    us = new User();

                    us.setId(rs.getInt("id"));
                    us.setName(rs.getString("name"));
                    us.setEmail(rs.getString("email"));
                    us.setPhno(rs.getString("phno"));
                    us.setPassword(storedPassword);
                    us.setAddress(rs.getString("adress"));
                    us.setLandmark(rs.getString("landmark"));
                    us.setCity(rs.getString("city"));
                    us.setState(rs.getString("state"));
                    us.setPincode(rs.getString("pincode"));

                    // Retrieve role from database
                    us.setRole(rs.getString("role"));

                    System.out.println("LOGIN EMAIL: " + us.getEmail());
                    System.out.println("LOGIN ROLE: [" + us.getRole() + "]");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return us;
    }
}
