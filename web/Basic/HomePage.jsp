<%-- 
    Document   : HomePage
    Created on : 3 Jan, 2025, 12:46:22 PM
    Author     : Jyothi
--%>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Hello User</h1>
         <h1>Hello <%=session.getAttribute("aname") %></h1>
        <a href="MyProfile.jsp">My Profile</a>
    </body>
</html>
