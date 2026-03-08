<%-- 
    Document   : register
    Created on : 05-Jan-2026, 9:43:46 pm
    Author     : navin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link rel="stylesheet" href="css/login.css">
        
         <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous">
  
    </head>
    <body>
       
<div id="form">

<h1>Welcome back,<span class="spann">Sign up</span></span></h1>
<p class="pp">Hey, Enter your details to get sign in your Account</p><br><br>

<form action="register" method="post">
<p class="pp">Username</p>
<input class="in"  type="text" placeholder="Enter Name" name="user_name"><br><br>

<p class="pp">Useremail</p>
<input class="in"  type="text" placeholder="Enter Email" name="user_email"><br><br>

<p class="pp">Password</p>
<input class="in"  type="text" placeholder="Enter Password" name="user_pass"><br><br>

<p class="pgender" >Select Gender</p>
<input type="radio" name="user_gender" value="male"> Male
<input type="radio" name="user_gender" value="female"> Female

<br>

 <input id="sign" type="submit" value="Register"/><br>

<div class="p">you have an account go to login page    <a style="color:#4E9FE5" href="login.jsp">      login </a></div>
</form>
</div>
</div>
    </body>
</html>
