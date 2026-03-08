package com.tech.blog.servlet;

import com.tech.blog.dao.PostDao;
import com.tech.blog.entities.Post;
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

@MultipartConfig
public class AddPostServlet extends HttpServlet {

    public void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        PrintWriter out = response.getWriter();

        int catId = Integer.parseInt(request.getParameter("cid"));
        String pTitle = request.getParameter("pTitle");
        String pContent = request.getParameter("pContent");
        String pCode = request.getParameter("pCode");
        Part part = request.getPart("pPic");

        //getting current user id
        HttpSession session = request.getSession();

        User u = (User) session.getAttribute("CorrentUser");
        u.getId();

//        out.println("title " + pTitle);
//        out.println(part.getSubmittedFileName());

        Post p = new Post(pTitle, pContent, pCode, part.getSubmittedFileName(), null, catId, u.getId());

        PostDao dao = new PostDao(ConnectionProvider.getConnection());

        if (dao.savePost(p)) {
             String path=request.getRealPath("/")+"blog_img"+File.separator+part.getSubmittedFileName();
             UpdateImg.saveFile(part.getInputStream(), path);
             
            out.println("done");
        } else {
            out.println("error");
        }

    }
}
