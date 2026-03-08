<%-- 
    Document   : index.jsp
    Created on : 05-Jan-2026, 6:19:25 pm
    Author     : navin
--%>

<%@page import="com.tech.blog.helper.ConnectionProvider"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        
        <link rel="stylesheet" href="css/index.css">
        
        
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous">
    </head>
    <body>
        <!--navbar-->
        <%@include file="normalnavbar.jsp"  %>
        
        <!--banner-->
        
        <div container-fluld>
            
            <div class="jumbotron">
                <h1>Welcome to TechBlog</h1>
             
                <p>Welcome to technical blog, world of technology is progrmaing is formal language and progrmaing language is used to computer progrmaing and to implemement a alogritham</p>
               
                <p>Most programing language is consist of instruction for computer these are programmable machines and that set of specific instruction and great your skill </p>
                
                <button>Start ! its Free</button>
                <button><a href="register.jsp">Login</a></button>
            </div>
        </div>
           
        <br>
        <div class="row1">
            
        <div class="box">
            <h3>Java Programing</h3>
            <p>Some quick example tetx to build your skills 
                and this are help for your development Journey</p>
            <button>Read more</button>
        </div>
            
             <div class="box">
            <h3>Java Programing</h3>
            <p>Some quick example tetx to build your skills 
                and this are help for your development Journey</p>
            <button>Read more</button>
        </div>
            
        <div class="box">
            <h3>Java Programing</h3>
            <p>Some quick example tetx to build your skills 
                and this are help for your development Journey</p>
            <button>Read more</button>
        </div>
        </div>
        <br>
         <div class="row1">
            
        <div class="box">
            <h3>Java Programing</h3>
            <p>Some quick example tetx to build your skills 
                and this are help for your development Journey</p>
            <button>Read more</button>
        </div>
            
             <div class="box">
            <h3>Java Programing</h3>
            <p>Some quick example tetx to build your skills 
                and this are help for your development Journey</p>
            <button>Read more</button>
        </div>
            
        <div class="box">
            <h3>Java Programing</h3>
            <p>Some quick example tetx to build your skills 
                and this are help for your development Journey</p>
            <button>Read more</button>
        </div>
        </div>
        
        
<!--        //java script-->
        <script src="https://cdn.jsdelivr.net/npm/jquery@3.5.1/dist/jquery.slim.min.js" integrity="sha384-DfXdz2htPH0lsSSs5nCTpuj/zy4C+OGpamoFVy38MVBnE+IbbVYUew+OrCXaRkfj" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js" integrity="sha384-9/reFTGAW83EW2RDu2S0VKaIzap3H66lZH81PoYlFhbGU+6BZp6G7niu735Sk7lN" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js" integrity="sha384-+sLIOodYLS7CIrQpBjl+C7nPvqq+FbNUBDunl/OZv93DB7Ln/533i8e/mZXLi/P+" crossorigin="anonymous"></script>
    </body>
</html>
