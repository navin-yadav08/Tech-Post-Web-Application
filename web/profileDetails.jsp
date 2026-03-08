<%-- 
    Document   : profileDetails
    Created on : 08-Jan-2026, 9:32:24 am
    Author     : navin
--%>

<%@page import="com.tech.blog.entities.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
User user = (User) session.getAttribute("CorrentUser");
    //User user=(User)session.getAttribute("CorrentUser");
//   if(user==null){
//   response.sendRedirect("login.jsp");
//   }    

    %>


<!DOCTYPE html>
<html>
    <head>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous">
   
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body><div class="container">
        <h1>Hello User</h1>
        </div> 
        
        
        <div class="container">
            <img src="img/<%=user.getProfile()%>" ><br>
             <h5><%= user.getName() %></h5>
             
             <div id="profileDetail">
             
             <table class="table">
                 <tr>
                 <th>id</th>
                 <td><%= user.getId()%></tr>
                 </tr>
                 <tr>
                 <th>Name</th>
                 <td><%= user.getName()%></td>
                 </tr>
                 <tr>
                 <th>Email</th>
                 <td><%= user.getEmail()%></td>
                 </tr>
                 <tr>
                 <th>password</th>
                 <td><%= user.getGender()%></td>
                 </tr>
                 
                 <tr>
                 <th>Register Time</th>
                 <td><%= user.getDateTime().toString()  %></td>
                 </tr>
                 
             </table>
             
             </div>
             
                 
                 <!--prifile edit-->
                 
                 <div id="profileEdit" style="display: none">
                     
                     <h3>Please Edit carefully</h3>
                     <form action="ProfileEdit" method="post" class="table" enctype="multipart/form-data">
                         <table>
                             <tr>
                                 <td>
                                     Id
                                 </td>
                                 <td>
                                     <%= user.getId()%>
                                 </td>
                             </tr>
                              <tr>
                                 <td>
                                     Name
                                 </td>
                                 <td>
                                     <input type="text" name="username" value=<%=user.getName()%>>
                                 </td>
                             </tr>
                              <tr>
                                 <td>
                                     Email
                                 </td>
                                 <td>
                                     <input type="text" name="useremail" value=<%=user.getEmail()%>>
                                 </td>
                             </tr>
                              <tr>
                                 <td>
                                     Password
                                 </td>
                                 <td>
                                     <input type="text" name="userpass" value=<%=user.getPassword()%>>
                                 </td>
                             </tr>
                             <tr>
                                 <td>
                                     Gender
                                 </td>
                                 <td>
                                     <%=user.getGender()%>
                                 </td>
                             </tr>
                             <tr>
                                 <td>
                                     New Profle Pic
                                 </td>
                                 <td>
                                     <input type="file" name="img" >
                                 </td>
                             </tr>
                         </table>
                                 
                                 <div class="cantainer">
                                     <button type="submit">
                                         Save
                                     </button>
                                 </div>
                                 
                     </form>
                 </div>
                 
             <button>Close</button>
             <button id="editProfileButton" type="button">Edit</button>
        </div>
     
            
            
        <!--        //java script-->
        <script src="https://cdn.jsdelivr.net/npm/jquery@3.5.1/dist/jquery.slim.min.js" integrity="sha384-DfXdz2htPH0lsSSs5nCTpuj/zy4C+OGpamoFVy38MVBnE+IbbVYUew+OrCXaRkfj" crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js" integrity="sha384-9/reFTGAW83EW2RDu2S0VKaIzap3H66lZH81PoYlFhbGU+6BZp6G7niu735Sk7lN" crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js" integrity="sha384-+sLIOodYLS7CIrQpBjl+C7nPvqq+FbNUBDunl/OZv93DB7Ln/533i8e/mZXLi/P+" crossorigin="anonymous"></script>
    
        <script>
            $(document).ready(function(){
                
                let editStatus=false;
                
                
               $('#editProfileButton').click(function(){
                  // alert("Button Click")
                  
                  if(editStatus == false){
                  $("#profileDetail").hide();
                  
                  $("#profileEdit").show();
                  
                  editStatus=true;
                  
                 }else{
                      $("#profileDetail").show();
                  
                  $("#profileEdit").hide();
                  
                  editStatus=false;
                 }
               });
            });
            
        </script>
        
    </body>
</html>
