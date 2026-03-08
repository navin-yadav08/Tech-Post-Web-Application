package com.tech.blog.servlet;

import com.tech.blog.dao.UserDao;
import com.tech.blog.entities.User;
import com.tech.blog.helper.ConnectionProvider;
import com.tech.blog.helper.UpdateImg;
import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

/**
 *
 * @author navin
 */

@MultipartConfig
public class ProfileEdit extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try ( PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet ProfileEdit</title>");            
            out.println("</head>");
            out.println("<body>");
            
            
            //fatch all data
            String name=request.getParameter("username");
            String email=request.getParameter("useremail");
            String pass=request.getParameter("userpass");
            String gender=request.getParameter("usergender");
            //String img=request.getParameter("img");
            
            Part part=request.getPart("img");
            String imgName= part.getSubmittedFileName();
            
            //get the user from the session 
            HttpSession s=request.getSession();
            User user=(User) s.getAttribute("CorrentUser");
            
            user.setName(name);
            user.setEmail(email);
            user.setPassword(pass);
            //user.setGender(gender);
            user.setProfile(imgName);
            
            
            //uodate database
            UserDao userdao=new UserDao(ConnectionProvider.getConnection());
            
            boolean ans=userdao.updateProfile(user);
            
          if(ans){
             //out.println("update your profile details");
              
              String path=request.getRealPath("/")+"img"+File.separator+user.getProfile();
              
              UpdateImg.deleteFile(path);
            
                  if(UpdateImg.saveFile(part.getInputStream(),path)){
                       out.println("update your profile details");
              
                  }else{
                      
                  }
              
              
          }else{
              out.println("update failed,try again");
          }
            

            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
