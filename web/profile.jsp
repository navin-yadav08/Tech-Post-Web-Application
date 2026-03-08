<%@page import="com.tech.blog.entities.Categrie"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.tech.blog.helper.ConnectionProvider"%>
<%@page import="com.tech.blog.dao.PostDao"%>
<%@page import="com.tech.blog.entities.User"%>
<%@page errorPage="errorpage.jsp"%>

<%
    User user = (User) session.getAttribute("CorrentUser");
    //User user=(User)session.getAttribute("CorrentUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
    }

%>



<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>

        <link rel="stylesheet" href="css/navbar.css">
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous">

    </head>
    <body>

        <!---navbar-->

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

        <main>
            <div class="cantainer">
                <div class="row mt-4">
                    <!-- first col-->
                    <div class="col-md-4" ">
                        <!--   categries-->
                        <div class="list-group">
                            <a href="#" onclick="getPost(0,this)" class=" c-link list-group-item list-group-item-action active">All Post</a>
                            <!--                            categries-->
                            <%
                                PostDao d = new PostDao(ConnectionProvider.getConnection());
                                ArrayList<Categrie> list = d.AllFatchPost();
                                for (Categrie c : list) {
                            %>
                            <a href="#" onclick="getPost(<%= c.getCid() %>),this" class=" c-link list-group-item list-group-action"><%=c.getName()%></a>
                            <%
                                }
                            %>

                        </div>
                    </div> 

                    <!--             second col  get All post-->
                    <div class="col-md-8" >
                        <div class="cantainer text-center" id="loader">
                            <i class="fa fa-refresh fa-4x fa-spin"> </i>
                            <h3>Loading..</h3>

                        </div>
                        <div class="container-fluid" id="post-container">

                        </div>
                    </div>


                </div>
            </div>
        </main>        

        <!--    
        <%=user.getEmail()%><br>
        <%=user.getName()%>
        -->


        <!--        //java script-->
     <!--   <script src="https://cdn.jsdelivr.net/npm/jquery@3.5.1/dist/jquery.slim.min.js" integrity="sha384-DfXdz2htPH0lsSSs5nCTpuj/zy4C+OGpamoFVy38MVBnE+IbbVYUew+OrCXaRkfj" crossorigin="anonymous"></script>-->
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js" integrity="sha384-9/reFTGAW83EW2RDu2S0VKaIzap3H66lZH81PoYlFhbGU+6BZp6G7niu735Sk7lN" crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js" integrity="sha384-+sLIOodYLS7CIrQpBjl+C7nPvqq+FbNUBDunl/OZv93DB7Ln/533i8e/mZXLi/P+" crossorigin="anonymous"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>



<!--           loading post using ajax-->
        <script>
            function getPost(catId,temp){
                
                
                $("#loader").show();
                $("#post-container").hide();
                
                $(".c-link").removeClass('active')
                
                 $.ajax({
                    url: "loadingpost.jsp",
                    data: {cid: catId},
                    success: function (data) {
                        console.log(data);
                        $("#loader").hide();
                        $("#post-container").show();
                        $("#post-container").html(data);
                        $(temp).addClass('active');
                    }
                });
                
    }
            
            $(document).ready(function (e) {
                let allPostRef=$('.c-link')[0]
                
               getPost(0,allPostRef)
            });
        </script>

    </body>
</html>
