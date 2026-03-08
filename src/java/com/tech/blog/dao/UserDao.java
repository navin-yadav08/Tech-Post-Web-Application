package com.tech.blog.dao;

import com.tech.blog.entities.User;
import java.sql.*;

public class UserDao {

    private Connection con;

    public UserDao(Connection con) {
        this.con = con;
    }

    public boolean saveUser(User user) {
        boolean f = false;
        try {
            String query = "insert into user(name,email,password,gender) values(?,?,?,?)";
            PreparedStatement ps = this.con.prepareStatement(query);

            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getGender());

            ps.executeUpdate();
            f = true;

        } catch (Exception e) {
            e.printStackTrace(); // 👈 VERY IMPORTANT
        }
        return f;
    }

    //get user by useremail and password
    public User getEmailandPassword(String email, String password) {
        User user = null;

        try {
            String query = "select * from user where email =? and password=?";

            PreparedStatement ps = con.prepareStatement(query);//PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet set = ps.executeQuery();

            if (set.next()) {
                user = new User();

                //data from db
                String name = set.getString("name");
                //set to user object
                user.setName(name);

                user.setId(set.getInt("id"));
                user.setEmail(set.getString("email"));
                user.setPassword(set.getString("password"));
                user.setGender(set.getString("gender"));
                user.setDateTime(set.getTimestamp("rdate"));
                user.setProfile(set.getString("profile"));
            }

        } catch (Exception a) {
            a.printStackTrace();
        }

        return user;
    }

//    uodate detail 
    public boolean updateProfile(User user) {

        boolean f = false;

        try {

            String query = "update user set name=? , email=? , password=? , gender=? , profile=? where id=?";
            PreparedStatement p = con.prepareStatement(query);

            p.setString(1, user.getName());
            p.setString(2, user.getEmail());
            p.setString(3, user.getPassword());
            p.setString(4, user.getGender());
            p.setString(5, user.getProfile());
            p.setInt(6, user.getId());

            p.executeUpdate();

            f = true;
        } catch (Exception e) {
            e.printStackTrace();
        }

        return f;
    }

}
