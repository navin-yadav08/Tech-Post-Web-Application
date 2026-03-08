<%@page import="java.util.ArrayList"%>
<%@page import="com.tech.blog.entities.Categrie"%>
<%@page import="com.tech.blog.helper.ConnectionProvider"%>
<%@page import="com.tech.blog.dao.PostDao"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h4>Proivde the POST Details</h4>
        <div>
            <form action="AddPostServlet" method="post" enctype="multipart/form-data">
                <div class="form-group">
                    <select class="form-control" name="cid">
                        <option disabled selected>---Select Category---</option>
                        <%
                            PostDao p = new PostDao(ConnectionProvider.getConnection());
                            ArrayList<Categrie> list = p.AllFatchPost();
                            for (Categrie c : list) {
                        %>
                        <option value="<%= c.getCid()%>">
                            <%= c.getName()%>
                        </option>
                        <%
                            }
                        %>
                    </select>

                </div>
                <br>
                <div class="form-group">
                    <input name="pTitle" type="text" placeholder="Enter post Title" class="form-control">
                </div>
                <br>
                <div class="form-group">
                    <textarea name="pContent" class="form-control"placeholder="Enter your Content"></textarea>
                </div>
                <br>
                <div class="form-group">
                    <textarea name="pCode" class="form-control"placeholder="Enter your Program (if any)"></textarea>
                </div >
                <br>
                <div  class="form-group">
                    <label>Select your Pic</label>
                    <input name="pPic" type="file"> 
                </div>

                <div>
                    <button type="submit" >Post</button>
                </div>

            </form>
        </div>

    </body>
</html>
