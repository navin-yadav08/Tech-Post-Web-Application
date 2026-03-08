<%@page import="com.tech.blog.entities.Post"%>
<%@page import="com.tech.blog.helper.ConnectionProvider"%>
<%@page import="com.tech.blog.dao.PostDao"%>
<%@page import="com.tech.blog.entities.User"%>
<%@page errorPage="errorpage.jsp" %>
<%
    User user = (User) session.getAttribute("CorrentUser");
    //User user=(User)session.getAttribute("CorrentUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
    }

%>
<%    int postId = Integer.parseInt(request.getParameter("post_id"));

    PostDao d = new PostDao(ConnectionProvider.getConnection());

    Post p = d.getPostbyPostId(postId);
%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  
      <head>
    <meta charset="UTF-8">
 <link rel="stylesheet" href="css/navbar.css">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous">

    <!-- Bootstrap (optional order) -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

    <!-- Font Awesome (REQUIRED) -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>

    
    <body><!---navbar-->

        <div id="navbar">
            <div><img id="icon" src="img/logo.png"></div>
            <div id="option">
                <ul id="ul">
                    <a class="li" href="">Home </a> 
                    <!--                <li class="li">ApnasContent </li>-->
                    <a class="li" href="" >Contact</a>   
                    <li class="li">Categories </li>

                    <li class="li"><a href="profileDetails.jsp">  <%=user.getName()%> </a></li>
                    <li class="li"><a href="Logout">LogOut </a></li>
                    <li class="li"><a href="addpost.jsp">Post</a> </li>
                </ul>


            </div>
        </div>

        <!--                    navbar-->
        
        <h1>Hello our read more post details</h1>
           <h5>Post id=<%= postId%></h5>
        <div class="container">
            

            <div class="row">
                <div class="col-md-6 offset-md-3">
                    <div class="card">
                        <div class="header">
                            <h4><%= p.getpTitle()%></h4>
                          <img class="card-img-top" src="blog_img/<%= p.getpPic()%>" alt="card image cap">
           
                            <p><%= p.getpContent()%></p>
                            <pre><%= p.getpCode()%></pre>

                            
                            <div><%= p.getpDate() %></div>
                            
                            
                            <div class="card-footer">
                                <a href="#" class="btn btn-outline-primary btn-sm">
                                    <i class="fa-regular fa-thumbs-up"></i> 11
                                </a>

                                <a href="#" class="btn btn-outline-primary btn-sm">
                                    <i class="fa-regular fa-comment"></i> 51
                                </a>

                              
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
  <!--        //main content of post-->






        <!--end of post content-->
   

    </body>
</html>
