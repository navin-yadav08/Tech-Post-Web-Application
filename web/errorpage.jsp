<%-- 
    Document   : errorpage
    Created on : 06-Jan-2026, 5:24:13 pm
    Author     : navin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page isErrorPage="true" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>error</title>
        
         <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous">
  
    </head>
    <body>
        <h1>Sorry ! Something went wrong..</h1>
        <%=
            exception
            %>
        
        <a href="index.jsp">Home</a>
    </body>
</html>
