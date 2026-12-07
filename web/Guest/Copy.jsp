<%-- 
    Document   : Login
    Created on : 30 Dec, 2024, 2:53:15 PM
    Author     : Jyothi
--%>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login</title>
        <%
            if (request.getParameter("btnSubmit") != null) 
            {

                String email = request.getParameter("txtEmail");
                String password = request.getParameter("txtPassword");

                String selectAdmin = "select * from  tbl_admin where admin_email = '" + email + "' and admin_password = '" + password + "'";
                ResultSet rsAdmin = con.selectCommand(selectAdmin);
                String selectUser = "select * from tbl_user where user_email = '" + email + "' and user_password = '" + password + "'";
                ResultSet rsUser = con.selectCommand(selectUser);
                String selectAssociate = "select * from tbl_associate where associate_email = '" + email + "' and associate_password = '" + password + "'";
                ResultSet rsAssociate = con.selectCommand(selectAssociate);
                String selectHeadAssociate = "select * from tbl_head_associate where head_associate_email = '" + email + "' and head_aasociate_password = '" + password + "'";
                ResultSet rsHead = con.selectCommand(selectHeadAssociate );
                
                if (rsAdmin.next()) 
                {
                    session.setAttribute("aid", rsAdmin.getString("admin_id"));
                    session.setAttribute("aname", rsAdmin.getString("admin_name"));
                    response.sendRedirect("../Admin/HomePage.jsp");
                } else if (rsUser.next())
                {
                    session.setAttribute("uid", rsUser.getString("user_id"));
                    session.setAttribute("uname", rsUser.getString("user_name"));
                    response.sendRedirect("../User/HomePage.jsp");
                }else if (rsHead.next())
                {
                    session.setAttribute("hid", rsHead.getString("head_associate_id"));
                    session.setAttribute("hname", rsHead.getString("head_associate_name"));
                    response.sendRedirect("../HeadAssociate/HomePage.jsp");
                } else if (rsAssociate.next())
                {
                    session.setAttribute("asid", rsAssociate.getString("associate_id"));
                    session.setAttribute("asname", rsAssociate.getString("associate_name"));
                    response.sendRedirect("../Associate/HomePage.jsp");
                } 
            }
        %>
    </head>
    <body>
        <form action='' method='post'>
            <h1 align="center">Login</h1>
            <table border="1" align="center">

                <tr>
                    <td>Email</td>
                    <td><input type="email" name="txtEmail" id="txtEmail"/></td>
                </tr>
                <tr>
                    <td>Password</td>
                    <td><input type="text" name="txtPassword" id="txtPassword"/></td>
                </tr>
                <tr>
                    <td colspan='2' align='center'>
                        <input type='submit' name='btnSubmit' value='Login'/>
                        <input type='reset' name='btnCancel' value='Cancel'/>
                    </td>
                </tr>
            </table>
        </form>
    </body>
</html>
