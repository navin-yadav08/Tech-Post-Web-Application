<%@page import="java.util.List"%>
<%@page import="com.tech.blog.entities.Post"%>
<%@page import="com.tech.blog.dao.PostDao"%>
<%@page import="com.tech.blog.helper.ConnectionProvider"%>

<html>
   <head>
    <meta charset="UTF-8">

    <!-- Bootstrap (optional order) -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

    <!-- Font Awesome (REQUIRED) -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>

    <body>
        <div class="row">

            <%
                Thread.sleep(100);

                PostDao d = new PostDao(ConnectionProvider.getConnection());

                int cid = Integer.parseInt(request.getParameter("cid"));
                List<Post> post = null;
                if (cid == 0) {
                    post = d.getAllPost();

                } else {
                    post = d.getPostByCatId(cid);
                }
                if (post.size() == 0) {
                    out.println("<h3 class='display-3 text-center'>No post in this Categrie</h3>");
                    return;
                }

                for (Post p : post) {
            %>
            <div class="col-md-6 mt-2">
                <div class="card">
                    <img class="card-img-top" src="blog_img/<%= p.getpPic()%>" alt="card image cap">
                    <div class="card-body">
                        <b><%= p.getpTitle()%></b>
                        <p><%=p.getpContent()%> </p>
                        <div class="card-footer ">
                            <!--                  like and comment logo-->

                            <div class="card-footer">
                                <a href="#" class="btn btn-outline-primary btn-sm">
                                    <i class="fa-regular fa-thumbs-up"></i> 11
                                </a>

                                <a href="#" class="btn btn-outline-primary btn-sm">
                                    <i class="fa-regular fa-comment"></i> 51
                                </a>

                                <a href="readmorepost.jsp?post_id=<%= p.getPid()%>"
                                   class="btn btn-outline-primary btn-sm">
                                    Read More..
                                </a>
                            </div>

                        </div>

                    </div>
                </div>
            </div>
            <%
                }
            %>
        </div>

    </body>
</html>