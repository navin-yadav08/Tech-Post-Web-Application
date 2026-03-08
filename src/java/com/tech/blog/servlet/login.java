
package com.tech.blog.servlet;

import com.tech.blog.dao.UserDao;
import com.tech.blog.entities.Message;
import com.tech.blog.entities.User;
import com.tech.blog.helper.ConnectionProvider;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


//@WebServlet(name = "login", urlPatterns = {"/login"})
public class login extends HttpServlet {

    @Override
    public void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
       
    PrintWriter out=resp.getWriter();    
    
    String email=req.getParameter("email1");
    String password=req.getParameter("pass1");
    
    UserDao dao=new UserDao(ConnectionProvider.getConnection());
    
    User u=dao.getEmailandPassword(email, password);
        
    if(u==null){
        //login error message
        //out.println("<h1>invalid details and try again</h1>");
        
        Message m=new Message("Invalid details , try again","eror","alert-danger");
        
        HttpSession s=req.getSession();
        s.setAttribute("msg", m);
        
        resp.sendRedirect("login.jsp");
    }else{
        //login success
        HttpSession s= req.getSession();
        //s.setAttribute("CorrentUser", u);
        s.setAttribute("CorrentUser", u);
        //redirect
        resp.sendRedirect("profile.jsp");
    }
        
    }
    
}
    


