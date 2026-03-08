<%-- 
    Document   : login
    Created on : 05-Jan-2026, 9:43:23 pm
    Author     : navin
--%>

<%@page import="com.tech.blog.entities.Message"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page errorPage="errorpage.jsp" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link rel="stylesheet" href="css/login.css">
        
         <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous">
  
    </head>
    <body>
       <link rel="stylesheet" href="css/index.css">
<div id="form">

<h1>Welcome back , <span class="spann">Login</span></span></h1>
<p class="pp">Hey, Enter your details to get sign in your Account</p><br><br>


<% 
    Message m=(Message) session.getAttribute("msg");
    
if(m!=null)
{
    %>
    
    <div class="alert alert-primary" role="alert">
        <%= m.getContent() %>
    </div>
    
        <% 
            session.removeAttribute("msg");
            
            }
        %>

<form action="login" method="post">
<p class="pp">Email</p>
<input class="in"  type="text" placeholder="Enter email" name="email1"><br><br>

<p class="pp">Password</p>
<input class="in"  type="password" placeholder="Enter Password" name="pass1"><br><br>

<input id="sign" type="submit" value="login"/><br>

<div class="p1">you did't have an account go to sign up page    <a style="color:#4E9FE5" href="register.jsp">Sign up </a></div>
</form>
</div>
</div>
    </body>
</html>
