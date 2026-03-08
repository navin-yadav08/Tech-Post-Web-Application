package com.tech.blog.servlet;

import com.tech.blog.dao.UserDao;
import com.tech.blog.entities.User;
import com.tech.blog.helper.ConnectionProvider;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class register extends HttpServlet {

    public void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        // String cheak=request.getParameter("cheak");
        String name = request.getParameter("user_name");
        String email = request.getParameter("user_email");
        String pass = request.getParameter("user_pass");
        String gender = request.getParameter("user_gender");
        //craete user obejct and set all data to the obejct
        User user = new User(name, email, pass, gender);

        //create a userdao obejct
        UserDao dao = new UserDao(ConnectionProvider.getConnection());
        if (dao.saveUser(user)) {
            out.println("done");
        } else {
            out.println("error");
        }

    }
}
